-- Keymaps
local map = vim.keymap.set

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

-- Clear search with <esc>
map({ "i", "n" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and clear hlsearch" })

-- Save file
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save file" })

-- Compile and run C/C++ code
map("n", "<F5>", function()
    local filetype = vim.bo.filetype
    local filename = vim.fn.expand("%")
    local basename = vim.fn.expand("%:r")

    if filetype == "cpp" or filetype == "c" then
        vim.cmd("w") -- Save file before compiling
        local compiler = filetype == "cpp" and "g++" or "gcc"

        -- Command to compile and then run if compilation succeeds.
        -- The `read` command waits for user to press Enter before closing the terminal.
        local cmd = string.format(
            "%s -Wall -Wextra -O2 -std=c++26 -o '%s' '%s' && '%s'; echo; echo 'Press Enter to close...'; read",
            compiler,
            basename, filename, basename)

        -- Open a small terminal split at the bottom
        vim.cmd("15split | terminal " .. cmd)
        vim.cmd("startinsert")
    else
        vim.notify("Not a C or C++ file!", vim.log.levels.WARN)
    end
end, { desc = "Compile and Run C/C++" })
