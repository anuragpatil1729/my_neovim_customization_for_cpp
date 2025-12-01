vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({"git","clone","--filter=blob:none","https://github.com/folke/lazy.nvim.git",lazypath})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {"ellisonleao/gruvbox.nvim",priority=1000,config=function()vim.cmd("colorscheme gruvbox")end},
    {"nvim-treesitter/nvim-treesitter",run=":TSUpdate"},
    {"neovim/nvim-lspconfig"},
    {"williamboman/mason.nvim",build=":MasonUpdate"},
    {"williamboman/mason-lspconfig.nvim"},
    {"hrsh7th/nvim-cmp"},
    {"hrsh7th/cmp-nvim-lsp"},
    {"L3MON4D3/LuaSnip"},
    {"nvim-telescope/telescope.nvim",dependencies={"nvim-lua/plenary.nvim"}},
    {"nvim-tree/nvim-tree.lua"},
    {"windwp/nvim-autopairs"},
    {"mfussenegger/nvim-dap"},
    {"rcarriga/nvim-dap-ui",dependencies={"mfussenegger/nvim-dap"}},
    {"nvim-lualine/lualine.nvim"},
    {"akinsho/bufferline.nvim",version="*",dependencies={"nvim-tree/nvim-web-devicons"}},
    {"lewis6991/gitsigns.nvim"},
    {"akinsho/toggleterm.nvim",version="*"},
    {"rafamadriz/friendly-snippets"},
    {"mhartington/formatter.nvim"}
})

require("nvim-treesitter.configs").setup{
    ensure_installed={"cpp","c","lua","python","javascript"},
    highlight={enable=true},
}

require("mason").setup()
require("mason-lspconfig").setup{ensure_installed={"clangd","lua_ls"}}

local lspconfig=require("lspconfig")
local cmp=require("cmp")

cmp.setup({
    mapping=cmp.mapping.preset.insert({['<CR>']=cmp.mapping.confirm({select=true})}),
    sources={{name='nvim_lsp'}},
})

lspconfig.clangd.setup({})
lspconfig.lua_ls.setup({})

require("nvim-autopairs").setup{}
require("nvim-tree").setup{}
require("lualine").setup{}
require("gitsigns").setup{}
require("bufferline").setup{}

require("toggleterm").setup{}
vim.keymap.set('n','<leader>tt',':ToggleTerm<CR>')

local telescope=require("telescope")
telescope.setup{}
vim.keymap.set('n','<leader>t',':Telescope find_files<CR>')

local dap=require("dap")
local dapui=require("dapui")
dapui.setup()

dap.adapters.cppdbg={type='executable',command='OpenDebugAD7'}

dap.configurations.cpp={
  {name="Launch file",type="cppdbg",request="launch",program=function()return vim.fn.input('Path to executable: ',vim.fn.getcwd()..'/', 'file')end,cwd='${workspaceFolder}',stopAtEntry=false}
}

dap.listeners.after.event_initialized["dapui_config"]=function()dapui.open()end
dap.listeners.before.event_terminated["dapui_config"]=function()dapui.close()end
dap.listeners.before.event_exited["dapui_config"]=function()dapui.close()end

vim.keymap.set('n','<F5>',function()dap.continue()end)
vim.keymap.set('n','<F10>',function()dap.step_over()end)
vim.keymap.set('n','<F11>',function()dap.step_into()end)
vim.keymap.set('n','<F12>',function()dap.step_out()end)

vim.keymap.set('n','<leader>e',':NvimTreeToggle<CR>')
vim.keymap.set('n','<leader>f',vim.lsp.buf.format)
vim.keymap.set('n','gd',vim.lsp.buf.definition)
vim.keymap.set('n','K',vim.lsp.buf.hover)

require("formatter").setup({
  filetype={
    cpp={function()
      return{exe="clang-format",args={"--style=Google"},stdin=true}
    end},
  }
})

vim.api.nvim_create_autocmd("BufWritePost",{pattern={"*.cpp","*.hpp","*.c","*.h"},command="FormatWrite"})
