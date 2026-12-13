#!/usr/bin/env python3
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
"""Ensure packed-call temporaries count toward Luau's local register budget."""
from pathlib import Path
import os
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "core"))

import codegen as CG  # noqa: E402
from luasym import Const, Global, Multi, TempTail  # noqa: E402
from variables import limit_locals  # noqa: E402


def main():
    body = []
    count = 240
    for i in range(count):
        temp = "budget_%d" % i
        producer = CG.CallE(Global("produce"), Multi([Const(i)]))
        body.append(CG.TempDef(temp, producer))
        consumer = CG.CallE(Global("consume"), Multi([], TempTail(temp)))
        body.append(CG.CallS(consumer))

    body = limit_locals(body)
    source = "\n".join([
        "local seen = 0",
        "local function produce(i) return i, nil, i + 1 end",
        "local function consume(i, middle, nextValue)",
        "    assert(i == seen and middle == nil and nextValue == i + 1)",
        "    seen += 1",
        "end",
        "do",
        *CG.Renderer().block(body, "\t"),
        "end",
        "assert(seen == %d)" % count,
    ])
    assert "\n\tdo\n\t\tlocal tbudget_0" in source
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "temp_budget.luau"
        path.write_text(source, encoding="utf-8")
        luau = os.environ.get("DEOB_LUAU") or str(
            Path(__file__).resolve().parent.parent / "bin" / ("luau.exe" if os.name == "nt" else "luau"))
        subprocess.run([luau, str(path)], check=True, timeout=30)
    print("PASS: packed-call temporaries are scoped below Luau's local limit")


if __name__ == "__main__":
    main()
