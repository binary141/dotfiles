require "nvchad.options"

-- add yours here!

local plug = vim.fn['plug#']

vim.call('plug#begin')
plug 'f-person/git-blame.nvim'
plug 'preservim/nerdtree'
plug 'fatih/vim-go'
plug 'jwalton512/vim-blade'
plug 'stephpy/vim-php-cs-fixer'
vim.call('plug#end')

require('gitblame').setup {
     --Note how the `gitblame_` prefix is omitted in `setup`
    enabled = true,
}

-- number
vim.opt.number = true
vim.opt.relativenumber = false

vim.opt.guicursor = ""

vim.opt.nu = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = false

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "no"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

vim.cmd("set mouse=v")

require("nvim-tree").setup({
  sort = {
    sorter = "case_sensitive",
  },
  view = {
    width = 30,
  },
  renderer = {
    group_empty = true,
  },
  filters = {
    dotfiles = false,
  },
})

require('lspconfig').golangci_lint_ls.setup({})
require('lspconfig').clangd.setup({})
-- require'lspconfig'.golangci_lint_ls.setup{}
require('lspconfig').gopls.setup({})

require'lspconfig'.intelephense.setup{}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('trim_whitespaces', { clear = true }),
  desc = 'Trim trailing white spaces',
  pattern = 'bash,c,cpp,lua,java,go,php,javascript,make,python,rust,perl,sql,markdown',
  callback = function()
    vim.api.nvim_create_autocmd('BufWritePre', {
      pattern = '<buffer>',
      -- Trim trailing whitespaces
      callback = function()
        -- Save cursor position to restore later
        local curpos = vim.api.nvim_win_get_cursor(0)
        -- Search and replace trailing whitespaces
        vim.cmd([[keeppatterns %s/\s\+$//e]])
        vim.api.nvim_win_set_cursor(0, curpos)
      end,
    })
  end,
})


--
--     " Trailing whitespace
--     function! <SID>StripTrailingWhitespaces()
--         " Preparation: save last search, and cursor position.
--         let _s=@/
--         let l = line(".")
--         let c = col(".")
--         " Do the business
--         %s/\s\+$//e
--         " Clean up: restore previous search history, and cursor position
--         let @/=_s
--         call cursor(l,c)
--     endfunction
--     autocmd BufWritePre * :call <SID>StripTrailingWhitespaces()

-- require('lspconfig').php_cs_fixer.setup({})
-- vim.g.php_cs_fixer_path = "~/.vim/php-cs-fixer.phar"
-- vim.g.php_cs_fixer_rules = "@PSR2"
-- vim.g.php_cs_fixer_php_path = "/usr/bin/php"

-- require("phpfmt").setup({
--   -- Default configs
--   cmd = "phpcbf",
--   standard = "PSR12",
--   auto_format = true,
-- })

-- vim.cmd(autocmd BufWritePost *.php silent! call PhpCsFixerFixFile())
-- nnoremap <silent><leader>pcf :call PhpCsFixerFixFile()<CR>

-- vim.g.php_cs_fixer_rules = "@PSR2"
-- vim.g.php_cs_fixer_allow_risky = "yes"
-- vim.g.php_cs_fixer_php_path = "/home/root/.config/composer/vendor/friendsofphp/php-cs-fixej/"
--
-- vim.g.php_cs_fixer_enable_default_mapping = 1
-- vim.g.php_cs_fixer_dry_run = 0
-- vim.g.php_cs_fixer_verbose = 0
