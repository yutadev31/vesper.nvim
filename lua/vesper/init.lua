local c = require("vesper.palette")

local M = {}

local groups = {
  (require("vesper.groups.core")),
  (require("vesper.groups.treesitter")),
  (require("vesper.groups.oil")),
  (require("vesper.groups.neogit")),
  (require("vesper.groups.navic")),
  (require("vesper.groups.snacks")),
}

local terminal = {
  c.bg1, c.red, c.green, c.yellow, c.accent, c.accent2, c.cyan, c.fg1,
  c.fg2, c.red, c.green, c.yellow, c.accent, c.accent2, c.cyan, c.fg0,
}

function M.load()
  vim.o.background = "dark"
  vim.cmd("highlight clear")
  vim.g.colors_name = "vesper"

  for _, definitions in ipairs(groups) do
    for name, spec in pairs(definitions) do
      vim.api.nvim_set_hl(0, name, spec)
    end
  end

  for index, color in ipairs(terminal) do
    vim.g["terminal_color_" .. (index - 1)] = color
  end
end

function M.setup()
  M.load()
end

return M
