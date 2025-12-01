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

Before using this configuration, install the following based on your operating system:

### Ubuntu/Debian
```bash
# Update package list
sudo apt update

# Install Neovim (>= 0.8)
sudo apt install neovim

# Install required tools
sudo apt install git clang clangd clang-format gdb build-essential
sudo apt install nodejs npm

# Install unzip (for debugging adapter)
sudo apt install unzip wget curl
```

### Arch Linux
```bash
# Install Neovim
sudo pacman -S neovim

# Install required tools
sudo pacman -S git clang lldb nodejs npm base-devel

# Install additional utilities
sudo pacman -S unzip wget curl
```

### macOS
```bash
# Install Homebrew (if not already installed)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install Neovim
brew install neovim

# Install required tools
brew install git llvm node

# Add LLVM to PATH (add to ~/.zshrc or ~/.bash_profile)
echo 'export PATH="/opt/homebrew/opt/llvm/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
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

The configuration uses `cppdbg` (C++ debugger adapter). Setup instructions vary by operating system:

### Ubuntu/Debian
```bash
# Create directory for debug adapters
mkdir -p ~/.local/share/nvim/dap-adapters
cd ~/.local/share/nvim/dap-adapters

# Download cpptools
wget https://github.com/microsoft/vscode-cpptools/releases/download/v1.18.5/cpptools-linux.vsix

# Extract and setup
unzip cpptools-linux.vsix
chmod +x extension/debugAdapters/bin/OpenDebugAD7

# Add to PATH (add to ~/.bashrc or ~/.zshrc)
echo 'export PATH="$HOME/.local/share/nvim/dap-adapters/extension/debugAdapters/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

### Arch Linux
```bash
# Create directory for debug adapters
mkdir -p ~/.local/share/nvim/dap-adapters
cd ~/.local/share/nvim/dap-adapters

# Download cpptools
wget https://github.com/microsoft/vscode-cpptools/releases/download/v1.18.5/cpptools-linux.vsix

# Extract and setup
unzip cpptools-linux.vsix
chmod +x extension/debugAdapters/bin/OpenDebugAD7

# Add to PATH (add to ~/.bashrc or ~/.zshrc)
echo 'export PATH="$HOME/.local/share/nvim/dap-adapters/extension/debugAdapters/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc

# Alternatively, use lldb-vscode (comes with lldb)
# Update the dap.adapters.cppdbg in init.lua to:
# dap.adapters.lldb = {
#   type = 'executable',
#   command = '/usr/bin/lldb-vscode',
#   name = 'lldb'
# }
```

### macOS
```bash
# Create directory for debug adapters
mkdir -p ~/.local/share/nvim/dap-adapters
cd ~/.local/share/nvim/dap-adapters

# Download cpptools for macOS
wget https://github.com/microsoft/vscode-cpptools/releases/download/v1.18.5/cpptools-osx.vsix

# Extract and setup
unzip cpptools-osx.vsix
chmod +x extension/debugAdapters/bin/OpenDebugAD7

# Add to PATH (add to ~/.zshrc or ~/.bash_profile)
echo 'export PATH="$HOME/.local/share/nvim/dap-adapters/extension/debugAdapters/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# Alternatively, use lldb-vscode (comes with LLVM)
# Available at: /opt/homebrew/opt/llvm/bin/lldb-vscode
```

**Note for macOS users**: You may need to allow the debugger in System Preferences > Security & Privacy on first run.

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

### All Platforms

**LSP not working:**
```vim
:Mason
```
Check if `clangd` is installed. If not, install it from the Mason UI.

**Formatting not working:**
Ensure `clang-format` is installed:
```bash
# Ubuntu/Debian/Arch
which clang-format

# macOS
which clang-format
# Or use LLVM version
/opt/homebrew/opt/llvm/bin/clang-format --version
```

**Plugins not loading:**
```vim
:Lazy
```
Check plugin status and update if needed.

### Ubuntu/Debian Specific

**Node.js version too old:**
```bash
# Install newer Node.js via NodeSource
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install nodejs
```

**clangd not found:**
```bash
# Install from LLVM repository
sudo apt install clangd-14
sudo update-alternatives --install /usr/bin/clangd clangd /usr/bin/clangd-14 100
```

### Arch Linux Specific

**Missing Python provider:**
```bash
# Install Python support for Neovim
sudo pacman -S python-pynvim
```

**Permission issues with debugger:**
```bash
# Add user to necessary groups
sudo usermod -aG debugger $USER
```

### macOS Specific

**Command line tools not found:**
```bash
# Install Xcode command line tools
xcode-select --install
```

**LLVM/Clang not in PATH:**
```bash
# Add to ~/.zshrc or ~/.bash_profile
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
export LDFLAGS="-L/opt/homebrew/opt/llvm/lib"
export CPPFLAGS="-I/opt/homebrew/opt/llvm/include"
```

**Debugger security prompt:**
- Go to System Preferences > Security & Privacy > Privacy
- Allow Terminal or your terminal app to control your computer
- You may need to run `sudo DevToolsSecurity -enable` for debugging permissions

**M1/M2 Mac (Apple Silicon) issues:**
```bash
# Ensure Homebrew is installed for ARM
arch -arm64 brew install neovim

# If using Rosetta, ensure x86_64 tools
arch -x86_64 brew install llvm
```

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
