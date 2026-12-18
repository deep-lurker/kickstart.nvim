vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.o.number = true
vim.o.mouse = 'a'
vim.o.breakindent = true
vim.o.undofile = true
vim.o.smartcase = true
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.cursorline = true
vim.o.scrolloff = 8
vim.o.confirm = true
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.softtabstop = 4
vim.o.shiftwidth = 4

vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

local map = vim.keymap.set
map('n', '<Esc>', '<cmd>nohlsearch<CR>')
map('n', '<leader>bd', '<cmd>bdelete<CR>', { desc = 'Close buffer' })
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
for _, direction in ipairs { 'h', 'j', 'k', 'l' } do
  map('n', '<C-' .. direction .. '>', '<C-w>' .. direction)
end

vim.filetype.add { extension = { inc = 'cpp', hip = 'cpp' } }
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.hl.on_yank()
  end,
})
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'markdown',
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local output = vim.fn.system {
    'git', 'clone', '--filter=blob:none', '--branch=stable',
    'https://github.com/folke/lazy.nvim.git', lazypath,
  }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. output)
  end
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup {
  spec = {
    {
      'folke/tokyonight.nvim',
      priority = 1000,
      opts = { styles = { comments = { italic = false } } },
      config = function(_, opts)
        require('tokyonight').setup(opts)
        vim.cmd.colorscheme 'tokyonight-night'
      end,
    },
    {
      'nvim-neo-tree/neo-tree.nvim',
      version = '*',
      cmd = 'Neotree',
      keys = {
        { '<F3>', '<cmd>Neotree toggle reveal<CR>', desc = 'Toggle file tree', silent = true },
      },
      dependencies = { 'nvim-lua/plenary.nvim', 'MunifTanjim/nui.nvim', 'nvim-tree/nvim-web-devicons' },
      opts = {
        filesystem = { window = { mappings = { ['<F3>'] = 'close_window' } } },
      },
    },
    {
      'nvim-telescope/telescope.nvim',
      cmd = 'Telescope',
      dependencies = { 'nvim-lua/plenary.nvim' },
      opts = {},
      keys = {
        { '<leader>sf', '<cmd>Telescope find_files<CR>', desc = 'Find files' },
        { '<leader>sg', '<cmd>Telescope live_grep<CR>', desc = 'Search file contents' },
        { '<leader>sw', '<cmd>Telescope grep_string<CR>', desc = 'Search word under cursor' },
        { '<leader>s.', '<cmd>Telescope oldfiles<CR>', desc = 'Recent files' },
        { '<leader><leader>', '<cmd>Telescope buffers<CR>', desc = 'Find open buffers' },
        { '<leader>/', '<cmd>Telescope current_buffer_fuzzy_find<CR>', desc = 'Search current buffer' },
        { '<leader>sh', '<cmd>Telescope help_tags<CR>', desc = 'Search help' },
        { '<leader>sk', '<cmd>Telescope keymaps<CR>', desc = 'Search keymaps' },
        { '<leader>sr', '<cmd>Telescope resume<CR>', desc = 'Resume search' },
      },
    },
    {
      'MeanderingProgrammer/render-markdown.nvim',
      ft = { 'markdown' },
      dependencies = { 'nvim-tree/nvim-web-devicons' },
      opts = {},
    },
  },
}
