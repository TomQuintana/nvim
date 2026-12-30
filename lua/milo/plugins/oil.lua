return {
  "stevearc/oil.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  lazy = false, -- para que `nvim .` abra oil
  keys = {
    { "<leader>fe", function() require("oil").open_float(nil, { preview = {} }) end, desc = "Oil (carpeta del archivo)" },
    -- panorama general del árbol en un buffer scratch (3 niveles)
    { "<leader>fT", function()
      local out = vim.fn.systemlist("tree -a -L 3 --dirsfirst -I '.git|node_modules|.venv|__pycache__|.DS_Store'")
      vim.cmd("botright vnew")
      vim.api.nvim_buf_set_lines(0, 0, -1, false, out)
      vim.bo.buftype, vim.bo.bufhidden, vim.bo.modifiable = "nofile", "wipe", false
      vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = true })
    end, desc = "Tree overview (3 levels)" },
  },
  opts = {
    delete_to_trash = true,
    watch_for_changes = true,
    view_options = {
      show_hidden = true,
      is_always_hidden = function(name)
        return name == ".DS_Store" or name == "__pycache__" or name == ".ruff_cache"
      end,
    },
    float = { max_width = 0.9, max_height = 0.8 },
    keymaps = {
      ["q"] = "actions.close",
      -- dejar <C-h>/<C-l> para moverse entre splits
      ["<C-h>"] = false,
      ["<C-l>"] = false,
      ["<C-v>"] = { "actions.select", opts = { vertical = true } },
      ["R"] = "actions.refresh",
    },
  },
}
