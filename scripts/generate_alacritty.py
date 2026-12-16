#!/usr/bin/env python3
"""Generate an Alacritty TOML theme from the repository palette."""

import argparse
import json
import re
from pathlib import Path

PALETTE_PATH = Path(__file__).resolve().parents[1] / "colors.json"
NORMAL = {
    "black": "bg1",
    "red": "red",
    "green": "green",
    "yellow": "yellow",
    "blue": "accent",
    "magenta": "accent2",
    "cyan": "cyan",
    "white": "fg1",
}
SECTIONS = {
    "primary": {"background": "bg0", "foreground": "fg0"},
    "cursor": {"text": "bg0", "cursor": "accent"},
    "selection": {"text": "fg0", "background": "bg3"},
    "normal": NORMAL,
    "bright": {**NORMAL, "black": "fg2", "white": "fg0"},
}


def render_theme(palette: object) -> str:
    if not isinstance(palette, dict):
        raise ValueError("expected a JSON object")

    sections = []

    for section, mapping in SECTIONS.items():
        lines = [f"[colors.{section}]"]

        for key, palette_key in mapping.items():
            if palette_key not in palette:
                raise ValueError(f"missing palette color {palette_key!r}")

            color = palette[palette_key]
            if not isinstance(color, str) or not re.fullmatch(
                r"#[0-9a-fA-F]{6}", color
            ):
                raise ValueError(
                    f"palette color {palette_key!r} must be in #RRGGBB format"
                )

            lines.append(f'{key} = "{color}"')

        sections.append("\n".join(lines))

    return "\n\n".join(sections) + "\n"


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
