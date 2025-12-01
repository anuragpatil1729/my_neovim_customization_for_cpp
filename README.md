# Neovim C++ Development Configuration

A complete Neovim configuration optimized for C++ development with LSP, debugging, formatting, and modern IDE-like features.

## Features

- **LSP Support**: Intelligent code completion and navigation with `clangd`
- **Debugging**: Integrated debugging with `nvim-dap` and visual UI
- **Auto-formatting**: Automatic code formatting with `clang-format` (Google style)
- **Syntax Highlighting**: Advanced syntax highlighting via Treesitter
- **File Navigation**: Fast file finding with Telescope and file explorer with nvim-tree
- **Git Integration**: Git status indicators with gitsigns
- **Modern UI**: Beautiful interface with gruvbox theme, status line, and buffer tabs

## Prerequisites

Before using this configuration, install the following:

```bash
# Neovim (>= 0.8)
# Ubuntu/Debian
sudo apt install neovim

# macOS
brew install neovim

# Required tools
sudo apt install git clang clangd clang-format gdb nodejs npm

# For macOS debugging support
brew install llvm
```

## Installation

1. **Backup existing configuration** (if any):
```bash
mv ~/.config/nvim ~/.config/nvim.backup
```

2. **Create Neovim config directory**:
```bash
mkdir -p ~/.config/nvim
```

3. **Copy the configuration**:
```bash
cp cpp_configs.lua ~/.config/nvim/init.lua
```

4. **Launch Neovim**:
```bash
nvim
```

On first launch, lazy.nvim will automatically install all plugins. This may take a few minutes.

## Key Bindings

### General
- `<leader>` key is typically `\` or space (depends on your setting)

### File Navigation
- `<leader>t` - Open Telescope file finder
- `<leader>e` - Toggle file explorer (nvim-tree)

### LSP Features
- `gd` - Go to definition
- `K` - Show hover documentation
- `<leader>f` - Format current file

### Debugging (F-keys)
- `<F5>` - Start/Continue debugging
- `<F10>` - Step over
- `<F11>` - Step into
- `<F12>` - Step out

### Terminal
- `<leader>tt` - Toggle integrated terminal

## Debugging Setup

The configuration uses `cppdbg` (C++ debugger adapter). For Linux, you need to install OpenDebugAD7:

```bash
# Download and setup cpptools
mkdir -p ~/.local/share/nvim/dap-adapters
cd ~/.local/share/nvim/dap-adapters
wget https://github.com/microsoft/vscode-cpptools/releases/download/v1.18.5/cpptools-linux.vsix
unzip cpptools-linux.vsix
chmod +x extension/debugAdapters/bin/OpenDebugAD7
```

Add to your PATH or update the config with the full path to `OpenDebugAD7`.

## Installed Plugins

- **gruvbox.nvim** - Color scheme
- **nvim-treesitter** - Syntax highlighting
- **nvim-lspconfig** - LSP configuration
- **mason.nvim** - LSP/DAP installer
- **nvim-cmp** - Auto-completion
- **LuaSnip** - Snippet engine
- **telescope.nvim** - Fuzzy finder
- **nvim-tree** - File explorer
- **nvim-autopairs** - Auto-close brackets
- **nvim-dap** - Debugging support
- **lualine.nvim** - Status line
- **bufferline.nvim** - Buffer tabs
- **gitsigns.nvim** - Git indicators
- **toggleterm.nvim** - Terminal integration
- **formatter.nvim** - Code formatting

## Configuration Details

### Editor Settings
- Line numbers with relative numbering
- 4-space indentation (spaces, not tabs)
- Smart indentation
- Cursor line highlighting
- System clipboard integration

### Auto-formatting
Code is automatically formatted on save using `clang-format` with Google style for:
- `.cpp`, `.hpp`, `.c`, `.h` files

### LSP Servers
Automatically installed via Mason:
- `clangd` - C/C++ language server
- `lua_ls` - Lua language server

## Customization

### Change Color Scheme
Edit the gruvbox line in `init.lua`:
```lua
vim.cmd("colorscheme gruvbox")
```

### Modify Formatting Style
Change the `--style` argument in the formatter setup:
```lua
args={"--style=LLVM"}  -- or Mozilla, Chromium, WebKit, etc.
```

### Add More Languages
Add to Treesitter's `ensure_installed` list:
```lua
ensure_installed={"cpp","c","lua","python","javascript","rust","go"},
```

## Troubleshooting

**LSP not working:**
```vim
:Mason
```
Check if `clangd` is installed. If not, install it from the Mason UI.

**Formatting not working:**
Ensure `clang-format` is installed:
```bash
which clang-format
```

**Plugins not loading:**
```vim
:Lazy
```
Check plugin status and update if needed.

## Learning Resources

- Neovim docs: `:help`
- LSP help: `:help lsp`
- DAP help: `:help dap`
- Telescope: `:help telescope`

## License

This configuration is free to use and modify as needed.

## Contributing

Feel free to fork and customize this configuration for your needs. Share improvements with the community!

---

**Happy Coding!** 🚀
