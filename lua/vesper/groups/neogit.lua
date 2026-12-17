local c = require("vesper.palette")

local groups = {
  NeogitNormal = { link = "Normal" },
  NeogitFloat = { link = "NormalFloat" },
  NeogitFloatBorder = { link = "FloatBorder" },
  NeogitFold = { link = "Folded" },
  NeogitFoldColumn = { link = "FoldColumn" },
  NeogitSignColumn = { link = "SignColumn" },
  NeogitBranch = { fg = c.accent },
  NeogitBranchHead = { fg = c.accent, bold = true },
  NeogitRemote = { fg = c.accent2 },
  NeogitObjectId = { fg = c.fg2 },
  NeogitStash = { fg = c.orange },
  NeogitRebaseDone = { link = "DiagnosticOk" },
  NeogitTagName = { fg = c.yellow },
  NeogitTagDistance = { link = "NeogitObjectId" },
  NeogitStatusHEAD = { link = "NeogitBranchHead" },
  NeogitSectionHeader = { link = "Title" },
  NeogitSectionHeaderCount = { fg = c.fg2 },

  NeogitChangeModified = { link = "diffChanged" },
  NeogitChangeAdded = { link = "diffAdded" },
  NeogitChangeDeleted = { link = "diffRemoved" },
  NeogitChangeRenamed = { fg = c.accent },
  NeogitChangeUpdated = { link = "diffChanged" },
  NeogitChangeCopied = { fg = c.cyan },
  NeogitChangeNewFile = { link = "diffAdded" },
  NeogitChangeUnmerged = { link = "DiagnosticError" },

  NeogitHunkHeader = { fg = c.cyan, bg = c.bg1 },
  NeogitHunkHeaderHighlight = { fg = c.cyan, bg = c.bg2 },
  NeogitHunkHeaderCursor = { fg = c.cyan, bg = c.bg3 },
  NeogitDiffContext = { link = "Normal" },
  NeogitDiffContextHighlight = { fg = c.fg0, bg = c.bg1 },
  NeogitDiffContextCursor = { fg = c.fg0, bg = c.bg3 },
  NeogitDiffAdd = { link = "DiffAdd" },
  NeogitDiffAddHighlight = { fg = c.green, bg = c.bg2 },
  NeogitDiffAddCursor = { fg = c.green, bg = c.bg3 },
  NeogitDiffAddInline = { fg = c.bg0, bg = c.green },
  NeogitDiffDelete = { link = "DiffDelete" },
  NeogitDiffDeleteHighlight = { fg = c.red, bg = c.bg2 },
  NeogitDiffDeleteCursor = { fg = c.red, bg = c.bg3 },
  NeogitDiffDeleteInline = { fg = c.bg0, bg = c.red },
  NeogitDiffHeader = { fg = c.accent, bg = c.bg1, bold = true },
  NeogitDiffHeaderHighlight = { fg = c.accent, bg = c.bg2, bold = true },
  NeogitDiffHeaderCursor = { fg = c.accent, bg = c.bg3, bold = true },
  NeogitActiveItem = { link = "Visual" },

  NeogitFilePath = { fg = c.fg1 },
  NeogitCommitViewHeader = { link = "NeogitDiffHeader" },
  NeogitGraphAuthor = { fg = c.accent2 },
  NeogitGraphOrange = { fg = c.orange },
  NeogitSignatureGood = { link = "DiagnosticOk" },
  NeogitSignatureBad = { link = "DiagnosticError" },
  NeogitSignatureMissing = { link = "DiagnosticWarn" },
  NeogitSignatureNone = { link = "NeogitObjectId" },
  NeogitSignatureGoodUnknown = { link = "DiagnosticWarn" },
  NeogitSignatureGoodExpired = { link = "DiagnosticWarn" },
  NeogitSignatureGoodExpiredKey = { link = "DiagnosticWarn" },
  NeogitSignatureGoodRevokedKey = { link = "DiagnosticError" },

  NeogitPopupSectionTitle = { link = "Title" },
  NeogitPopupBranchName = { link = "NeogitBranchHead" },
  NeogitPopupBold = { bold = true },
  NeogitPopupSwitchKey = { fg = c.cyan },
  NeogitPopupSwitchEnabled = { fg = c.green },
  NeogitPopupSwitchDisabled = { fg = c.fg2 },
  NeogitPopupOptionKey = { link = "NeogitPopupSwitchKey" },
  NeogitPopupOptionEnabled = { link = "NeogitPopupSwitchEnabled" },
  NeogitPopupOptionDisabled = { link = "NeogitPopupSwitchDisabled" },
  NeogitPopupConfigKey = { link = "NeogitPopupSwitchKey" },
  NeogitPopupConfigEnabled = { link = "NeogitPopupSwitchEnabled" },
  NeogitPopupConfigDisabled = { link = "NeogitPopupSwitchDisabled" },
}

local graph = {
  Black = c.fg2,
  Red = c.red,
  Green = c.green,
  Yellow = c.yellow,
  Blue = c.accent,
  Purple = c.accent2,
  Cyan = c.cyan,
  White = c.fg0,
  Gray = c.fg1,
}

for name, color in pairs(graph) do
  groups["NeogitGraph" .. name] = { fg = color }
  groups["NeogitGraphBold" .. name] = { fg = color, bold = true }
end

return groups
