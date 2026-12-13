#!/usr/bin/env bash
# Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
set -euo pipefail

project_dir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
# Android shared storage may be mounted noexec. Keep this distribution's
# executables separate from the binaries used by older projects.
private_dir="${XDG_DATA_HOME:-$HOME/.local/share}/luarmor-deobfuscator"
mkdir -p -- "$private_dir/bin"
for tool in luau luau-ast; do
    dest="$private_dir/bin/$tool"
    if ! cmp -s -- "$project_dir/bin/$tool" "$dest"; then
        tmp="$(mktemp "$dest.XXXXXX")"
        trap 'rm -f -- "$tmp"' EXIT
        cp -- "$project_dir/bin/$tool" "$tmp"
        chmod 755 -- "$tmp"
        mv -f -- "$tmp" "$dest"
        trap - EXIT
    fi
done

export DEOB_LUAU="$private_dir/bin/luau"
export DEOB_LUAU_AST="$private_dir/bin/luau-ast"
export TMPDIR="${TMPDIR:-${PREFIX:+$PREFIX/tmp}}"
export TMPDIR="${TMPDIR:-$private_dir/tmp}"
mkdir -p -- "$TMPDIR"

if [[ "${1:-}" == --static ]]; then
    shift
    export PYTHONPATH="$project_dir/core"
    export PYTHONHASHSEED="${PYTHONHASHSEED:-0}"
    exec "${PYTHON_BIN:-python3}" "$project_dir/core/obfuscators/luraph_v15/devirt.py" "$@"
fi
exec node "$project_dir/deob.js" "$@"
