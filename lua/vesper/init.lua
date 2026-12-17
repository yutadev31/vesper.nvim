local c = require("vesper.palette")

local M = {}

local groups = {
  Normal = { fg = c.fg0, bg = c.bg0 },
  NormalFloat = { fg = c.fg0, bg = c.bg1 },
  FloatBorder = { fg = c.fg2, bg = c.bg1 },
  FloatTitle = { fg = c.accent, bg = c.bg1, bold = true },
  ColorColumn = { bg = c.bg1 },
  Cursor = { fg = c.bg0, bg = c.accent },
  CursorLine = { bg = c.bg1 },
  CursorLineNr = { fg = c.accent, bold = true },
  LineNr = { fg = c.fg2 },
  WinSeparator = { fg = c.bg3 },
  Folded = { fg = c.fg2, bg = c.bg1 },
  FoldColumn = { fg = c.fg2 },
  SignColumn = { fg = c.fg2 },
  NonText = { fg = c.fg2 },
  Whitespace = { fg = c.bg3 },
  Visual = { bg = c.bg3 },
  MatchParen = { fg = c.accent, bg = c.bg3, bold = true },
  Search = { fg = c.bg0, bg = c.accent },
  IncSearch = { fg = c.bg0, bg = c.yellow },
  CurSearch = { link = "IncSearch" },
  Substitute = { fg = c.bg0, bg = c.orange },

  Pmenu = { fg = c.fg1, bg = c.bg1 },
  PmenuSel = { fg = c.fg0, bg = c.bg3 },
  PmenuSbar = { bg = c.bg2 },
  PmenuThumb = { bg = c.fg2 },
  StatusLine = { fg = c.fg0, bg = c.bg2 },
  StatusLineNC = { fg = c.fg2, bg = c.bg1 },
  TabLine = { fg = c.fg2, bg = c.bg1 },
  TabLineFill = { bg = c.bg1 },
  TabLineSel = { fg = c.accent, bg = c.bg2, bold = true },
  Title = { fg = c.accent, bold = true },
  Directory = { fg = c.accent },
  ErrorMsg = { fg = c.red },
  WarningMsg = { fg = c.yellow },
  MoreMsg = { fg = c.green },

  Comment = { fg = c.fg2, italic = true },
  Constant = { fg = c.orange },
  String = { fg = c.green },
  Character = { link = "String" },
  Number = { link = "Constant" },
  Boolean = { link = "Constant" },
  Identifier = { fg = c.fg0 },
  Function = { fg = c.accent },
  Statement = { fg = c.accent2 },
  Operator = { fg = c.cyan },
  PreProc = { fg = c.accent2 },
  Type = { fg = c.cyan },
  Special = { fg = c.orange },
  Delimiter = { fg = c.fg1 },
  Underlined = { fg = c.accent, underline = true },
  Error = { fg = c.red },
  Todo = { fg = c.yellow, bold = true },

  ["@variable"] = { link = "Identifier" },
  ["@variable.builtin"] = { link = "Special" },
  ["@variable.parameter"] = { fg = c.fg1 },
  ["@variable.member"] = { fg = c.accent2 },
  ["@module"] = { fg = c.cyan },
  ["@module.builtin"] = { link = "@variable.builtin" },
  ["@constant.builtin"] = { link = "@variable.builtin" },
  ["@attribute"] = { fg = c.yellow },

  ["@string.regexp"] = { fg = c.cyan },
  ["@string.escape"] = { fg = c.orange, bold = true },
  ["@string.special"] = { link = "Special" },
  ["@string.special.url"] = { link = "Underlined" },
  ["@punctuation"] = { link = "Delimiter" },
  ["@punctuation.special"] = { link = "Special" },

  ["@function"] = { link = "Function" },
  ["@function.builtin"] = { fg = c.cyan },
  ["@function.macro"] = { link = "PreProc" },
  ["@function.method"] = { link = "@function" },
  ["@constructor"] = { link = "Type" },
  ["@type"] = { link = "Type" },
  ["@type.builtin"] = { fg = c.cyan, italic = true },
  ["@type.definition"] = { fg = c.cyan, bold = true },
  ["@keyword"] = { link = "Statement" },
  ["@keyword.operator"] = { link = "Operator" },
  ["@keyword.import"] = { link = "PreProc" },
  ["@keyword.return"] = { fg = c.accent2, bold = true },
  ["@keyword.exception"] = { fg = c.red },
  ["@keyword.directive"] = { link = "PreProc" },

  ["@comment.documentation"] = { fg = c.fg1, italic = true },
  ["@comment.error"] = { fg = c.red, bold = true },
  ["@comment.warning"] = { fg = c.orange, bold = true },
  ["@comment.todo"] = { link = "Todo" },
  ["@comment.note"] = { fg = c.cyan, bold = true },

  ["@markup.heading"] = { link = "Title" },
  ["@markup.heading.2"] = { fg = c.accent2, bold = true },
  ["@markup.strong"] = { bold = true },
  ["@markup.italic"] = { italic = true },
  ["@markup.strikethrough"] = { strikethrough = true },
  ["@markup.underline"] = { underline = true },
  ["@markup.quote"] = { link = "Comment" },
  ["@markup.link"] = { fg = c.accent },
  ["@markup.link.url"] = { link = "Underlined" },
  ["@markup.raw"] = { fg = c.green },
  ["@markup.list"] = { fg = c.accent2 },
  ["@markup.list.checked"] = { fg = c.green },
  ["@markup.list.unchecked"] = { fg = c.fg2 },

  ["@tag"] = { fg = c.accent },
  ["@tag.attribute"] = { fg = c.accent2 },
  ["@tag.delimiter"] = { link = "Delimiter" },

  DiffAdd = { fg = c.green, bg = c.bg1 },
  DiffChange = { bg = c.bg2 },
  DiffDelete = { fg = c.red, bg = c.bg1 },
  DiffText = { fg = c.cyan, bg = c.bg3 },
  diffAdded = { fg = c.green },
  diffChanged = { fg = c.yellow },
  diffRemoved = { fg = c.red },

  SpellBad = { sp = c.red, undercurl = true },
  SpellCap = { sp = c.yellow, undercurl = true },
  SpellLocal = { sp = c.cyan, undercurl = true },
  SpellRare = { sp = c.accent2, undercurl = true },
  LspReferenceText = { bg = c.bg2 },
  LspReferenceRead = { link = "LspReferenceText" },
  LspReferenceWrite = { link = "LspReferenceText" },
  LspInlayHint = { fg = c.fg2, bg = c.bg1 },
}

local diagnostics = {
  Error = c.red,
  Warn = c.yellow,
  Info = c.cyan,
  Hint = c.accent2,
  Ok = c.green,
}

local terminal = {
  c.bg1, c.red, c.green, c.yellow, c.accent, c.accent2, c.cyan, c.fg1,
  c.fg2, c.red, c.green, c.yellow, c.accent, c.accent2, c.cyan, c.fg0,
}


function M.load()
  vim.o.background = "dark"
  vim.cmd("highlight clear")
  vim.g.colors_name = "vesper"

  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  for severity, color in pairs(diagnostics) do
    vim.api.nvim_set_hl(0, "Diagnostic" .. severity, { fg = color })
    vim.api.nvim_set_hl(0, "DiagnosticUnderline" .. severity, { sp = color, undercurl = true })
  end

  for index, color in ipairs(terminal) do
    vim.g["terminal_color_" .. (index - 1)] = color
  end
end

function M.setup()
  M.load()
end

return M
