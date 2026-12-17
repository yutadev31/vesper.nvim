#!/usr/bin/env python3
"""Generate a rofi Rasi theme from the repository palette."""

import argparse
import json
import re
from pathlib import Path

PALETTE_PATH = Path(__file__).resolve().parents[1] / "colors.json"
COLORS = {
    "base": "bg0",
    "panel": "bg1",
    "surface": "bg2",
    "outline": "bg3",
    "foreground": "fg0",
    "muted": "fg2",
    "accent": "accent",
    "urgent": "red",
}

WIDGETS = """\
window {
    background-color: @panel;
    width: 520px;
    border: 1px;
    border-radius: 10px;
    padding: 12px;
}

mainbox {
    spacing: 8px;
}

inputbar {
    background-color: @base;
    border-radius: 6px;
    padding: 8px;
    spacing: 8px;
}

prompt {
    text-color: @accent;
}

entry {
    placeholder-color: @muted;
}

listview {
    spacing: 4px;
    lines: 8;
    columns: 1;
}

element, button {
    border-radius: 6px;
    padding: 6px 8px;
}

element-icon {
    margin: 0 8px 0 0;
    size: 1em;
}

element-text, element-icon {
    text-color: inherit;
}

element normal.active, element alternate.active {
    text-color: @accent;
}

element normal.urgent, element alternate.urgent {
    text-color: @urgent;
}

element selected.normal, button selected {
    background-color: @surface;
    text-color: @accent;
}

element selected.active {
    background-color: @accent;
    text-color: @base;
}

element selected.urgent {
    background-color: @urgent;
    text-color: @base;
}

scrollbar {
    handle-color: @muted;
}
"""


def render_theme(palette: object) -> str:
    if not isinstance(palette, dict):
        raise ValueError("expected a JSON object")

    lines = ["/* Generated from colors.json by scripts/generate_rofi.py. */", "* {"]

    for key, palette_key in COLORS.items():
        if palette_key not in palette:
            raise ValueError(f"missing palette color {palette_key!r}")

        color = palette[palette_key]
        if not isinstance(color, str) or not re.fullmatch(r"#[0-9a-fA-F]{6}", color):
            raise ValueError(f"palette color {palette_key!r} must be in #RRGGBB format")

        lines.append(f"    {key}: {color};")

    lines.extend(
        [
            "",
            "    background-color: transparent;",
            "    text-color: @foreground;",
            "    border-color: @outline;",
            "}",
            "",
            WIDGETS,
        ]
    )
    return "\n".join(lines)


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
