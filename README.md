# Neovim Configuration

## Setup

1. Install Neovim, clangd, wl-clipboard:

   ```bash
   sudo apt update
   sudo apt install neovim clangd wl-clipboard
   ```

2. Create the configuration directory:

   ```bash
   mkdir -p ~/.config/nvim
   ```

3. Copy `init.lua` into the directory (from this repository):

   ```bash
   cp init.lua ~/.config/nvim/
   ```

4. Launch Neovim:

   ```bash
   nvim
   ```
