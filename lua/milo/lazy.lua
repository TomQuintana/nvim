-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { import = "milo.plugins" },
  { import = "milo.plugins.git-provider" },
  { import = "milo.plugins.lsp" }
  -- { import = "milo.plugins.ide-options" },
  -- { import = "milo.plugins.ide-options.lsp" },
  -- { import = "milo.plugins.monorepo" },
  -- { import = "milo.plugins.ia" },
}, {
  -- auditar: :Lazy check → :Lazy log → `d` sobre un commit abre el diff en diffview
  diff = { cmd = "diffview.nvim" },
})

-- :PluginAudit → último commit, si corre build al instalar, y origen de cada plugin (los más viejos primero)
vim.api.nvim_create_user_command("PluginAudit", function()
  local rows = {}
  for _, p in ipairs(require("lazy").plugins()) do
    local date = vim.fn.system({ "git", "-C", p.dir, "log", "-1", "--format=%cs" }):gsub("\n", "")
    table.insert(rows, string.format("%s  %-30s %-6s %s", date, p.name, p.build and "BUILD" or "", p.url or "local"))
  end
  table.sort(rows)
  vim.cmd("new")
  vim.api.nvim_buf_set_lines(0, 0, -1, false, rows)
  vim.bo.buftype, vim.bo.bufhidden, vim.bo.modified = "nofile", "wipe", false
end, { desc = "Auditar plugins instalados" })
