# Vesper Theme

## Color Palette

| Name | Hex | Role |
|---|---:|---|
| `bg0` | `#12111A` | main background |
| `bg1` | `#181725` | panels / windows |
| `bg2` | `#222033` | elevated surfaces |
| `bg3` | `#2D2A42` | borders / selection |
| `fg0` | `#E7E4F5` | main text |
| `fg1` | `#C8C2DE` | secondary text |
| `fg2` | `#9088A8` | muted text / comments |
| `accent` | `#A5B4FC` | **primary periwinkle accent** |
| `accent2` | `#C4B5FD` | secondary lavender accent |
| `cyan` | `#89DCEB` | info / alt accent |
| `green` | `#A6E3A1` | success |
| `yellow` | `#F9E2AF` | warning |
| `orange` | `#FAB387` | strong warning / special |
| `red` | `#F38BA8` | error |

## Neovim

Add this repository to Neovim's runtime path with your plugin manager, then put
this in your `init.lua`:

```lua
vim.opt.termguicolors = true
vim.cmd.colorscheme("vesper")
```

### lualine

With [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) installed,
select the Vesper theme in your lualine setup.

```lua
require("lualine").setup({
  options = { theme = "vesper" },
})
```

## Alacritty

Theme file: [extra/alacritty/vesper.toml](extra/alacritty/vesper.toml).

## Herdr

Copy the settings from [extra/herdr/vesper.toml](extra/herdr/vesper.toml) into
`~/.config/herdr/config.toml`. If you already have a `[theme.custom]` table,
merge the color entries into it.

## rofi

Use [extra/rofi/vesper.rasi](extra/rofi/vesper.rasi) with
`rofi -show drun -theme /path/to/vesper.rasi`, or add
`@theme "/path/to/vesper.rasi"` to your rofi configuration.

## btop

Copy [extra/btop/vesper.theme](extra/btop/vesper.theme) to
`${XDG_CONFIG_HOME:-$HOME/.config}/btop/themes/` and select `vesper` under
`Color theme` in btop's options.

## Regenerating themes

After updating `colors.json`, run `bash scripts/generate.sh` to regenerate
the Neovim palette and the Alacritty, Herdr, rofi, and btop themes.
