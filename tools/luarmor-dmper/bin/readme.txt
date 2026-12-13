Luarmor Deobfuscator | @pokoy_v_teple (Discord)

Patched Luau binaries used by the sandbox and the AST tools:
  luau.exe, luau-ast.exe   Windows x64
  luau, luau-ast           Android aarch64 (Termux)

They come from the original archive and were not rebuilt or audited for this release.
On Linux x86-64 / macOS (or to rebuild any of them) run from the repo root:
  python build_luau.py
Or set DEOB_LUAU and DEOB_LUAU_AST to your own binaries.
