#!/usr/bin/env python3
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
"""Compare key-writer calls in the stage-1 or target checkpoint reports.

Usage: python3 tools/diff_checkpoint.py sandbox.txt real.txt
The byte writer is recognised by its seal argument, rather than a proto ID.
Unordered library-name walks and the long recursion counter are excluded.
"""
import argparse
import re
from collections import defaultdict
from pathlib import Path

CALL = re.compile(r"^(e\d+) pid=(\d+) (.*)$")


def load(path):
    lines = Path(path).read_text(encoding="utf-8-sig").splitlines()
    if not lines or not re.match(r"^allocation=[^ ]+ entries=\d+$", lines[0]):
        raise ValueError(f"{path}: invalid checkpoint header")
    calls = []
    for line in lines[1:]:
        if line.startswith("@precision "):
            continue
        match = CALL.match(line)
        if not match:
            raise ValueError(f"{path}: invalid checkpoint call: {line[:80]}")
        calls.append((match[1], match[2], match[3], line))
    seals = {"518157125", "278039163"}
    byte_calls = [c for c in calls if set(c[2].split()[:2]) & seals]
    if not byte_calls:
        raise ValueError(f"{path}: byte-writer seal not found")
    # IDs reflect first entry order. Stack error handlers can enter before the
    # word writer, so its ID differs between the real and sandbox runs.
    by_pid = defaultdict(list)
    for call in calls:
        by_pid[call[1]].append(call)
    writers = []
    for pid, group in by_pid.items():
        if all(re.fullmatch(r"-?\d+ (?:2|4|8) nil nil", c[2]) for c in group):
            writers.append((pid, group))
    if len(writers) != 1:
        raise ValueError(f"{path}: expected one word writer, found {len(writers)}")
    word_pid, word_calls = writers[0]
    return lines[0], byte_calls, word_calls, word_pid


def compare(label, a, b):
    print(f"{label}: {len(a)}/{len(b)} calls")
    for i, (x, y) in enumerate(zip(a, b)):
        if x[2] != y[2]:
            print(f"First differing {label} call: {i + 1}")
            for j in range(max(0, i - 3), min(len(a), i + 3)):
                print("SBX ", a[j][3])
            for j in range(max(0, i - 3), min(len(b), i + 3)):
                print("REAL", b[j][3])
            return False
    if len(a) != len(b):
        print(f"Matching prefix of {min(len(a), len(b))} calls; counts differ")
        return False
    print("All arguments match")
    return True


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sandbox")
    parser.add_argument("real")
    args = parser.parse_args()
    try:
        a, b = load(args.sandbox), load(args.real)
    except (OSError, ValueError) as err:
        parser.error(str(err))
    print("SBX ", a[0])
    print("REAL", b[0])
    missing = [line for line in Path(args.real).read_text(encoding="utf-8-sig").splitlines()
               if line.startswith("@precision missing ")]
    if missing:
        print("Real report stopped before the precision helper: " + missing[0])
        print("allocation=0 is a diagnostic placeholder; the allocation was not reached")
    byte_ok = compare("byte-writer", a[1], b[1])
    print(f"Word-writer proto IDs: {a[3]}/{b[3]}")
    # Wide values depend on the target's external precision helper and table
    # iteration. Show them separately so they cannot hide a stable probe diff.
    a_stable = [c for c in a[2] if c[2].split()[1] != "8"]
    b_stable = [c for c in b[2] if c[2].split()[1] != "8"]
    word_ok = compare("word-writer (2/4 bytes)", a_stable, b_stable)
    a_wide = [c for c in a[2] if c[2].split()[1] == "8"]
    b_wide = [c for c in b[2] if c[2].split()[1] == "8"]
    wide_ok = compare("word-writer (8 bytes)", a_wide, b_wide) if a_wide or b_wide else True
    if missing:
        # This report is a valid prefix, not a complete decode checkpoint.
        prefix_ok = all(x[2] == y[2] for aa, bb in ((a[1], b[1]), (a[2], b[2]))
                        for x, y in zip(aa, bb))
        return 2 if prefix_ok else 1
    return 0 if byte_ok and word_ok and wide_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
