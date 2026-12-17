#!/usr/bin/env python3
"""Generate a btop theme from the repository palette."""

import argparse
import json
import re
from pathlib import Path

PALETTE_PATH = Path(__file__).resolve().parents[1] / "colors.json"
COLORS = {
    "main_bg": "bg0",
    "main_fg": "fg0",
    "title": "accent",
    "hi_fg": "accent2",
    "selected_bg": "bg3",
    "selected_fg": "fg0",
    "inactive_fg": "fg2",
    "graph_text": "fg1",
    "meter_bg": "bg3",
    "proc_misc": "accent",
    "cpu_box": "fg2",
    "mem_box": "fg2",
    "net_box": "fg2",
    "proc_box": "fg2",
    "div_line": "bg3",
}
GRADIENTS = {
    "temp": ("green", "yellow", "red"),
    "cpu": ("accent", "accent2", "red"),
    "free": ("cyan", "green", "green"),
    "cached": ("cyan", "accent", "accent2"),
    "available": ("cyan", "accent", "green"),
    "used": ("green", "yellow", "red"),
    "download": ("cyan", "accent", "accent2"),
    "upload": ("green", "yellow", "orange"),
    "process": ("fg2", "accent", "red"),
}


def render_color(palette: dict, key: str, palette_key: str) -> str:
    if palette_key not in palette:
        raise ValueError(f"missing palette color {palette_key!r}")

    color = palette[palette_key]
    if not isinstance(color, str) or not re.fullmatch(r"#[0-9a-fA-F]{6}", color):
        raise ValueError(f"palette color {palette_key!r} must be in #RRGGBB format")

    return f'theme[{key}]="{color}"'


def render_theme(palette: object) -> str:
    if not isinstance(palette, dict):
        raise ValueError("expected a JSON object")

    lines = ["# Generated from colors.json by scripts/generate_btop.py.", ""]
    lines.extend(
        render_color(palette, key, palette_key) for key, palette_key in COLORS.items()
    )

    for name, colors in GRADIENTS.items():
        lines.append("")
        for stop, palette_key in zip(("start", "mid", "end"), colors):
            lines.append(render_color(palette, f"{name}_{stop}", palette_key))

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
