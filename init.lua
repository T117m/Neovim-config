vim.g.mapleader = " "
vim.opt.wrap = true
vim.opt.relativenumber = true
vim.opt.number = true
vim.g.netrw_keepdir = 0
vim.g.netrw_banner = true
vim.g.netrw_liststyle = 1
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "80"
vim.opt.autoread = true
vim.opt.updatetime = 500
vim.opt.undofile = true
vim.opt.undodir = vim.fn.expand("~/.vim/undodir")
vim.opt.backspace = "indent,eol,start"
vim.opt.autochdir = false
vim.opt.mouse = "a"
vim.opt.selection = "exclusive"
vim.opt.clipboard:append("unnamedplus")
vim.opt.modifiable = true
vim.opt.path:append("**")
vim.opt.swapfile = false
vim.opt.winborder = "double"
vim.cmd("set completeopt+=noselect")
vim.opt.langmap =
"ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz,ЖЭ;:\""

-- Keybinds --
vim.keymap.set("n", "\\", vim.cmd.Ex)
vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")
vim.keymap.set("n", "n", "nzz")
vim.keymap.set("n", "N", "Nzz")
vim.keymap.set("n", "{", "{zz")
vim.keymap.set("n", "}", "}zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<leader>h", "<C-w>h")
vim.keymap.set("n", "<leader>l", "<C-w>l")
vim.keymap.set("n", "<leader>e", ":e ")
vim.keymap.set("n", "<leader>s", ":vs ")
vim.keymap.set("n", "<leader>fr", ":%s/")
vim.keymap.set("n", "<leader>ff", ":find ")
vim.keymap.set("n", "<leader>dm", ":delmarks ")
vim.keymap.set("n", "<leader>fm", vim.lsp.buf.format)
vim.keymap.set({ "n", "v", "x" }, "<leader>y", '"+y<CR>')
vim.keymap.set({ "n", "v", "x" }, "<leader>d", '"+d<CR>')
vim.keymap.set("v", "<leader>fr", ":s/")
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Custom autocmds --
local augroup = vim.api.nvim_create_augroup("UserConfig", {})

vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup,
    callback = function()
        vim.highlight.on_yank()
    end,
})

-- i have no idea what this one does actually, i honestly can't remember
vim.api.nvim_create_autocmd("BufReadPost", {
    group = augroup,
    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local lcount = vim.api.nvim_buf_line_count(0)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- Performance improvements ig?? --
vim.opt.redrawtime = 10000
vim.opt.maxmempattern = 20000

-- Package Management --
vim.pack.add({
    { src = "https://github.com/vague2k/vague.nvim" },
    { src = "https://github.com/yonlu/omni.vim" },
    { src = "https://github.com/echasnovski/mini.pick" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/chomosuke/typst-preview.nvim" },
    { src = "https://github.com/Saghen/blink.cmp" },
    { src = "https://github.com/mason-org/mason.nvim" },
})

-- Mason --
require("mason").setup()

-- LSP --
vim.lsp.config("gopls", {
    settings = {
        completeUnimported = true,
    },
})

vim.lsp.config['tinymist'] = {
    filetypes = { "typst", "typ" },
    settings = {
        formatterMode = "typstyle"
    },
}

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
            }
        }
    }
})

-- vim.lsp.config("ols", {
-- filetypes = { "odin" },
-- settings = {
-- diagnostics = {
-- enable = true,
-- },
-- },
-- init_options = {
-- checker_args = "-vet -strict-style",
-- },
-- })

vim.lsp.enable({ "ols", "lua_ls", "gopls", "tinymist", "templ", "htmx-lsp" })

-- Autocompletion
require("blink.cmp").setup({
    signature = { enabled = true },
    completion = {
        list = { selection = { preselect = false, auto_insert = true }, },
        documentation = { auto_show = true, auto_show_delay_ms = 500 },
        -- menu = {
        -- auto_show = true,
        -- draw = {
        -- treesitter = { "lsp" },
        -- columns = { { "label", "label_description", gap = 1 }, { "kind_icon", "kind" } },
        -- },
        -- },
    },
    fuzzy = { implementation = "lua" },
})

