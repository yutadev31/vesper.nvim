local c = require("vesper.palette")

local function mode(accent)
  return { a = { fg = c.bg0, bg = accent, gui = "bold" } }
end

local normal = mode(c.accent)
normal.b = { fg = c.fg1, bg = c.bg3 }
normal.c = { fg = c.fg0, bg = c.bg2 }

return {
  normal = normal,
  insert = mode(c.green),
  visual = mode(c.accent2),
  replace = mode(c.red),
  command = mode(c.yellow),
  terminal = mode(c.cyan),
  inactive = {
    a = { fg = c.fg2, bg = c.bg1 },
    b = { fg = c.fg2, bg = c.bg1 },
    c = { fg = c.fg2, bg = c.bg1 },
  },
}
