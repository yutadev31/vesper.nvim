#!/usr/bin/env python3
"""Generate a Neovim Lua palette from the repository palette."""

import json
import re

from pathlib import Path

PALETTE_PATH = Path(__file__).resolve().parents[1] / "colors.json"


def main() -> None:
    try:
        palette = json.loads(PALETTE_PATH.read_text(encoding="utf-8"))
        if not isinstance(palette, dict):
            raise ValueError("expected a JSON object")

        lines = ["-- Generated from colors.json by scripts/generate.sh.", "return {"]

        for key, color in palette.items():
            if not re.fullmatch(r"[a-z][a-z0-9_]*", key):
                raise ValueError(f"invalid palette key {key!r}")
            if not isinstance(color, str) or not re.fullmatch(r"#[0-9a-fA-F]{6}", color):
                raise ValueError(f"palette color {key!r} must be in #RRGGBB format")

            lines.append(f'  ["{key}"] = "{color}",')

        lines.append("}")
    except (OSError, ValueError) as error:
        raise SystemExit(f"{PALETTE_PATH}: {error}") from error

    print("\n".join(lines))


if __name__ == "__main__":
    main()
