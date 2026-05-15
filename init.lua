require("config.lazy")
require("mini.files").setup({})
require("mini.pairs").setup({})

vim.opt.shiftwidth = 2
vim.opt.clipboard = "unnamedplus"
vim.opt.tabstop = 2
vim.opt.expandtab = true

vim.keymap.set("n", "<space><space>x", "<cmd>source %<CR>")
vim.keymap.set("n", "<space>x", ":.lua<CR>")
vim.keymap.set("v", "<space>x", ":lua<CR>")

vim.keymap.set("n", "<space>e", ":lua MiniFiles.open()<CR>")

vim.keymap.set("n", "<CS-K>", ":lua vim.diagnostic.open_float()<CR>")

vim.keymap.set("n", "<space>ng", ":Neogit<CR>")

vim.keymap.set("i", "<C-u>", "<C-g>u<C-o>u", { noremap = true })
vim.keymap.set("i", "<C-r>", "<C-g>u<C-o><C-r>", { noremap = true })
vim.keymap.set("i", "<C-BS>", "<C-w>", { noremap = true })
-- vim.api.nvim_create_autocmd('TextYankPost', {
--   desc = 'Highlight when yanking (copying) text',
--   group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
--   callback = function()
--     vim.hightlihgt.on_yank()
--   end,
-- })

vim.diagnostic.config({
  virtual_text = true,
  update_in_insert = false,
  signs = true,
  underline = true,
})


vim.api.nvim_create_autocmd('TermOpen', {
  group = vim.api.nvim_create_augroup('custom-term-open', { clear = true }),
  callback = function()
    vim.opt.number = false
    vim.opt.relativenumber = false
  end,
})

vim.keymap.set("n", "<space>st", function()
  vim.cmd.vnew()
  vim.cmd.term()
  vim.cmd.wincmd("J")
  vim.api.nvim_win_set_height(0, 15)
end)
