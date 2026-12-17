#!/usr/bin/env bash
set -euo pipefail

scripts_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_dir="$(dirname -- "$scripts_dir")"

generate_theme() (
    local generator="$1"
    local output="$2"
    local output_dir
    local temp_file

    output_dir="$(dirname -- "$output")"
    mkdir -p -- "$output_dir"

    temp_file="$(mktemp -- "$output_dir/.vesper.XXXXXX")"
    trap 'rm -f -- "$temp_file"' EXIT

    python3 "$generator" > "$temp_file"
    mv -fT -- "$temp_file" "$output"
)

shopt -s nullglob
generators=("$scripts_dir"/generate_*.py)

if (( ${#generators[@]} == 0 )); then
    printf 'No theme generators found in %s\n' "$scripts_dir" >&2
    exit 1
fi

for generator in "${generators[@]}"; do
    target="${generator##*/generate_}"
    target="${target%.py}"

    if [[ "$target" == neovim ]]; then
        generate_theme "$generator" "$repo_dir/lua/vesper/palette.lua"
    elif [[ "$target" == btop ]]; then
        generate_theme "$generator" "$repo_dir/extra/btop/vesper.theme"
    elif [[ "$target" == rofi ]]; then
        generate_theme "$generator" "$repo_dir/extra/rofi/vesper.rasi"
    else
        generate_theme "$generator" "$repo_dir/extra/$target/vesper.toml"
    fi
done
