# Status

Luarmor Deobfuscator | `@pokoy_v_teple` (Discord)

## In short

- **The payload is not recovered yet.**
- **The dumper still needs work.** It lifts part of the VM, then stops at explicit
  `error("devirt: ...")` markers.
- Output with markers is a diagnostic, not source you can run. The CLI says so on stderr and writes
  a warning line at the top of the result file.

## Reference result

[`loadstring2_partial_dump.lua`](status/loadstring2_partial_dump.lua) is the current dumper output on
the one protected sample the work was done against.

| Item | Value |
|---|---|
| Functions lifted | 36 |
| `error("devirt: ...")` markers in the file | 13 |
| Unstructured jumps | 0 |
| Unresolved external helper calls | 1 (`math_floor_precision`) |
| Passes `luau-ast` syntax check | yes (per the original run report) |

The protected input and the trace snapshots used to produce this file are **not** in the repository.
Seven `luraph_runtime1..7` functions in the dump are stubs on purpose: they are VM runtime functions
(`LPH_ENCFUNC` decryptors) that are not part of the script and were not lifted.

## Known blockers

Each one is listed with what is known and what was deliberately **not** guessed.

1. **`math_floor_precision`.** A real external environment function whose name comes from a decrypted
   `_ENV` key. It is not defined in the script or in any saved snapshot. The only trace carrying that
   name belongs to a different build (fingerprint mismatch) and does not apply. Needs: a trace from
   this exact build, or the implementation from an unprotected client. No substitute value is used.
2. **Decoder operand 208, table 218, at `248:7414`.** The operand changes from 203 to 208. The value
   for 203 is stored, the value for 208 is not, so the branch stays fail-closed.
3. **`r800002` at `248:1760`.** The incoming fact is already unknown at `248:1757` on the only saved
   path, so the multiplication that follows cannot be resolved.
4. **Symbolic stores into the proto array.** Most of the other markers are
   `symbolic value store into proto array` at `248:69, 196, 214, 466, 539, 815, 915, 1015, 1146, 1648`,
   plus `index nil` at `248:1447` and an undecoded constant at `248:150`.
5. **Non-determinism.** The same input has produced different function and marker counts between runs
   depending on `--devirt-rounds` and `--max-runs`. Compare several runs (and use `--debug`) before
   trusting a single result.
6. **Luarmor client detection.** Files that look like the Luarmor whitelist client are auth-gated
   loaders. The CLI skips them by default; `--plugin luraph_v15` forces the VM lifter on an extracted
   chunk. This path is untested.

## Ground rules for changes

- No invented values. Offsets, constants, decoder outputs and helper semantics come from a saved
  trace/snapshot of the same build, or the lifter keeps failing loudly.
- A result with markers is never presented as complete.
- Build-dependent values go through the existing fingerprint checks; a trace from another build is
  not reused.

## Suggested next steps

- Blocker 1: get a same-build trace of `math_floor_precision`, or its implementation from an
  unprotected client, and add it as a modelled helper in the sandbox runtime.
- Blockers 2 and 3: capture a same-decoder value for operand 208 and an input fact for `r800002`
  from a run of the same build; both are currently missing from every stored snapshot.
- Blocker 5: make the round/run modes converge so repeated runs give the same marker set.

## Not included in this release

- The protected input files, trace/probe snapshots and third-party sample scripts from the original
  archive.
- The fuller test suite referenced by older notes (cross-language protocol test, byte-for-byte golden
  outputs). What ships: `npm test` and `tools/check_*.py`.
- `check_lazy_operand_decoder.py`, which depended on a private trace snapshot.
