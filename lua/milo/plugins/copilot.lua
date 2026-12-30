return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "InsertEnter",
  config = function()
    -- ponytail: texto fantasma nativo; copilot-cmp está abandonado y usa una API que el server ya no responde
    require("copilot").setup({
      suggestion = {
        auto_trigger = true,
        keymap = { accept = "<C-l>" },
      },
      panel = { enabled = false },
    })
  end,
}
