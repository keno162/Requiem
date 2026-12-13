#!/usr/bin/env python3
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
"""Execute small emitted Luau functions to check result arity and grouping."""
from pathlib import Path
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "core"))

import backend
import codegen
import harness
import ir
from luasym import Bin, Const, Global, Multi, Reg, SymList, TailCount, TempTail, VarargTail
from obfuscators.luraph_v15.devirt import State


def result_function(name, result):
    entry = (0, 1)
    stmts = [ir.CallStmt("values", Global("produce"), Multi([], VarargTail())),
             ir.Assign(Reg(27), Global("marker"))]
    node = ir.Node(stmts, outcome=ir.Ret(Multi([result])))
    lines, params, errors, jumps = backend.lower(entry, [(entry, node)], ir, None, "r", {}, None)
    assert (errors, jumps) == (0, 0)
    return "\n".join([f"local function {name}({', '.join(params)})", *lines, "end"])


def prologue_loop():
    counter = Reg(800001)
    head = State(1, 1, None)
    entry = head.key(None)
    step = ir.Assign(counter, Bin("Add", counter, Const(1)))
    loop = ir.Node([step], cond=Bin("CompareLt", counter, Const(8)),
                   then=ir.Node([], outcome=ir.Next(head)),
                   els=ir.Node([], outcome=ir.Ret(Multi([counter]))))
    lines, params, errors, jumps = backend.lower(
        entry, [(entry, loop)], ir, None, "r", {}, None, [ir.Assign(counter, Const(5))])
    assert (errors, jumps) == (0, 0)
    return "\n".join([f"local function countToEight({', '.join(params)})", *lines, "end"])


def main():
    count = TailCount(TempTail("values", 2))
    pack = SymList([Reg(27), count], TempTail("values"))
    a, b, c = (Global(name) for name in ("a", "b", "c"))
    render = codegen.Renderer().expr
    text = "\n".join([
        "local calls, marker = 0, {}",
        "local function produce(...) calls += 1; return ... end",
        result_function("countTail", count),
        result_function("packResults", pack),
        prologue_loop(),
        "assert(countToEight() == 8 and countToEight() == 8)",
        "assert(countTail() == 0 and countTail(1, nil, nil) == 2)",
        "local p = packResults(nil, 17, nil)",
        "assert(p.n == 5 and p[1] == marker and p[2] == 2 and p[3] == nil and p[4] == 17 and p[5] == nil)",
        "assert(calls == 3)",
        "local a, b, c = 24, 3, 2",
        f"assert({render(Bin('Sub', a, Bin('Add', b, c)))} == 19)",
        f"assert({render(Bin('Div', a, Bin('Mul', b, c)))} == 4)",
        f"assert({render(Bin('Pow', Bin('Pow', c, b), c))} == 64)",
        f"assert({render(Bin('Pow', c, Bin('Pow', b, c)))} == 512)",
        # Reassociation changes the rounded result even for two additions.
        "local a, b, c = 1, 2^53, -(2^53)",
        f"assert({render(Bin('Add', a, Bin('Add', b, c)))} == 1)",
    ])
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "values.luau"
        path.write_text(text, encoding="utf-8")
        subprocess.run([harness.find_luau(), str(path)], check=True, timeout=15)
    print("PASS: emitted Luau preserves prologue values across back edges, result arity and grouping")


if __name__ == "__main__":
    main()
