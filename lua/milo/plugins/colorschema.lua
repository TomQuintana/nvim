-- Paleta markdown Tokyo Night (night), compartida por todos los temas
local md = {
  ["@markup.heading.1.markdown"]  = { fg = "#7aa2f7", bold = true },
  ["@markup.heading.2.markdown"]  = { fg = "#bb9af7", bold = true },
  ["@markup.heading.3.markdown"]  = { fg = "#e0af68", bold = true },
  ["@markup.heading.4.markdown"]  = { fg = "#2ac3de", bold = true },
  ["@markup.heading.5.markdown"]  = { fg = "#9ece6a", bold = true },
  ["@markup.heading.6.markdown"]  = { fg = "#73daca", bold = true },
  markdownH1                      = { fg = "#7aa2f7", bold = true },
  markdownH2                      = { fg = "#bb9af7", bold = true },
  markdownH3                      = { fg = "#e0af68", bold = true },
  markdownH4                      = { fg = "#2ac3de", bold = true },
  markdownH5                      = { fg = "#9ece6a", bold = true },
  markdownH6                      = { fg = "#73daca", bold = true },
  ["@markup.raw.markdown_inline"] = { fg = "#9ece6a", bg = "#1e2030" },
  ["@markup.raw.block"]           = { fg = "#9ece6a" },
  markdownCode                    = { fg = "#9ece6a", bg = "#1e2030" },
  markdownCodeBlock               = { fg = "#9ece6a" },
  ["@markup.link"]                = { fg = "#7aa2f7", underline = true },
  ["@markup.link.url"]            = { fg = "#73daca", underline = true },
  ["@markup.link.label"]          = { fg = "#7dcfff" },
  markdownLinkText                = { fg = "#7aa2f7", underline = true },
  markdownUrl                     = { fg = "#73daca", underline = true },
  ["@markup.strong"]              = { fg = "#e0af68", bold = true },
  ["@markup.italic"]              = { fg = "#bb9af7", italic = true },
  markdownBold                    = { fg = "#e0af68", bold = true },
  markdownItalic                  = { fg = "#bb9af7", italic = true },
  ["@markup.list"]                = { fg = "#7aa2f7" },
  ["@markup.list.checked"]        = { fg = "#9ece6a" },
  ["@markup.list.unchecked"]      = { fg = "#565f89" },
  ["@markup.quote"]               = { fg = "#7dcfff", italic = true },
  markdownBlockquote              = { fg = "#7dcfff", italic = true },
}

-- Colores por etiqueta HTML estilo VSCode Dark+
local html = {
  ["@tag.html"]           = { fg = "#569cd6" }, -- nombre de etiqueta (azul)
  ["@tag.builtin.html"]   = { fg = "#569cd6" },
  ["@tag.delimiter.html"] = { fg = "#808080" }, -- < > / (gris)
  ["@tag.attribute.html"] = { fg = "#9cdcfe" }, -- atributos (celeste)
  ["@string.html"]        = { fg = "#ce9178" }, -- valores "..." (naranja)
  -- fallbacks sin sufijo .html por si el parser no los emite calificados
  ["@tag"]                = { fg = "#569cd6" },
  ["@tag.delimiter"]      = { fg = "#808080" },
  ["@tag.attribute"]      = { fg = "#9cdcfe" },
}

-- Python: ruta del módulo en imports (src.multiagent.luffy.state)
local python = {
  ["@module.python"]             = { fg = "#bb9af7" },
  -- nombre de variable en "category: str" (parámetro o campo de clase)
  -- ["@variable.parameter.python"] = { fg = "#F7EBD3" },
  -- ["@variable.member.python"]    = { fg = "#F7EBD3" },
  -- ["@variable.parameter.python"] = { fg = "#E6d6Ef" },
  -- ["@variable.member.python"]    = { fg = "#E6d6Ef" },
  -- ["@variable.parameter.python"] = { fg = "#C4CFC0" },  -- crema
  -- ["@variable.member.python"]    = { fg = "#C4CFC0" },  -- lavanda
  -- ["@variable.parameter.python"] = { fg = "#EFEBE4" }, -- Tumbleweed
  -- ["@variable.member.python"]    = { fg = "#EFEBE4" },
}

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    for _, tbl in ipairs({ md, html, python }) do
      for group, opts in pairs(tbl) do
        vim.api.nvim_set_hl(0, group, opts)
      end
    end
  end,
})

return {
  {
    "bergholmm/cursor-dark.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("milo") -- colors/milo.lua
    end,
  },
  -- lazy = false para que aparezcan en el selector de colorschemes
  { "folke/tokyonight.nvim", lazy = false },
  { "Mofiqul/vscode.nvim", lazy = false },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha",
      color_overrides = {
        mocha = { base = "#0a0a0a", mantle = "#050505", crust = "#000000" },
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
    end,
  },
}
