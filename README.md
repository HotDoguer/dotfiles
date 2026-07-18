# 🛠️ Dotfiles (Unified Vim & Editor Configurations)

This repository contains my unified, centralized configurations for **VS Code Neovim**, **IdeaVim** (IntelliJ/Rider), and native **Neovim**.

By using **symbolic links (symlinks)**, all configuration files are physically kept in this directory while their respective applications read them from their default system locations.

---

## Windows Installation Guide

### Step 1: Install Dependencies (Windows)

Open **PowerShell** with admin permissions and run the following commands using `winget` (Windows Package Manager):

```powershell
# Install Git
winget install --id Git.Git -e --source winget

# Install Neovim
winget install Neovim.Neovim

# Install VS Code (if you don't have it yet)
winget install Microsoft.VisualStudioCode

# Install ripgrep for Todo Tree extension of VS Code
winget install BurntSushi.ripgrep.MSVC
```

### Step 2: Clone the repository (Windows)

Open **PowerShell** and run the following commands to clone the repository:

```powershell
# Set up Git environment variable
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\Program Files\Git\cmd", "Machine")

# Reopen the terminal to update the environment variable
git clone https://github.com/HotDoguer/dotfiles.git "$HOME\dotfiles"
```

### Step 3: Execute the installation script (Windows)

Open **PowerShell** and run the following commands to execute the installation script:

```powershell
cd "$HOME\dotfiles"
# Temporarily bypass execution policy to run local scripts
Set-ExecutionPolicy Bypass -Scope Process -Force
.\install.ps1
```

## Linux Installation Guide

### Step 1: Install Dependencies (Linux)

Open **Terminal** and run the following commands using your distro packet manager:

#### Fedora / RHEL

```bash
sudo dnf install -y git neovim ripgrep

# Install VS Code (Microsoft repository)
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
sudo sh -c 'cat > /etc/yum.repos.d/vscode.repo <<"EOF"
[code]
name=Visual Studio Code
baseurl=https://packages.microsoft.com/yumrepos/vscode
enabled=1
gpgcheck=1
gpgkey=https://packages.microsoft.com/keys/microsoft.asc
EOF'
sudo dnf check-update
sudo dnf install -y code
```

#### Ubuntu / Debian

```bash
# sudo apt update
sudo apt install -y git neovim ripgrep wget gpg

# Install VS Code (Microsoft repository)
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
sudo install -o root -g root -m 644 packages.microsoft.gpg /usr/share/keyrings/packages.microsoft.gpg
sudo sh -c 'echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'
rm packages.microsoft.gpg
sudo apt update
sudo apt install -y code
```

### Step 2: Clone the repository (Linux)

Open **Terminal** and run the following command to clone the repository:

```bash
git clone https://github.com/HotDoguer/dotfiles.git ~/dotfiles
```

### Step 3: Execute the installation script (Linux)

Open **Terminal** and run the following command to execute the installation script:

```bash
cd ~/dotfiles
chmod +x install.sh
./install.sh
```
