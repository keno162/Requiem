#!/usr/bin/env python3
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
"""Compare VM op paths, ignoring Random-dependent register values.

Usage: python3 tools/diff_ops.py sandbox_ops.txt real_ops.txt
Operation numbers in the output are 1-based. Exit 1 means the paths diverge;
exit 0 means the common prefix matches (a shorter file is only a prefix).
"""
import argparse
import re
from pathlib import Path

LINE = re.compile(r"^e\d+\s+(\d+:\d+@\d+)(?:\s|$)")


def load(path):
    result = []
    for number, line in enumerate(Path(path).read_text(encoding="utf-8-sig").splitlines(), 1):
        if not line.strip():
            continue
        match = LINE.match(line)
        if not match:
            raise ValueError(f"{path}:{number}: invalid op trace line")
        result.append((match[1], line))
    if not result:
        raise ValueError(f"{path}: empty op trace")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sandbox")
    parser.add_argument("real")
    args = parser.parse_args()
    try:
        a, b = load(args.sandbox), load(args.real)
    except (OSError, ValueError) as err:
        parser.error(str(err))
    for i, (x, y) in enumerate(zip(a, b)):
        if x[0] != y[0]:
            print(f"first divergence at op {i + 1} (1-based); lengths {len(a)}/{len(b)}")
            for label, rows in (("SBX", a), ("REAL", b)):
                for j in range(max(0, i - 6), min(len(rows), i + 4)):
                    print(label, j + 1, rows[j][1][:250])
                print()
            return 1
    if len(a) == len(b):
        print(f"all {len(a)} ops match (register values were not compared)")
    else:
        print(f"common prefix of {min(len(a), len(b))} ops matches; lengths {len(a)}/{len(b)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
