#!/usr/bin/env python3
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
"""Regression for lossless symbolic bit32 calls in the Luraph v15 lifter."""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "core"))

from obfuscators.luraph_v15.devirt import ProtoLifter  # noqa: E402
from ir import CallStmt  # noqa: E402
from luasym import Builtin, Const, Global, Multi, Reg, SymList, TempTail, VarargTail  # noqa: E402


def run(args, entry_facts=None):
    emitted = []
    lifter = object.__new__(ProtoLifter)
    lifter.cur_facts = entry_facts or {}
    lifter.vreg_set = set(lifter.cur_facts)
    lifter.new_temp = lambda: 17
    lifter.emit = emitted.append
    lifter.value_of = lambda value: value if isinstance(value, (Reg, Const, SymList, Multi)) else Const(value)
    result = lifter.call_builtin(Builtin("bit32.bxor"), args, None, None)
    return result, emitted


def main():
    result, emitted = run(Multi([5, 9]))
    assert result == 12 and emitted == []

    result, emitted = run(Multi([Reg(3), Reg(8)]))
    assert len(emitted) == 1 and isinstance(emitted[0], CallStmt)
    assert isinstance(emitted[0].fn, Global) and emitted[0].fn.name == "bit32.bxor"
    assert emitted[0].args.items == [Reg(3), Reg(8)]
    assert emitted[0].args.tail is None
    assert isinstance(result, Multi) and isinstance(result.tail, TempTail)

    # A different incoming path may put another value in this register. Only
    # fold the whole call; never freeze entry facts into a residual call.
    result, emitted = run(Multi([Reg(800001), Reg(8)]), {800001: ("c", 12)})
    assert emitted[0].args.items == [Reg(800001), Reg(8)]
    result, emitted = run(Multi([Reg(800001), 5]), {800001: ("c", 12)})
    assert result == 9 and emitted == []

    tail = VarargTail(2)
    result, emitted = run(Multi([Reg(3)], tail))
    assert len(emitted) == 1 and emitted[0].args.items == [Reg(3)]
    assert emitted[0].args.tail is tail
    assert isinstance(result.tail, TempTail)

    packed = SymList([Reg(4), Reg(5)])
    result, emitted = run(Multi([Reg(3), packed]))
    assert len(emitted) == 1 and emitted[0].args.items == [Reg(3), packed]
    assert isinstance(result.tail, TempTail)

    print("PASS: symbolic bit32 calls preserve fixed args, packed args, and open vararg tails")


if __name__ == "__main__":
    main()
