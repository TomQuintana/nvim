-- milo: reparto de colores de Cursor + pasteles de Catppuccin Mocha + errores de Tokyo Night
vim.cmd("highlight clear")

local palette = require("cursor-dark.palette")
local original = palette.base
palette.base = vim.tbl_extend("force", original, {
  keyword = "#73d9a0",
  string = "#f5c2e7",
  number = "#f9e2af",
  constant = "#f9e2af",
  func_call = "#f9e2af",
  func_decl = "#fab387",
  type = "#89b4fa",
  property = "#b4befe",
  variable = "#89dceb",
  self_param = "#eba0ac",
  decorator = "#a6e3a1",
  macro = "#a6e3a1",
  red = "#f38ba8",
  yellow = "#f9e2af",
  green_bright = "#a6e3a1",
  cyan = "#89dceb",
  blue = "#89b4fa",
  magenta = "#cba6f7",
})
require("cursor-dark.theme").apply()
local bg = palette.base.bg
palette.base = original -- para que cursor-dark siga igual si volvés a él

-- Diagnósticos como Tokyo Night: subrayado ondulado y fondo teñido
for name, color in pairs({ Error = "#db4b4b", Warn = "#e0af68", Info = "#0db9d7", Hint = "#1abc9c" }) do
  vim.api.nvim_set_hl(0, "Diagnostic" .. name, { fg = color })
  vim.api.nvim_set_hl(0, "DiagnosticSign" .. name, { fg = color })
  vim.api.nvim_set_hl(0, "DiagnosticUnderline" .. name, { undercurl = true, sp = color })
  vim.api.nvim_set_hl(0, "DiagnosticVirtualText" .. name, { fg = color, bg = palette.util.blend(color .. "1A", bg) })
end

vim.g.colors_name = "milo"
