# Luarmor Deobfuscator

[![CI](https://github.com/Pokoy1337/luarmor-dmper/actions/workflows/ci.yml/badge.svg)](https://github.com/Pokoy1337/luarmor-dmper/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Node.js](https://img.shields.io/badge/Node.js-18%2B-green.svg)](https://nodejs.org/)
[![Python](https://img.shields.io/badge/Python-3.10%2B-yellow.svg)](https://www.python.org/)
[![Status](https://img.shields.io/badge/status-work%20in%20progress-orange.svg)](STATUS.md)

**Discord: `@pokoy_v_teple`**

> ## ⚠️ Work in progress
>
> **The payload is not recovered yet.** On the reference sample the dumper stops at
> `error("devirt: ...")` markers and one unresolved external helper (`math_floor_precision`),
> so the result is a **partial** lift, not a runnable script. **The dumper still needs more work.**
> Details, numbers and the exact blockers are in [STATUS.md](STATUS.md); the current partial
> output is in [`status/loadstring2_partial_dump.lua`](status/loadstring2_partial_dump.lua).
>
> *Русская версия: payload пока **не восстановлен**, дампер **ещё нужно дорабатывать**. Результат
> содержит маркеры `error("devirt: ...")` там, где лифт останавливается. Подробности — в [STATUS.md](STATUS.md).*

Luarmor Deobfuscator is an offline toolkit for scripts whose payload sits behind a **Luraph v15.x
virtual machine** (the layer found in Luarmor-wrapped scripts). It runs the target inside a fake
Roblox/executor environment, collects what the VM reveals, and tries to lift the VM bytecode back
into readable Luau.

Everything runs locally. No Roblox client and no network access are needed.

## How it works

```
protected script
  -> 1. AST analysis & hooks      (src/vmmap.js, core/obfuscators/luraph_v15/vmmap.py)
  -> 2. sandboxed run             (runtime/envlog.luau + patched Luau, src/harness.js)
  -> 3. live constant decryption  (core/obfuscators/luraph_v15/devirt.py)
  -> 4. CFG / SSA lifting         (core/structure.py, core/loops.py, core/ir.py)
  -> 5. polish & naming           (core/backend.py, core/names.py, core/spacing.py)
  -> Luau source (partial where the lifter cannot prove a value)
```

The lifter fails loudly: a function or block it cannot lift becomes an explicit
`error("devirt: ...")` stub instead of guessed code. Internals: [docs/TECHNICAL.md](docs/TECHNICAL.md).

## Requirements

- Node.js 18+
- Python 3.10+
- A patched `luau` and `luau-ast` in `bin/` (see below)

`bin/` ships prebuilt binaries inherited from the original archive: `luau.exe` / `luau-ast.exe`
(Windows x64) and `luau` / `luau-ast` (Android aarch64, used by Termux). On Linux x86-64 or macOS,
build them once:

```bash
python build_luau.py          # needs git, cmake, a C++ compiler; clones Luau 0.739 and applies the patches
```

You can also point to your own binaries with `DEOB_LUAU` and `DEOB_LUAU_AST`.
The prebuilt binaries were not rebuilt or audited for this release; rebuild them yourself if you
want to verify them.

## Usage

```bash
git clone https://github.com/Pokoy1337/luarmor-dmper.git
cd luarmor-dmper

node deob.js input.lua                     # result goes to ./output/<name>
node deob.js input.lua -o result.lua       # explicit output path
node deob.js ./folder/                     # batch: every .lua/.luau/.txt in the folder
node deob.js input.lua --no-devirt         # fast trace-only mode, skips bytecode lifting
node deob.js input.lua --detect            # print the detected protection and exit
node deob.js input.lua --plugin luraph_v15 # force the VM lifter (also for Luarmor-client files)
```

Android / Termux: `./run-termux.sh input.lua` (copies the ARM binaries to an executable location first).

If your Python command is not `python3`, set `PYTHON_BIN` (`py`, `python`, a venv binary).

Every output file starts with a watermark line, and a partial result also gets a warning line.

### Options

| Option | Default | Description |
|---|---|---|
| `-o`, `--output <file>` | `./output/<name>` | Output path (single input only) |
| `--no-devirt` | off | Trace only, skip VM bytecode lifting |
| `--no-hooks` | off | Disable VM closure entry instrumentation |
| `--no-fold` | off | Disable loop and helper folding in trace mode |
| `--timeout <sec>` | `90` | Hard timeout per Luau execution pass |
| `--budget <sec>` | `30` | Soft execution budget for the script |
| `--max-runs <n>` | `12` | Maximum reruns for anti-tamper traps |
| `--devirt-rounds <n>` | `200` | Maximum constant-decryption rounds |
| `--plugin <name>` | auto | Force a detector: `luraph_v15` or `luarmor_client` |
| `--outer <script.lua>` | | Outer script for a bare inner VM chunk dump |
| `--detect` | off | Print the detected protection, then exit |
| `--debug` | off | Keep intermediate files next to the output |

## Repository layout

| Path | What it is |
|---|---|
| `deob.js` | CLI entry point |
| `src/` | Node driver: detection, harness, VM mapping, dump unwrapping |
| `core/` | Python lifter: symbolic execution, CFG, loop recovery, codegen, naming |
| `runtime/` | Luau sandbox: fake Roblox/executor environment (`envlog.luau`) |
| `bin/` | Patched Luau binaries |
| `build_luau.py` | Builds the patched Luau binaries |
| `tools/` | Per-pass regression checks (`check_*.py`, run with `python tools/run_checks.py`) and probe inspection helpers |
| `test/` | Unit tests (`npm test`) |
| `status/` | Current partial output of the dumper |
| `docs/TECHNICAL.md` | Internals |

## Forking and contributing

Forks are welcome (https://github.com/Pokoy1337/luarmor-dmper). See [CONTRIBUTING.md](CONTRIBUTING.md). The most useful work right now is
clearing the blockers listed in [STATUS.md](STATUS.md).

```bash
npm test                      # unit tests
python tools/run_checks.py    # lifter regression checks
```

## Credits

- Based on the Luraph v15 deobfuscator that came in the source archive. That README credited
  Aditya-lua / `@adi.codz` (Node rebuild) and `ccjvwsod` on Discord (original source); the
  license holder named in the archive is `caomod2077`. Their MIT notice is kept in [LICENSE](LICENSE).
- Modified, extended and packaged as **Luarmor Deobfuscator** by **`@pokoy_v_teple`** (Discord).

## License

[MIT](LICENSE).
