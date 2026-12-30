-- Keymaps list
return {
  -- GENERAL FILE OPERATIONS
  { key = "<leader>w",   desc = "Save file" },
  { key = "<leader>q",   desc = "Quit" },
  { key = "<leader>wq",  desc = "Save and quit" },
  { key = "<leader>fw",  desc = "Force save" },

  -- INSERT MODE & NAVIGATION
  { key = "jk",          desc = "Exit insert mode" },
  { key = "<leader>jj",  desc = "Jump down 20 lines" },
  { key = "<leader>kk",  desc = "Jump up 20 lines" },

  -- BUFFER MANAGEMENT
  { key = "<leader>ba",  desc = "Close all buffers" },
  { key = "<leader>m",   desc = "Previous buffer" },
  { key = "<leader>s",   desc = "Next buffer" },
  { key = "<leader>bc",  desc = "Close all buffers except current" },
  { key = "<leader>lb",  desc = "Find buffers" },
  { key = "<leader>bf",  desc = "Pick buffer to close" },

  -- SEARCH & HIGHLIGHTS
  { key = "<leader>nh",  desc = "Clear search highlights" },

  -- WINDOW MANAGEMENT
  { key = "<leader>vs",  desc = "Split window vertically" },
  { key = "<leader>hs",  desc = "Split window horizontally" },
  { key = "<leader>es",  desc = "Make split windows equal" },
  { key = "<leader>xs",  desc = "Close current split window" },
  { key = "<C-Up>",      desc = "Increase window height" },
  { key = "<C-Down>",    desc = "Decrease window height" },
  { key = "<C-Left>",    desc = "Decrease window width" },
  { key = "<C-Right>",   desc = "Increase window width" },
  { key = "<leader>+",   desc = "Increase width by 5" },
  { key = "<leader>-",   desc = "Decrease width by 5" },

  -- SPLIT NAVIGATION (vim-tmux-navigator)
  { key = "<C-h>",       desc = "Move to left split" },
  { key = "<C-j>",       desc = "Move to bottom split" },
  { key = "<C-k>",       desc = "Move to top split" },
  { key = "<C-l>",       desc = "Move to right split" },

  -- PLUGIN MANAGEMENT
  { key = "<leader>lz",  desc = "Open Lazy" },
  { key = ":PluginAudit", desc = "Auditar plugins (último commit, BUILD, origen)" },
  { key = ":Lazy check", desc = "Ver updates; luego :Lazy log y d = diff en diffview" },
  { key = ":Lazy restore", desc = "Volver a las versiones de lazy-lock.json" },

  -- LSP - CODE NAVIGATION
  { key = "gf",          desc = "Find references" },
  { key = "gd",          desc = "Go to definition" },
  { key = "K",           desc = "Show documentation" },
  { key = "<leader>lo",  desc = "Outgoing calls" },
  { key = "<leader>;",   desc = "Dropbar - Pick symbols in winbar" },
  { key = "[;",          desc = "Dropbar - Start of current context" },
  { key = "];",          desc = "Dropbar - Next context" },

  -- LSP - CODE ACTIONS & REFACTORING
  { key = "<leader>ca",  desc = "Code actions" },
  { key = "<leader>rn",  desc = "Smart rename" },

  -- LSP - DIAGNOSTICS
  { key = "[d",          desc = "Previous diagnostic" },
  { key = "]d",          desc = "Next diagnostic" },
  { key = "<leader>be",  desc = "Show workspace diagnostics" },
  { key = "<leader>le",  desc = "Show buffer diagnostics" },
  { key = "<leader>d",   desc = "Show cursor diagnostics" },

  -- SNACKS - FILES & SEARCH
  { key = "<leader>ff",  desc = "Find files in cwd" },
  { key = "<leader>fr",  desc = "Recent files" },
  { key = "<leader>fb",  desc = "Open buffers" },
  { key = "<leader>fe",  desc = "Oil - Editar carpeta (g? ayuda, - subir, :w aplica)" },
  { key = "<leader>fT",  desc = "Árbol del proyecto (3 niveles)" },
  { key = "<leader>fp",  desc = "Explorer (cwd)" },
  { key = "<leader>ts",  desc = "Find string in cwd (live grep)" },
  { key = "<leader>fc",  desc = "Find string under cursor in cwd" },
  { key = "<leader>td",  desc = "Find all todos" },
  { key = "<leader>tt",  desc = "Find all treesitter symbols" },
  { key = "<leader>te",  desc = "Show errors in buffer" },
  { key = "<leader>tr",  desc = "Show errors in all project" },
  { key = "<leader>tf",  desc = "Search function or methods in file" },
  { key = "<leader>gb",  desc = "Git branches with actions" },
  { key = "<C-j>",       desc = "Picker - Next item" },
  { key = "<C-k>",       desc = "Picker - Previous item" },
  { key = "<C-d>",       desc = "Picker - Delete buffer" },

  -- GREP TIPS (escribir dentro de <leader>ts)
  { key = "texto",       desc = "Contiene el texto (minúsculas = ignora mayúsculas)" },
  { key = "texto -- -w", desc = "Solo palabra completa" },
  { key = "texto -- -w -s", desc = "Palabra completa y mayúsculas exactas" },
  { key = "\btexto\b", desc = "Palabra completa (regex)" },
  { key = "texto -- -g *.md", desc = "Solo en archivos que matcheen el glob" },

  -- SESSIONS (auto-session, se guardan solas por carpeta con tabs)
  { key = "<leader>as",  desc = "Guardar sesión con nombre" },
  { key = "<leader>af",  desc = "Buscar/restaurar sesión" },
  { key = "<leader>ad",  desc = "Borrar sesión" },

  -- GIT INTEGRATION
  { key = "<leader>lg",  desc = "LazyGit" },
  { key = "<leader>gn",  desc = "Git - Next hunk" },
  { key = "<leader>gp",  desc = "Git - Previous hunk" },
  { key = "<leader>gv",  desc = "Git - Ver hunk" },
  { key = "<leader>ga",  desc = "Git - Stage/unstage hunk" },
  { key = "<leader>gs",  desc = "Git - Status: archivos cambiados" },
  { key = "<leader>gh",  desc = "Git - Diff: todos los hunks" },
  { key = "<leader>gr",  desc = "Git - Descartar hunk" },
  { key = "<leader>gl",  desc = "Git - Blame de la línea" },

  -- OIL (dentro de <leader>fe)
  { key = "<CR>",  desc = "Oil - Entrar / abrir" },
  { key = "-",  desc = "Oil - Subir de carpeta" },
  { key = ":w",  desc = "Oil - Aplicar cambios (crear, renombrar, mover, borrar)" },
  { key = "<C-v>",  desc = "Oil - Abrir en split vertical" },
  { key = "<C-s>",  desc = "Oil - Abrir en split horizontal" },
  { key = "g.",  desc = "Oil - Mostrar/ocultar dotfiles" },
  { key = "R",  desc = "Oil - Refrescar" },
  { key = "g?",  desc = "Oil - Ayuda" },
  { key = "q",  desc = "Oil - Cerrar" },

  -- GIT STATUS / DIFF (dentro de <leader>gs y <leader>gh)
  { key = "<Tab>",  desc = "Stage/unstage" },
  { key = "<C-r>",  desc = "Descartar cambios (pide confirmación)" },

  -- GITHUB (octo.nvim)
  { key = "<leader>oi",  desc = "List GitHub Issues" },
  { key = "<leader>op",  desc = "List GitHub PullRequests" },
  { key = "<leader>od",  desc = "List GitHub Discussions" },
  { key = "<leader>on",  desc = "List GitHub Notifications" },
  { key = "<leader>os",  desc = "Search GitHub" },

  -- PR REVIEW (neo-reviewer)
  { key = "<leader>rr",  desc = "Review PR" },
  { key = "<leader>rd",  desc = "Review local diff" },
  { key = "<leader>rq",  desc = "Close review" },
  { key = "<leader>rs",  desc = "Sync review" },
  { key = "<leader>rc",  desc = "Add comment (n / v)" },
  { key = "<leader>rv",  desc = "View comment thread" },
  { key = "<leader>ro",  desc = "Toggle old code" },
  { key = "<leader>rf",  desc = "File picker" },
  { key = "<leader>ri",  desc = "Toggle AI summary" },
  { key = "<leader>rA",  desc = "Ask AI about code" },
  { key = "<leader>ra",  desc = "Approve PR" },
  { key = "<leader>rx",  desc = "Request changes" },

  -- FORMATTING & LINTING
  { key = "<leader>fa",  desc = "Format file or range" },
  { key = "<leader>ll",  desc = "Trigger linting" },

  -- COMPLETION (Insert mode)
  { key = "<C-k>",       desc = "Previous suggestion (insert mode)" },
  { key = "<Tab>",       desc = "Next suggestion (insert mode)" },
  { key = "<C-Space>",   desc = "Show completion suggestions (insert mode)" },
  { key = "<C-e>",       desc = "Close completion menu (insert mode)" },
  { key = "<C-b>",       desc = "Scroll docs up (insert mode)" },
  { key = "<C-f>",       desc = "Scroll docs down (insert mode)" },
  { key = "<CR>",        desc = "Confirm selection (insert mode)" },

  -- DIFFVIEW (Git diff viewer)
  { key = "<tab>",       desc = "Diffview - Next file" },
  { key = "<s-tab>",     desc = "Diffview - Previous file" },
  { key = "[x",          desc = "Diffview - Previous conflict" },
  { key = "]x",          desc = "Diffview - Next conflict" },
  { key = "<leader>co",  desc = "Diffview - Choose OURS" },
  { key = "<leader>ct",  desc = "Diffview - Choose THEIRS" },
  { key = "<leader>cb",  desc = "Diffview - Choose BASE" },
  { key = "dx",          desc = "Diffview - Delete conflict region" },
  { key = "<leader>e",   desc = "Diffview - Focus files panel" },
  { key = "<leader>b",   desc = "Diffview - Toggle files panel" },
  { key = "g<C-x>",      desc = "Diffview - Cycle layout" },

  -- KEYMAPS HELPER & NOTES
  { key = "<leader>hk",  desc = "Keymaps Helper" },
  { key = "<leader>nd",  desc = "Notas del día (Obsidian)" },

  -- NVIM TAB MANAGEMENT
  { key = "<leader>tn",  desc = "New tab" },
  { key = "<leader>tx",  desc = "Close tab" },
  { key = "]t",          desc = "Next tab" },
  { key = "[t",          desc = "Previous tab" },

  -- SHELL (zsh)
  { key = "vf [dir]",    desc = "Buscar archivo con fzf y abrir en nvim" },
  { key = "cdf [dir]",   desc = "Buscar carpeta con fzf y hacer cd" },
  { key = "<C-t>",       desc = "fzf - Pegar path de archivo" },
  { key = "<M-c>",       desc = "fzf - cd a carpeta" },
  { key = "nvim-backup", desc = "Backup de la config en ~/nvim-backups" },

  -- KITTY TERMINAL - TABS
  { key = "<cmd+t>",          desc = "Kitty - New tab (cwd)" },
  { key = "<cmd+w>",          desc = "Kitty - Close tab" },
  { key = "<cmd+1>",          desc = "Kitty - Go to tab 1" },
  { key = "<cmd+2>",          desc = "Kitty - Go to tab 2" },
  { key = "<cmd+3>",          desc = "Kitty - Go to tab 3" },
  { key = "<cmd+4>",          desc = "Kitty - Go to tab 4" },
  { key = "<cmd+5>",          desc = "Kitty - Go to tab 5" },
  { key = "<cmd+6>",          desc = "Kitty - Go to tab 6" },
  { key = "<cmd+7>",          desc = "Kitty - Go to tab 7" },
  { key = "<cmd+8>",          desc = "Kitty - Go to tab 8" },
  { key = "<cmd+9>",          desc = "Kitty - Go to tab 9" },

  -- KITTY TERMINAL - PANELS (SPLITS)
  { key = "<cmd+d>",          desc = "Kitty - New panel/split (cwd)" },
  { key = "<cmd+shift+h>",    desc = "Kitty - Navigate panel left" },
  { key = "<cmd+shift+l>",    desc = "Kitty - Navigate panel right" },
  { key = "<cmd+shift+k>",    desc = "Kitty - Navigate panel up" },
  { key = "<cmd+shift+j>",    desc = "Kitty - Navigate panel down" },
  { key = "<cmd+shift+w>",    desc = "Kitty - Close panel" },

  -- KITTY TERMINAL - LAYOUT & RESIZE
  { key = "<cmd+shift+enter>", desc = "Kitty - Toggle maximize panel" },
  { key = "<cmd+left>",       desc = "Kitty - Resize panel narrower" },
  { key = "<cmd+right>",      desc = "Kitty - Resize panel wider" },
  { key = "<cmd+up>",         desc = "Kitty - Resize panel taller" },
  { key = "<cmd+down>",       desc = "Kitty - Resize panel shorter" },

  -- KITTY TERMINAL - OS WINDOWS
  { key = "<cmd+n>",          desc = "Kitty - New OS window (cwd)" },

  -- DAP (DEBUG ADAPTER PROTOCOL) - Commented out
  -- { key = "<leader>db",  desc = "DAP - Toggle Breakpoint" },
  -- { key = "<leader>dc",  desc = "DAP - Continue" },
  -- { key = "<leader>do",  desc = "DAP - Step Over" },
  -- { key = "<leader>di",  desc = "DAP - Step Into" },
  -- { key = "<leader>dO",  desc = "DAP - Step Out" },
  -- { key = "<leader>dq",  desc = "DAP - Terminate" },
  -- { key = "<leader>du",  desc = "DAP - UI" },

}
