#!/usr/bin/env python3
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
"""Check generic-for lowering with an iterator that yields false keys and nil values."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "core"))

import backend
import harness
import ir
from luasym import Const, Global, Multi, Pseudo, Reg, TempTail, TempVal
from obfuscators.luraph_v15.devirt import State, iterator_yield_slot


def render_loop(name, peeled):
    entry, header, body = (State(1, n, None) for n in range(1, 4))
    step, saved = Pseudo("iter", 1), Pseudo("saved", 0)
    key, value = Reg(1), Reg(2)
    init = ir.Assign(step, ir.GenIter(Multi([Global("nextKey"), Global("data"), Const(None)])))

    def check(prefix, temp):
        return ir.Node(
            [*prefix, ir.CallStmt(temp, step, Multi([]))], TempVal(temp, 1),
            ir.Node([ir.Assign(key, TempVal(temp, 2)), ir.Assign(value, TempVal(temp, 3))],
                    outcome=ir.Next(body)),
            ir.Node([], outcome=ir.Ret(Multi([]))),
        )

    record = ir.CallStmt("record", Global("record"), Multi([key, value]))
    if peeled:
        # The VM saves the outer iterator when it enters a nested one.
        inside = [record, ir.Assign(saved, step),
                  ir.Assign(step, ir.GenIter(Multi([Global("empty"), Const(None), Const(None)]))),
                  ir.CallStmt("empty", step, Multi([])),
                  ir.CallStmt("check", Global("requireEmpty"), Multi([], TempTail("empty"))),
                  ir.Assign(step, saved)]
        order = [(entry, check([init], "first")), (body, check(inside, "rest"))]
    else:
        order = [(entry, ir.Node([init], outcome=ir.Next(header))),
                 (header, check([], "next")), (body, ir.Node([record], outcome=ir.Next(header)))]

    lines, params, errors, jumps = backend.lower(
        entry.key(None), [(s.key(None), n) for s, n in order], ir, None, "r", {}, None)
    assert not params and (errors, jumps) == (0, 0)
    assert not any("iter_1" in line or "saved_0" in line for line in lines)
    assert any("coroutine.wrap" in line for line in lines) == peeled
    return "\n".join([f"local function {name}()", *lines, "end"])


def main():
    helper = """function(vm, nextKey, data, control)
        local emit = vm[23]
        emit()
        for key, value in nextKey, data, control do emit(true, key, value) end
    end"""
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "helper.luau"
        for flag, slot in (("true", 23), ("false", None)):
            path.write_text("return " + helper.replace("emit(true,", f"emit({flag},"), encoding="utf-8")
            ast = harness.run_luau_ast(str(path))
            assert ast.returncode == 0
            node = json.loads(ast.stdout)["root"]["body"][0]["list"][0]
            assert iterator_yield_slot(node) == slot

        text = "\n".join([
            "local data, calls, keys = {}, 0, {}",
            "local function nextKey(state, control)",
            "    assert(state == data)",
            "    calls += 1",
            "    if control == nil then return false, nil end",
            "    if control == false then return 'last', 19 end",
            "    assert(control == 'last')",
            "end",
            "local function empty() end",
            "local function requireEmpty(...) assert(select('#', ...) == 0) end",
            "local function record(key, value)",
            "    assert(if key == false then value == nil else value == 19)",
            "    keys[#keys + 1] = key",
            "end",
            render_loop("runPeeled", peeled=True),
            render_loop("runCanonical", peeled=False),
            "runPeeled()",
            "runCanonical()",
            "runPeeled()",
            "assert(calls == 9 and #keys == 6)",
            "for i = 1, 6, 2 do assert(keys[i] == false and keys[i + 1] == 'last') end",
        ])
        path = Path(tmp) / "loops.luau"
        path.write_text(text, encoding="utf-8")
        subprocess.run([harness.find_luau(), str(path)], check=True, timeout=15)
    print("PASS: generic-for setup, nil results, and saved iterator state")


if __name__ == "__main__":
    main()
