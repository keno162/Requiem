#!/usr/bin/env python3
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
"""Run every tools/check_*.py and report PASS / FAIL / SKIP.

Usage: python tools/run_checks.py
Exit code 1 when any check fails. Checks that need runnable luau + luau-ast binaries are
reported as SKIP (never as PASS) when the binaries in bin/ do not run on this machine;
build them with `python build_luau.py` or set DEOB_LUAU / DEOB_LUAU_AST.
"""
import os
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
NEEDS_LUAU = {"check_codegen_values.py", "check_generic_for.py", "check_temp_local_budget.py"}


def _starts(exe):
    try:
        subprocess.run([exe, "-h"], capture_output=True, timeout=20)
        return True
    except (OSError, subprocess.SubprocessError):
        return False  # missing, wrong architecture ("Exec format error"), or hung


def luau_works():
    ext = ".exe" if os.name == "nt" else ""
    luau = os.environ.get("DEOB_LUAU") or str(ROOT / "bin" / ("luau" + ext))
    ast = os.environ.get("DEOB_LUAU_AST") or str(ROOT / "bin" / ("luau-ast" + ext))
    return _starts(luau) and _starts(ast)


def main():
    have_luau = luau_works()
    failed = 0
    for script in sorted(HERE.glob("check_*.py")):
        if script.name in NEEDS_LUAU and not have_luau:
            print(f"SKIP {script.name} (no runnable luau binary; run: python build_luau.py)")
            continue
        r = subprocess.run([sys.executable, "-I", str(script)], cwd=str(ROOT), capture_output=True, text=True, timeout=300)
        if r.returncode == 0:
            print(f"PASS {script.name}")
        else:
            failed += 1
            print(f"FAIL {script.name}\n{r.stdout}{r.stderr}")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
