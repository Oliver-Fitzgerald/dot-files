-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup(require("plugins"))

-- <leader>
vim.g.mapleader = "\\"

-- True color support (required for guifg/guibg hex colors to render,
-- including the BOM highlight and NvimTree colors below)
vim.opt.termguicolors = true

-- Plugins ---------------------------------------------------------------- {{{

-- Enable syntax highlighting for given file types with treesitter
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'cpp' },
  callback = function() 

      vim.treesitter.start() 
  end,
})

vim.cmd([[
    :hi      NvimTreeRootFolder         gui=bold guifg=#414833
    :hi      NvimTreeFolderName         guifg=#907753
    :hi      NvimTreeEmptyFolderName    ctermfg=14 guifg=#907753
    :hi      NvimTreeOpenedFolderName   ctermfg=14 guifg=#907753 gui=bold
    :hi link NvimTreeImageFile   Title
]])

-- Configure JDTLS
-- vim.lsp.config('jdtls', {
--   settings = {
--     java = {
--       configuration = {
--         runtimes = {
--           {
--             name = "JavaSE-1.8",
--             path = "/usr/lib/jvm/java-8-openjdk",
--             default = true,
--           }
--         }
--       }
--     }
--   }
-- })
-- vim.lsp.enable("jdtls")

-- General ----------------------------------------------------------------
require("general.keymaps")

-- System settings
vim.cmd('filetype on')
vim.cmd('filetype plugin on')
vim.cmd('filetype indent on')
vim.cmd('filetype plugin indent on')

-- swap files
vim.o.swapfile = false

-- Set colorscheme and syntax
-- vim.cmd('syntax on')

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Cursor line
vim.opt.cursorline = true
vim.cmd([[
    highlight CursorLine cterm=NONE ctermfg=NONE ctermbg=blue guifg=NONE guibg=NONE
  highlight CursorLineNR cterm=NONE ctermfg=yellow guifg=yellow
]])

-- Cursor
vim.opt.guicursor = "i:ver20"


-- Background Opacity
-- init.lua
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

-- Diff colors (used by `git difftool` via nvimdiff)
-- Whole changed/added lines keep a neutral background; the specific
-- characters that differ within a changed line (DiffText) are highlighted
-- green, same as added lines.
vim.api.nvim_set_hl(0, "DiffAdd", { bg = "#2d4a2d", fg = "NONE" })
vim.api.nvim_set_hl(0, "DiffChange", { bg = "#2d3a4a", fg = "NONE" })
vim.api.nvim_set_hl(0, "DiffText", { bg = "#3d6a3d", fg = "NONE", bold = true })
vim.api.nvim_set_hl(0, "DiffDelete", { bg = "#4a2d2d", fg = "#4a2d2d" })

-- Indentation
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.expandtab = true

-- No backup files
vim.opt.backup = false

-- Scrolling
vim.opt.scrolloff = 20
vim.opt.sidescrolloff = 75

-- Line wrapping
vim.opt.wrap = false

-- Search settings
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true

-- Command line
vim.opt.showcmd = true
vim.opt.showmode = true
vim.opt.showmatch = true

-- History
vim.opt.history = 1000

-- Wildmenu
vim.opt.wildmenu = true
vim.opt.wildmode = 'list:longest'
vim.opt.wildignore = '*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx'

-- Disable bell (Neovim doesn't use t_vb like Vim)
vim.opt.visualbell = true

-- Git difftool
vim.cmd([[
  if &diff
    highlight! link DiffText MatchParen
  endif
]])

-- netrw (File Explorer)
vim.g.loaded_netrw = 1 -- Disables netrw
vim.g.loaded_netrwPlugin = 1 -- Disables netrw
vim.g.netrw_liststyle = 3
vim.g.netrw_list_hide = '^\\..*$'
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 20
-- vim.keymap.set("n", "<A-e>", function()
  -- for _, win in ipairs(vim.api.nvim_list_wins()) do
    -- local buf = vim.api.nvim_win_get_buf(win)
    -- if vim.bo[buf].filetype == "netrw" then
      -- vim.api.nvim_win_close(win, true)
      -- return
    -- end
  -- end
  -- vim.cmd("Vexplore")
-- end, { desc = "Toggle Vexplore" })

-- Autocommands for filetypes
vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
  pattern = "*.cql",
  command = "set filetype=cql"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.ajs",
  command = "set filetype=javascript"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*Dockerfile*",
  command = "set filetype=dockerfile"
})



-- VIMSCRIPT --------------------------------------------------------------

-- Enable code folding for vim files
vim.api.nvim_create_augroup('filetype_vim', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
  group = 'filetype_vim',
  pattern = 'vim',
  command = 'setlocal foldmethod=marker'
})

-- JSON formatting
vim.api.nvim_create_augroup('json_formatting', { clear = true })
vim.api.nvim_create_autocmd({'BufRead', 'BufNewFile'}, {
    group = 'json_formatting',
    pattern = '*.json',
    callback = function(args)
        local bufnr = args.buf
        local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
        local content = table.concat(lines, '\n')
        local result = vim.fn.system('jq .', content)
        if vim.v.shell_error == 0 then
          vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, vim.split(result, '\n'))
        else
          vim.notify('jq: invalid JSON, left buffer unformatted\n' .. result, vim.log.levels.WARN)
        end
    end,
})

-- 2-space indentation for YAML and Python
vim.api.nvim_create_augroup('two_space_indent', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
  group = 'two_space_indent',
  pattern = { 'yaml', 'yaml.docker-compose', 'python' },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.expandtab = true
  end,
})

-- Highlight a leading BOM (U+FEFF) so it's visible instead of invisible
vim.api.nvim_create_augroup('show_bom', { clear = true })
vim.api.nvim_create_autocmd({ 'BufWinEnter', 'BufReadPost' }, {
  group = 'show_bom',
  callback = function()
    if vim.bo.bomb then
      vim.api.nvim_set_hl(0, 'BomMarker', { bg = 'red', fg = 'white', bold = true })
      -- \%^ anchors the match to the very start of the buffer
      vim.fn.matchadd('BomMarker', '\\%^\\%uFEFF')
      vim.notify('BOM detected in this file (:set bomb)', vim.log.levels.WARN)
    end
  end,
})

-- STATUS LINE ------------------------------------------------------------ 

vim.opt.statusline = ''
vim.opt.statusline:append(' %F %M %Y %R')
vim.opt.statusline:append('%=')
vim.opt.statusline:append(' ascii: %b hex: 0x%B row: %l col: %c percent: %p%%')
vim.opt.laststatus = 2
