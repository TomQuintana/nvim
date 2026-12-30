return {
  "nvim-tree/nvim-web-devicons",
  config = function()
    -- ponytail: Snacks le pasa a devicons el path completo y devicons solo matchea el nombre exacto;
    -- usamos el basename para que funcionen los overrides por nombre (.gitignore, makefile, etc.)
    local devicons = require("nvim-web-devicons")
    local get_icon = devicons.get_icon
    devicons.get_icon = function(name, ext, opts)
      return get_icon(name and vim.fs.basename(name), ext, opts)
    end

    require("nvim-web-devicons").set_icon({
      [".gitignore"] = {
        icon = "\u{e702}",
        color = "#F54D27",
        cterm_color = "65",
        name = "Git",
      },
      ["package.json"] = {
        icon = " ",
        color = "#98B45D",
        cterm_color = "65",
        name = "Package",
      },
      ["test.js"] = {
        icon = "",
        color = "#F1E723",
        cterm_color = "65",
        name = "TestJS",
      },
      -- ["js"] = {
      --   icon = "",
      --   color = "#E8D51E",
      --   cterm_color = "65",
      --   name = "JS",
      -- },
      [".eslintrc.json"] = {
        icon = "",
        color = "#5988CF",
        cterm_color = "65",
        name = "Eslint",
      },
      [".eslintignore"] = {
        icon = " ",
        color = "#F9F2F2",
        cterm_color = "65",
        name = "Eslintignore",
      },
      ["package-lock.json"] = {
        icon = "",
        color = "#7a0d21",
        name = "Package",
      },
      [".eslintrc.cjs"] = {
        icon = "",
        color = "#5988CF",
        cterm_color = "65",
        name = "Eslint",
      },
      [".lintstagedrc"] = {
        icon = "",
        color = "#6d8086",
        cterm_color = "65",
        name = "lin",
      },
      ["makefile"] = { icon = "", color = "#E56D15", cterm_color = "166", name = "Makefile" }, -- pegá el icono entre las comillas
      [".env.example"] = { icon = "\u{f462}", color = "#FAF743", cterm_color = "227", name = "EnvExample" },
      [".python-version"] = { icon = "\u{e606}", color = "#FFBC03", cterm_color = "214", name = "PythonVersion" },
      [".pre-commit-config.yaml"] = { icon = "\u{f02a2}", color = "#F8B424", cterm_color = "214", name = "PreCommit" },
      ["docker-compose.yml"] = { icon = "\u{f0868}", color = "#458EE6", cterm_color = "68", name = "DockerCompose" },
      ["docker-compose.yaml"] = { icon = "\u{f0868}", color = "#458EE6", cterm_color = "68", name = "DockerCompose" },
      ["compose.yml"] = { icon = "\u{f0868}", color = "#458EE6", cterm_color = "68", name = "DockerCompose" },
      ["yaml"] = {
        icon = "\u{e6a8}",
        color = "#CB171E",
        cterm_color = "160",
        name = "Yaml",
      },
      ["yml"] = {
        icon = "\u{e6a8}",
        color = "#CB171E",
        cterm_color = "160",
        name = "Yml",
      },
      -- ["ts"] = {
      --   icon = "",
      --   color = "#519aba",
      --   cterm_color = "65",
      --   name = "TS",
      -- },
      ["sol"] = {
        icon = "",
        color = "#515D70",
        cterm_color = "74",
        name = "Solidity",
      },
      ["readme.md"] = {
        icon = "",
        cterm_color = "74",
        name = "README",
      },
      ["ruff.toml"] = {
        icon = "󰰤",
        cterm_color = "65",
        name = "README",
      },
      -- ["py"] = {
      --   icon = "",
      --   color = "#4faef7",
      --   cterm_color = "65",
      --   name = "python",
      -- },
    })

    require("nvim-web-devicons").set_default_icon("󰞻", "#519aba")
  end,
}
