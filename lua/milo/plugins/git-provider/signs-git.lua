return {
  "lewis6991/gitsigns.nvim",

  event = { "BufReadPre", "BufNewFile" },
  config = function()
    require('gitsigns').setup()

    local gs = require("gitsigns")
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { desc = desc })
    end

    map("<leader>gn", function() gs.nav_hunk("next") end, "Git: siguiente hunk")
    map("<leader>gp", function() gs.nav_hunk("prev") end, "Git: hunk anterior")
    map("<leader>gv", gs.preview_hunk, "Git: ver hunk")
    map("<leader>ga", gs.stage_hunk, "Git: stage/unstage hunk")
    map("<leader>gr", gs.reset_hunk, "Git: descartar hunk")
    map("<leader>gl", function() gs.blame_line({ full = true }) end, "Git: blame de la línea")
  end

}
