# Contributing

Forks and pull requests are welcome. Contact: Discord `@pokoy_v_teple`.

## Setup

```bash
npm test                      # unit tests
python tools/run_checks.py    # lifter regression checks (check_*.py)
```

`check_temp_local_budget.py` needs a runnable `bin/luau`. On Linux x86-64 and macOS run
`python build_luau.py` first; without it the runner reports that check as skipped.

## Rules

- Never invent build-dependent data (constants, decoder values, helper behavior). If a value is not
  in a trace or snapshot of the same build, keep the `error("devirt: ...")` marker.
- Never present a partial result as complete.
- Add or extend a `tools/check_*.py` for every lifter fix, so it stays fixed.
- Keep the MIT license notice. When you add a source file, copy the one-line header used by the
  other files (`Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT`).
- Do not commit protected third-party scripts, keys or personal data. Use a minimal synthetic case.

Open work is tracked in [STATUS.md](STATUS.md).
