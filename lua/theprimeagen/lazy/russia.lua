return {
  "nativerv/cyrillic.nvim",
  event = { "VeryLazy" },
  config = function()
    require("cyrillic").setup({
      no_cyrillic_abbrev = false,
    })

    -- твой soft-wrap
    vim.opt.wrap = true
    vim.opt.linebreak = true
    vim.opt.breakindent = true

    -- ходим по визуальным строкам
    vim.keymap.set("n", "j", "gj", { silent = true })
    vim.keymap.set("n", "k", "gk", { silent = true })

    -- ВАЖНО: кириллица -> латиница с remap=true,
    -- чтобы срабатывали твои j/k маппинги (gj/gk)
    vim.keymap.set("n", "о", "j", { remap = true, silent = true })
    vim.keymap.set("n", "л", "k", { remap = true, silent = true })
  end,
}
