-- Set Python 3 host program to the dedicated neovim venv
vim.g.python3_host_prog = vim.fn.expand("~/.virtualenvs/neovim/bin/python")

-- Options
local opt = vim.opt

opt.number = true             -- Print line number
opt.relativenumber = true     -- Relative line numbers
opt.tabstop = 4               -- Number of spaces that a <Tab> in the file counts for
opt.shiftwidth = 4            -- Size of an indent
opt.expandtab = true          -- Use spaces instead of tabs
opt.smartindent = true        -- Insert indents automatically
opt.wrap = false              -- Disable line wrap
opt.cursorline = true         -- Highlight the current line
opt.termguicolors = true      -- True color support
opt.scrolloff = 8             -- Lines of context
opt.sidescrolloff = 8
opt.signcolumn = "yes"        -- Always show the signcolumn
opt.ignorecase = true         -- Ignore case
opt.smartcase = true          -- Don't ignore case with capitals
opt.splitbelow = true         -- Put new windows below current
opt.splitright = true         -- Put new windows right of current
opt.clipboard:append("unnamedplus") -- Use system clipboardvim.opt.background = "light"

-- Fix for Telescope ft_to_lang nil error in Neovim nightly/0.11+
if not vim.treesitter.language.ft_to_lang then
  vim.treesitter.language.ft_to_lang = function(ft)
    return vim.treesitter.language.get_lang(ft) or ft
  end
end
