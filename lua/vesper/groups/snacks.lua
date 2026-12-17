local c = require("vesper.palette")

local groups = {
  SnacksPicker = { link = "NormalFloat" },
  SnacksPickerBorder = { link = "FloatBorder" },
  SnacksPickerTitle = { link = "FloatTitle" },
  SnacksPickerFooter = { fg = c.fg2, bg = c.bg1 },
  SnacksPickerCursorLine = { bg = c.bg3 },
  SnacksPickerInputBorder = { fg = c.accent, bg = c.bg1 },
  SnacksPickerPrompt = { fg = c.accent, bg = c.bg1 },
  SnacksPickerMatch = { fg = c.accent, bold = true },
  SnacksPickerSelected = { fg = c.accent2, bold = true },
  SnacksPickerToggle = { fg = c.cyan },
  SnacksPickerFile = { fg = c.fg0 },
  SnacksPickerDirectory = { link = "Directory" },
  SnacksPickerDir = { fg = c.fg2 },
  SnacksPickerTree = { fg = c.fg2 },
  SnacksPickerPathHidden = { fg = c.fg2 },
  SnacksPickerPathIgnored = { fg = c.fg2, italic = true },
  SnacksPickerGitStatusAdded = { link = "diffAdded" },
  SnacksPickerGitStatusModified = { link = "diffChanged" },
  SnacksPickerGitStatusDeleted = { link = "diffRemoved" },
  SnacksPickerGitStatusRenamed = { fg = c.accent },
  SnacksPickerGitStatusCopied = { fg = c.cyan },
  SnacksPickerGitStatusUntracked = { fg = c.accent2 },
  SnacksPickerGitStatusStaged = { link = "DiagnosticOk" },
  SnacksPickerGitStatusUnmerged = { link = "DiagnosticError" },

  SnacksDashboardNormal = { link = "Normal" },
  SnacksDashboardHeader = { link = "Title" },
  SnacksDashboardTitle = { link = "Title" },
  SnacksDashboardDesc = { fg = c.fg0 },
  SnacksDashboardFile = { fg = c.fg1 },
  SnacksDashboardDir = { fg = c.fg2 },
  SnacksDashboardFooter = { fg = c.fg2 },
  SnacksDashboardIcon = { fg = c.accent2 },
  SnacksDashboardKey = { fg = c.accent, bold = true },
  SnacksDashboardSpecial = { link = "Special" },

  SnacksNotifierMinimal = { link = "NormalFloat" },
  SnacksNotifierHistory = { link = "Normal" },
  SnacksNotifierHistoryTitle = { link = "Title" },
  SnacksNotifierHistoryDateTime = { fg = c.fg2 },

  SnacksInputNormal = { link = "NormalFloat" },
  SnacksInputBorder = { fg = c.accent, bg = c.bg1 },
  SnacksInputTitle = { link = "FloatTitle" },
  SnacksInputPrompt = { fg = c.accent },
  SnacksInputIcon = { fg = c.accent2 },
  SnacksIndent = { fg = c.bg3, nocombine = true },
  SnacksIndentScope = { fg = c.accent, nocombine = true },
  SnacksIndentChunk = { link = "SnacksIndentScope" },
  SnacksZenIcon = { fg = c.accent2 },
}

local notification_colors = {
  Trace = c.accent2,
  Debug = c.fg2,
  Info = c.cyan,
  Warn = c.yellow,
  Error = c.red,
}

for level, color in pairs(notification_colors) do
  groups["SnacksNotifier" .. level] = { link = "NormalFloat" }
  groups["SnacksNotifierBorder" .. level] = { fg = color, bg = c.bg1 }
  groups["SnacksNotifierTitle" .. level] = { fg = color, bg = c.bg1, bold = true }
  groups["SnacksNotifierFooter" .. level] = { fg = color, bg = c.bg1 }
  groups["SnacksNotifierIcon" .. level] = { fg = color }
end

return groups
