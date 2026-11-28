# Evaluación config nvim (`~/.config/nvim`)

> Evaluada a la luz del flujo de trabajo visto en los commits: backend Python
> (FastAPI/LangGraph) + BFF/front TypeScript, trabajo **dirigido por tickets**
> (`AGENT-02/feat/...`), **conventional commits** (`feat:`/`fix:`), ciclo de PR pesado
> (lazygit + octo + neo-reviewer + diffview ya configurados).

La config está madura y bien organizada: snacks como picker único, LSP moderno con
`vim.lsp.config`, treesitter `main`, conform condicional por proyecto. Lo de abajo son
**bugs reales** y **automatizaciones que faltan** alineadas a ese flujo.

---

## Bugs / gaps reales

### B1 — mason no instala los linters/formatters que la config usa ⬅ alto impacto, bajo riesgo
`lua/milo/plugins/lsp/mason.lua` → `mason-tool-installer.ensure_installed = { prettier, stylua }`.
Pero la config invoca herramientas que **no** instala:

- `nvim-lint` corre `eslint_d` (`linters.lua:29`)
- `conform` Python corre `black` e `isort` (`formatting.lua:37-49`)

→ Si no están en el PATH global, fallan en silencio.

**Fix:** sumar `eslint_d`, `black`, `isort` (y `debugpy` si se hace DAP) a `ensure_installed`.

### B2 — autoformat-on-save nunca dispara en código de trabajo
`formatting.lua:55` usa `pattern = "tom-workspace/*"`. El repo de trabajo vive en
`~/workspace/work/taligent/...` → **no matchea**, nunca formatea al guardar.

**Contradicción deliberada:** el `CLAUDE.md` de ese repo prohíbe `ruff format`
(alineación de columnas manual). O sea para *ese* repo el gap es deseable, pero por
accidente, no por diseño.

**Fix recomendado:** decidirlo explícito —
- (a) acotar autoformat por `filetype` + allowlist de proyectos y **excluir** ese repo
  a propósito, o
- (b) eliminar el autoformat-on-save y quedarse solo con `<leader>fa` manual.

De paso, el helper `get_active_formatters` es redundante: `conform.format()` ya es
no-op si no hay formatter para el ft → se puede borrar el chequeo.

### B3 — `<Tab>` con triple binding en conflicto
- normal: `tabnext` (`keymaps.lua:113`)
- insert: cmp `select_next_item` (`nvim-cmp.lua:38`)
- copilot.vim acepta sugerencia con `<Tab>` por default (insert)

→ cmp y copilot pelean el `<Tab>` de insert; el accept de copilot queda tapado en el
loop de código principal.

**Fix:** migrar `github/copilot.vim` (vimscript) → `zbirenbaum/copilot.lua` con accept
explícito (`<C-l>`/`<M-l>`), o desactivar el Tab de copilot. Habilita además
`copilot-cmp` para que las sugerencias entren al menú de cmp.

---

## Automatizaciones que faltan (alineadas al flujo)

### A1 — sin integración de pytest / ruff ⬅ alto valor (loop diario)
El `CLAUDE.md` define el loop: `pytest`, `ruff check .`. Hoy hay que bajar a terminal.

- **Liviano:** keymaps que corran `pytest` / `ruff check .` en un split terminal de
  Snacks (`Snacks.terminal`). ~10 líneas.
- **Completo:** `nvim-neotest/neotest` + `neotest-python` → correr test bajo cursor,
  pass/fail inline, re-run del último. Más peso, mejor feedback.

### A2 — which-key elimina la duplicación manual de keymaps ⬅ automatización pura
Hoy cada keymap se escribe **dos veces**: la definición real + una entrada hand-synced
en `keymaps_map.lua` que parsea el helper custom `keymaps_window.lua`.
`folke/which-key.nvim` autodescubre desde `desc=`.

**Fix:** instalar which-key, borrar `keymaps_map.lua` (~170 líneas) y simplificar
`keymaps_window.lua` (o quedarse solo con la parte de kitty). Asegurar que todos los
keymaps tengan `desc` (varios en `keymaps.lua` no lo tienen).

### A3 — helper de branch-from-ticket / permalink (opcional, bajo)
Flujo ticket-driven + PRs. lazygit/octo/neo-reviewer ya cubren casi todo. Extra chico:
comando para crear branch `<TICKET>/<type>/<slug>`, o `<leader>gy` para copiar el
permalink de GitHub de la línea actual (compartir en PRs).

---

## Polish menor (bajo)
- `<leader>q` cierra sin confirmar; con `hidden=true` es fácil perder un buffer no
  guardado. Considerar confirm o quitarlo.
- `<leader>l` (lint) colisiona-prefijo con `<leader>lb/le/lo/lz/lg` → delay de 300ms
  (`timeoutlen`) en esos. Remapear lint a `<leader>ll`.
- Falta DAP (debugging LangGraph): `nvim-dap` + `nvim-dap-python` + `debugpy`. Solo si
  se debuggea agentes a mano; hoy está comentado.

---

## Archivos a tocar (según lo que se elija)

| Item | Archivo(s) |
|------|-----------|
| B1   | `lua/milo/plugins/lsp/mason.lua` |
| B2   | `lua/milo/plugins/formatting.lua` |
| B3   | `lua/milo/plugins/ia/copilot.lua` + `lua/milo/plugins/nvim-cmp.lua` |
| A1   | nuevo `lua/milo/plugins/testing.lua` (o keymaps en core) |
| A2   | nuevo `lua/milo/plugins/which-key.lua`, borrar `keymaps_map.lua`, ajustar `keymaps_window.lua` |
| polish | `lua/milo/core/keymaps.lua` (descs, `<leader>l`, `<leader>q`) |

## Verificación
- `:Lazy sync` y `:Mason` → confirmar que eslint_d/black/isort/debugpy aparecen `✓`.
- Abrir un `.py` del repo de trabajo, `:w` → confirmar comportamiento esperado de
  autoformat (no debe formatear ese repo).
- En insert, tipear y verificar que cmp y copilot ya no pelean el `<Tab>`.
- `<leader>` y esperar → which-key muestra el menú con descs.
- Keymap de pytest → corre y muestra salida en el split.
