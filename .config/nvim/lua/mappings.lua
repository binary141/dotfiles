require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })

map("n", "<leader>fm", function()
  require("conform").format()
end, { desc = "File Format with conform" })

map("i", "jk", "<ESC>", { desc = "Escape insert mode" })

map("n", "<leader>t", ":NvimTreeToggle<Enter>", { desc = "Toggle nvim tree" })

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})

vim.api.nvim_set_keymap("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("i", "<C-BS>", "<C-o>db", { noremap = true })
vim.api.nvim_set_keymap("i", "<C-Del>", "<C-o>dw", { noremap = true })

-- Open this config file
vim.api.nvim_create_user_command(
  'Config',
  "e ~/.config/nvim/init.lua",
  {bang = true, desc = "Open init.lua Neovim config"}
)

map("n", "<leader>think", "a🤔 ", { desc = "Insert a thinking emoji" })
