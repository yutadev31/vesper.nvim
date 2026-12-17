#!/usr/bin/env python3
"""Generate a Herdr TOML theme from the repository palette."""

import argparse
import json
import re
from pathlib import Path

PALETTE_PATH = Path(__file__).resolve().parents[1] / "colors.json"
COLORS = {
    "accent": "accent",
    "panel_bg": "bg1",
    "sidebar_bg": "bg1",
    "active_row_bg": "bg2",
    "selection_bg": "bg3",
    "surface0": "bg2",
    "surface1": "bg3",
    "surface_dim": "bg0",
    "overlay0": "fg2",
    "overlay1": "fg1",
    "text": "fg0",
    "subtext0": "fg1",
    "mauve": "accent2",
    "green": "green",
    "yellow": "yellow",
    "red": "red",
    "blue": "accent",
    "teal": "cyan",
    "peach": "orange",
}


def render_theme(palette: object) -> str:
    if not isinstance(palette, dict):
        raise ValueError("expected a JSON object")

    lines = ["[theme.custom]"]

    for key, palette_key in COLORS.items():
        if palette_key not in palette:
            raise ValueError(f"missing palette color {palette_key!r}")

        color = palette[palette_key]
        if not isinstance(color, str) or not re.fullmatch(r"#[0-9a-fA-F]{6}", color):
            raise ValueError(f"palette color {palette_key!r} must be in #RRGGBB format")

        lines.append(f'{key} = "{color}"')

    return "\n".join(lines) + "\n"


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.parse_args()

    try:
        palette = json.loads(PALETTE_PATH.read_text(encoding="utf-8"))
        theme = render_theme(palette)
    except (OSError, ValueError) as error:
        parser.exit(1, f"{PALETTE_PATH}: {error}\n")

    print(theme, end="")


if __name__ == "__main__":
    main()
