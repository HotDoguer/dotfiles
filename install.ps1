# Asegura que el script se ejecuta con permisos de administrador si es necesario para los symlinks
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Por favor, ejecuta este script de PowerShell como Administrador para poder crear enlaces simbólicos."
    Exit
}

$DOTFILES = "$HOME\dotfiles"

Write-Host "Creando directorios por si no existen..." -ForegroundColor Green
New-Item -Path "$HOME\AppData\Local\nvim", "$HOME\AppData\Roaming\Code\User" -Type Directory -Force | Out-Null

Write-Host "Enlazando configuraciones..." -ForegroundColor Cyan

# Neovim
New-Item -ItemType SymbolicLink -Path "$HOME\AppData\Local\nvim\init.lua" -Value "$DOTFILES\nvim\init.lua" -Force

# IdeaVim
New-Item -ItemType SymbolicLink -Path "$HOME\.ideavimrc" -Value "$DOTFILES\ideavim\.ideavimrc" -Force

# VS Code
New-Item -ItemType SymbolicLink -Path "$HOME\AppData\Roaming\Code\User\settings.json" -Value "$DOTFILES\vscode\settings.json" -Force
New-Item -ItemType SymbolicLink -Path "$HOME\AppData\Roaming\Code\User\keybindings.json" -Value "$DOTFILES\vscode\keybindings.json" -Force

Write-Host "¡Todo enlazado correctamente!" -ForegroundColor Green