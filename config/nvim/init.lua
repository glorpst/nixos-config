vim.g.mapleader = " "

vim.keymap.set({ "n" }, "<leader>w", "<Cmd>update<CR>")
vim.keymap.set({ "n" }, "<leader>q", "<Cmd>quit<CR>")
vim.keymap.set({ "n" }, "<leader>o", "<Cmd>source<CR>")

local npairs = require("nvim-autopairs")
local cond = require("nvim-autopairs.conds")

npairs.get_rules("'")[1].not_filetypes = { "scheme", "lisp", "sml", "ocaml" }

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "scheme", "lisp" },
  callback = function()
    vim.schedule(function()
      vim.bo.indentexpr = ""
      vim.bo.lisp = true
      vim.bo.autoindent = true
    end)
  end,
})
