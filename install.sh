#!/bin/bash

# --- TERMINAL COLORS ---
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}Verifying dependencies on Linux...${NC}"

# Check if neovim (nvim) is installed
if ! command -v nvim &> /dev/null; then
    echo -e "${RED}❌ Neovim is not installed or not found in your PATH.${NC}"
    echo -e "${YELLOW}👉 Please install it using your package manager (e.g., 'sudo dnf install neovim' or 'sudo apt install neovim')${NC}"
    echo -e "${RED}Aborting installation.${NC}"
    exit 1
else
    echo -e "${GREEN}✔ Neovim detected successfully.${NC}"
fi

DOTFILES="$HOME/dotfiles"

echo -e "\n${GREEN}Creating configuration directories if they do not exist...${NC}"
mkdir -p "$HOME/.config/nvim"
mkdir -p "$HOME/.config/Code/User"

echo -e "${CYAN}Linking configurations...${NC}"

# Neovim (init.lua)
ln -sf "$DOTFILES/nvim/init.lua" "$HOME/.config/nvim/init.lua"

# IdeaVim (.ideavimrc)
ln -sf "$DOTFILES/ideavim/.ideavimrc" "$HOME/.ideavimrc"

# VS Code (settings.json and keybindings.json)
ln -sf "$DOTFILES/vscode/settings.json" "$HOME/.config/Code/User/settings.json"
ln -sf "$DOTFILES/vscode/keybindings.json" "$HOME/.config/Code/User/keybindings.json"

echo -e "\n${GREEN}✔ All configurations linked successfully! Enjoy coding. 🚀${NC}"