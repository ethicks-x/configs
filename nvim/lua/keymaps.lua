-- Keymaps.lua
local opts = {
    noremap = true,
    silent = true
}

-- shorten keyman function
local kmp = vim.keymap.set

-- LEADER Key 
vim.g.mapleader = ","                                       -- Set leader to comma

-------------------------
--  📘 NORMAL MODE (n) --
-------------------------

-- File Explorer (NERDTree)
kmp('n', '<leader>e', ':Neotree toggle<CR>', opts)          -- Open File Explorer
kmp('n', '<leader>fe', ':Neotree reveal<CR>', opts)         -- Find current file in explorer

-- Save, Quit Functionalities
kmp('n', '<leader>w', ':w<CR>', opts)                       -- Save File 
kmp('n', '<leader>q', ':q<CR>', opts)                       -- Quit Nvim
kmp('n', '<leader>x', ':wq<CR>', opts)                      -- Save and Quit Nvim
kmp('n', '<leader>r', ':source %<CR>', opts)                    -- Reload Configuration File

-- Buffer Navigation
kmp('n', '<leader><space>', ':bd<CR>', opts)                              -- Close buffer
kmp('n', '<S-l>', ':bnext<CR>', opts)                       -- Next buffer
kmp('n', '<S-h>', ':bprevious<CR>', opts)                   -- Previous buffer


-- Split Windows
kmp('n', '<leader>|', ':vsplit<CR>', opts)                 -- Split vertically
kmp('n', '<leader>\\', ':split<CR>', opts)                  -- Split horizontally

-- Resizing Windows
kmp('n', '<C-Up>', ':resize +2<CR>', opts) -- Increase height
kmp('n', '<C-Down>', ':resize -2<CR>', opts) -- Decrease height
kmp('n', '<C-Left>', ':vertical resize -2<CR>', opts) -- Shrink width
kmp('n', '<C-Right>', ':vertical resize +2<CR>', opts) -- Expand width

-- Move Between Windows 
kmp('n', '<C-h>', '<C-w>h', opts) -- Left
kmp('n', '<C-l>', '<C-w>l', opts) -- Right
kmp('n', '<C-j>', '<C-w>j', opts) -- Down
kmp('n', '<C-k>', '<C-w>k', opts) -- Up

-- Search 
kmp('n', '<leader>/', ':noh<CR>', opts) -- Clear search highlights

-- Telescope Plugin Keymaps
kmp('n', '<leader>f', ':Telescope find_files<CR>', opts)           -- Telescope Find Files 

-------------------------
-- 📘 INSERT MODE (i)  --
-------------------------

-- Quick Escape from Insert Mode
kmp('i', 'jk', '<ESC>', opts) -- Press 'jk' to exit insert mode
kmp('i', 'kj', '<ESC>', opts) -- Press 'kj' to exit insert mode

-------------------------
-- 📘 VISUAL MODE (v)  --
-------------------------

-- Indent the selected text
kmp('v', '<', '<gv', opts)
kmp('v', '>', '>gv', opts)

-- Move highlighted text up and down
kmp('v', '<M-Up>', ":m .-2<CR>==", opts) -- Move line up
kmp('v', '<M-Down>', ":m .+1<CR>==", opts) -- Move line down