-- TreeSitter --
require 'nvim-treesitter'.install {
    "zig", "cpp", "c", "css", "html", "javascript", "lua", "go", "odin", "bash", "typst", "nim", "asm",
}

vim.api.nvim_create_autocmd('FileType', {
    callback = function() pcall(vim.treesitter.start) end,
})
-- require 'nvim-treesitter.configs'.setup {
--     ensure_installed = {
--         "zig", "cpp", "c", "css", "html", "javascript", "lua", "go", "odin", "bash", "typst", "nim",
--     },
--     sync_install = false,
--     auto_install = true,
--     highlight = {
--         enable = true,
--         additional_vim_regex_highlighting = true,
--     },
-- }

-- mini.pick (not that i use it that much tbh) --
-- require "mini.pick".setup()
-- vim.keymap.set("n", "<leader>h", ":Pick help<CR>")

-- go imports
vim.api.nvim_create_autocmd('BufWritePre', {
    pattern = '*.go',
    callback = function()
        -- Triggers the gopls code action specifically for organizing imports
        vim.lsp.buf.code_action({
            context = {
                only = { 'source.organizeImports' }
            },
            apply = true
        })
    end
})

-- Colorscheme --
vim.cmd("colorscheme vague")
-- vim.cmd(":hi statusline guifg=#53ad71")
-- vim.cmd(":hi statusline guibg=black")
vim.api.nvim_set_hl(0, 'Normal', { bg = '#000000' })

-- Custom statusline --
vim.opt.showmode = false

-- LSP status
local function lsp_status()
    local clients = vim.lsp.get_clients({ bufnr = 0 })
    if #clients > 0 then
        return "  LSP  "
    end
    return ""
end

-- File size
local function file_size()
    local size = vim.fn.getfsize(vim.fn.expand('%'))
    if size < 0 then return "" end
    if size < 1024 then
        return size .. "B "
    elseif size < 1024 * 1024 then
        return string.format("%.1fK", size / 1024)
    else
        return string.format("%.1fM", size / 1024 / 1024)
    end
end

-- Mode indicators
local function mode_icon()
    local mode = vim.fn.mode()
    local modes = {
        n = "NORMAL  ",
        i = "INSERT  ",
        v = "VISUAL  ",
        V = "V-LINE  ",
        ["\22"] = "V-BLOCK ",
        c = "COMMAND ",
        s = "SELECT  ",
        S = "S-LINE  ",
        ["\19"] = "S-BLOCK ",
        R = "REPLACE ",
        r = "REPLACE ",
        ["!"] = "SHELL   ",
        t = "TERMINAL",
    }
    return modes[mode] or "  " .. mode:upper()
end

-- ???
_G.mode_icon = mode_icon
_G.file_size = file_size
_G.lsp_status = lsp_status

-- Making it bold for some reason ig
vim.cmd([[
    highlight StatusLineBold gui=bold cterm=bold
]])
-- honestly can't see any difference

-- Changing statusline based on window focus
-- (as if i'm gonna split windows in the fucking neovim)
local function setup_dynamic_statusline()
    vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
        callback = function()
            vim.opt_local.statusline = table.concat {
                "   ",
                "%#StatusLineBold#",
                "%{v:lua.mode_icon()}",
                "%#StatusLine#",
                " | %f %h%m%r",
                "%{v:lua.file_size()}",
                " | ",
                "%{v:lua.lsp_status()}",
                "%=",
                "%l:%c  %P ",
            }
        end
    })
    vim.api.nvim_set_hl(0, "StatusLineBold", { bold = true })

    vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
        callback = function()
            vim.opt_local.statusline = "  %f %h%m%r | %= %l:%c %P "
        end
    })
end

-- what
setup_dynamic_statusline()
