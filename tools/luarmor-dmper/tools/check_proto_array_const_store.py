#!/usr/bin/env python3
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
"""Ensure constant wrappers do not trigger symbolic proto-array bailout."""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "core"))

from obfuscators.luraph_v15.devirt import Overlay, ProtoLifter  # noqa: E402
from luasym import Const, LTable, Reg, Unsupported  # noqa: E402


def new_lifter(table):
    lifter = object.__new__(ProtoLifter)
    lifter.proto_arrays = {id(table)}
    lifter.ov_base = Overlay()
    lifter.ov = None
    lifter.out = []
    lifter.mutated = False
    return lifter


def main():
    table = LTable({1: 10}, tid=1)
    lifter = new_lifter(table)
    lifter.newindex(table, 1, Const(42), None)
    key = (id(table), 1)
    assert lifter.cur_ov().get(key, table.get(1)) == 42
    assert table.get(1) == 10  # overlay preserves the proto base

    symbolic = new_lifter(table)
    try:
        symbolic.newindex(table, 1, Const(Reg(7)), None)
    except Unsupported as exc:
        assert "symbolic value store into proto array" in str(exc)
    else:
        raise AssertionError("a wrapped symbolic expression must remain unsupported")

    print("PASS: concrete Const stores use the overlay; genuinely symbolic stores still fail closed")


if __name__ == "__main__":
    main()
