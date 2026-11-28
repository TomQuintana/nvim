return {
  "stevearc/conform.nvim",
  lazy = true,
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local conform = require("conform")
    local util = require("conform.util")

    --- Verifica si existe un archivo de configuración en el proyecto
    local function has_config(files)
      if type(files) == "string" then
        files = { files }
      end
      return util.root_file(files) ~= nil
    end

    conform.setup({
      formatters = {
        ruff_format = { -- Define ruff_format manualmente
          command = "ruff",
          args = { "format", "--stdin-filename", "$FILENAME" },
        },
      },
      formatters_by_ft = {
        javascript = { "prettier" },
        typescript = { "prettier" },
        -- ... otros lenguajes ...
        python = function(bufnr)
          local formatters = {}
          if has_config({ "ruff.toml", "pyproject.toml" }) then
            table.insert(formatters, "ruff_format")
          end
          if has_config({ ".isort.cfg", "pyproject.toml" }) then
            table.insert(formatters, "isort")
          end
          if has_config({ "pyproject.toml" }) then
            table.insert(formatters, "black")
          end
          return formatters
        end,
      },
    })

    -- Autoformat on save SOLO en proyectos de esta allowlist.
    -- El repo de trabajo (~/workspace/work/taligent) se excluye a propósito:
    -- su CLAUDE.md prohíbe formatear (alineación de columnas manual).
    -- ponytail: allowlist por prefijo de path; agregar dirs acá si hace falta.
    local autoformat_dirs = {
      vim.fn.expand("~/tom-workspace"),
    }

    local function in_autoformat_dir(path)
      for _, dir in ipairs(autoformat_dirs) do
        if path:sub(1, #dir) == dir then
          return true
        end
      end
      return false
    end

    vim.api.nvim_create_autocmd("BufWritePre", {
      callback = function(args)
        if not in_autoformat_dir(vim.api.nvim_buf_get_name(args.buf)) then
          return
        end
        -- conform.format es no-op si no hay formatter para el ft
        conform.format({
          lsp_fallback = true,
          async = false,
          timeout_ms = 1000,
        })
      end,
      desc = "Autoformat on save (allowlist de proyectos)",
    })

    -- Tecla para formatear manualmente (sin cambios)
    vim.keymap.set({ "n", "v" }, "<leader>fa", function()
      conform.format({
        lsp_fallback = true,
        async = false,
        timeout_ms = 1000,
      })
    end, { desc = "Format file or range (in visual mode)" })
  end,
}
