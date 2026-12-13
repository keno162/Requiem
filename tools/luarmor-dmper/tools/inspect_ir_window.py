#!/usr/bin/env python3
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
"""Print a bounded, sanitized IR window around one saved proto's VM location."""
import argparse
from pathlib import Path
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "core"))
from obfuscators.luraph_v15 import devirt as D


def safe(text):
    # Suppress quoted source values: inspect operators and data flow, not keys.
    return re.sub(r'"(?:[^"\\]|\\.)*"', '"<string>"', text)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("source")
    parser.add_argument("protos")
    parser.add_argument("proto")
    parser.add_argument("location", help="MODE:PC")
    parser.add_argument("--chunk", action="append", default=[])
    parser.add_argument("--before", type=int, default=8)
    parser.add_argument("--after", type=int, default=2)
    args = parser.parse_args()
    location = tuple(map(int, args.location.split(":")))
    program = D.Program(args.source, args.protos, args.chunk)
    initial, order, lf = program.lift_raw(args.proto)
    matches = [i for i, (key, _) in enumerate(order) if key[:2] == location]
    print("entry", initial.mode, initial.pc, "nodes", len(order), "matches", len(matches))
    print("vm temporary declarations", getattr(lf, "vreg_set", set()))
    for offset in matches[:4]:
        for key, node in order[max(0, offset - args.before):offset + args.after + 1]:
            print("--", key[:3], "op", getattr(node, "op", None))
            for line in D.fmt_node(node):
                print(safe(line))
            if getattr(node, "error", None):
                print("ERROR", safe(node.error))


if __name__ == "__main__":
    D.run_big_stack(main)
