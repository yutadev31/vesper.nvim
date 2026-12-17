local c = require("vesper.palette")

return {
  OilEmpty = { link = "NonText" },
  OilHidden = { fg = c.fg2 },
  OilDir = { link = "Directory" },
  OilDirHidden = { link = "OilHidden" },
  OilDirIcon = { link = "OilDir" },
  OilFile = { fg = c.fg0 },
  OilFileHidden = { link = "OilHidden" },
  OilSocket = { fg = c.orange },
  OilSocketHidden = { link = "OilHidden" },
  OilLink = { fg = c.cyan },
  OilLinkHidden = { link = "OilHidden" },
  OilLinkTarget = { fg = c.fg2 },
  OilLinkTargetHidden = { link = "OilHidden" },
  OilOrphanLink = { link = "DiagnosticError" },
  OilOrphanLinkHidden = { link = "OilOrphanLink" },
  OilOrphanLinkTarget = { link = "OilOrphanLink" },
  OilOrphanLinkTargetHidden = { link = "OilOrphanLink" },

  OilCreate = { link = "diffAdded" },
  OilDelete = { link = "diffRemoved" },
  OilMove = { link = "diffChanged" },
  OilCopy = { link = "diffAdded" },
  OilChange = { link = "diffChanged" },
  OilRestore = { link = "diffAdded" },
  OilPurge = { link = "diffRemoved" },
}
