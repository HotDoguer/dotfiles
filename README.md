# 🛠️ Dotfiles (Unified Vim & Editor Configurations)

This repository contains my unified, centralized configurations for **VS Code Neovim**, **IdeaVim** (IntelliJ/Rider), and native **Neovim**.

By using **symbolic links (symlinks)**, all configuration files are physically kept in this directory while their respective applications read them from their default system locations.

---

## 🚀 Windows Installation Guide

### Step 1: Install Dependencies

Open **PowerShell** and run the following commands using `winget` (Windows Package Manager):

```powershell
# Install Neovim
winget install Neovim.Neovim

# Install VS Code (if you don't have it yet)
winget install Microsoft.VisualStudioCode
```

### Step 2: Clone the repository

Open **PowerShell** and run the following command to clone the repository:

```powershell
git clone [https://github.com/HotDoguer/dotfiles.git](https://github.com/HotDoguer/dotfiles.git) "$HOME\dotfiles"
```

### Step 3: Execute the installation script

Open **PowerShell** and run the following command to execute the installation script:

```powershell
cd "$HOME\dotfiles"
# Temporarily bypass execution policy to run local scripts
Set-ExecutionPolicy Bypass -Scope Process -Force
.\install.ps
```

## 🚀 Linux Installation Guide

### Step 1: Install Dependencies

Open **Terminal** and run the following commands using your distro packet manager:

```bash
# For Fedora / RHEL:
sudo dnf install neovim

# For Ubuntu / Debian:
sudo apt update && sudo apt install neovim
```

### Step 2: Clone the repository

Open **Terminal** and run the following command to clone the repository:

```bash
git clone [https://github.com/HotDoguer/dotfiles.git](https://github.com/HotDoguer/dotfiles.git) ~/dotfiles
```

### Step 3: Execute the installation script

Open **Terminal** and run the following command to execute the installation script:

```bash
cd ~/dotfiles
chmod +x install.sh
./install.sh
```