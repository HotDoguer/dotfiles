# Ensure the script runs with administrator privileges if necessary for symlinks
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Please run this PowerShell script as Administrator to be able to create symbolic links."
    Exit
}

$DOTFILES = "$HOME\dotfiles"

Write-Host "Creating directories if they don't exist..." -ForegroundColor Green
New-Item -Path "$HOME\AppData\Local\nvim", "$HOME\AppData\Roaming\Code\User" -Type Directory -Force | Out-Null

Write-Host "Linking configurations..." -ForegroundColor Cyan

# Neovim
New-Item -ItemType SymbolicLink -Path "$HOME\AppData\Local\nvim\init.lua" -Value "$DOTFILES\nvim\init.lua" -Force

# IdeaVim
New-Item -ItemType SymbolicLink -Path "$HOME\.ideavimrc" -Value "$DOTFILES\ideavim\.ideavimrc" -Force

# VS Code
New-Item -ItemType SymbolicLink -Path "$HOME\AppData\Roaming\Code\User\settings.json" -Value "$DOTFILES\vscode\settings.json" -Force
New-Item -ItemType SymbolicLink -Path "$HOME\AppData\Roaming\Code\User\keybindings.json" -Value "$DOTFILES\vscode\keybindings.json" -Force

Write-Host "All was correctly linked!" -ForegroundColor Green