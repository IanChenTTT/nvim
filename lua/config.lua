-- ~/.config/nvim-new/lua/configs.lua
require('vim._core.ui2').enable({ enable = true })
local opt = vim.opt
opt.guicursor = "n-v-c:ver25,i-ci:hor10,r-cr:hor20,o:hor50"
opt.termguicolors = true -- Enable true colors
opt.smartcase = true
opt.swapfile = false -- Disable swap files
opt.autoindent = true -- Enable auto indentation
opt.autochdir = true
opt.grepprg = "grep -rHIn $* /dev/null"
opt.expandtab = true -- Use spaces instead of tabs
opt.tabstop = 4 -- Number of spaces for a tab
opt.softtabstop = 4 -- Number of spaces for a tab when editing
opt.shiftwidth = 4 -- Number of spaces for autoindent
opt.shiftround = true -- Round indent to multiple of shiftwidth
opt.listchars = "tab: ,eol:󰌑" -- Characters to show for tabs, spaces, and end of line
opt.list = true -- Show whitespace characters
opt.number = true -- Show line numbers
opt.relativenumber = true -- Show relative line numbers
opt.numberwidth = 3 -- Width of the line number column
opt.wrap = false -- Disable line wrapping
opt.cursorline = true -- Highlight the current line
opt.scrolloff = 8 -- Keep 8 lines above and below the cursor
opt.inccommand = "nosplit" -- Shows the effects of a command incrementally in the buffer
opt.undodir = os.getenv('HOME') .. '/.vim/undodir' -- Directory for undo files
opt.undofile = true -- Enable persistent undo
opt.completeopt = { "menuone", "popup", "noinsert" } -- Options for completion menu
opt.winborder = "rounded" -- Use rounded borders for windows
opt.hlsearch = true -- Disable highlighting of search results
opt.incsearch = true -- incremental search

opt.wildmenu = true -- some usefull stuff
opt.wildmode = { "list", "longest", "full" }
opt.wildoptions = "pum"
opt.wildignore = {
  "*.o", "*~", "*.pyc", "*/.git/*", "*/.hg/*", "*/.svn/*", "*/.DS_Store"
}
-- split view
opt.splitright = true
vim.cmd.filetype("plugin indent on") -- Enable filetype detection, plugins, and indentation
