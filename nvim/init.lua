-- init.lua - Unified Neovim Configuration for VS Code Neovim Extension
-- Tailored to match your VS Code bindings and IdeaVim behavior.

-- ===================================================================
-- Section 1: Core Vim Options (Matching VS Code settings.json)
-- ===================================================================
vim.opt.scrolloff = 8              -- editor.cursorSurroundingLines: 8
vim.opt.relativenumber = true      -- editor.lineNumbers: "relative"
vim.opt.number = true
vim.opt.hlsearch = true            -- vim.hlsearch: true
vim.opt.incsearch = true

-- Set leader key to Space
vim.g.mapleader = " "

-- ===================================================================
-- Section 2: VS Code Specific Mappings
-- ===================================================================
if vim.g.vscode then
    local vscode = require('vscode')

    -- Helper function for clean mapping to VS Code commands
    local function map(mode, lhs, rhs, opts)
        vim.keymap.set(mode, lhs, rhs, opts or { silent = true })
    end

    -- --- NORMAL MODE ---

    -- Navigation: Switch between buffers (S-h / S-l)
    map('n', '<S-h>', function() vscode.action('workbench.action.previousEditor') end)
    map('n', '<S-l>', function() vscode.action('workbench.action.nextEditor') end)

    -- Splits: Create vertical/horizontal splits
    map('n', '<leader>v', function() vscode.action('workbench.action.splitEditorOrthogonal') end)
    map('n', '<leader>s', function() vscode.action('workbench.action.splitEditor') end)

    -- Panes: Focus layout directionally
    map('n', '<leader>h', function() vscode.action('workbench.action.focusLeftGroup') end)
    map('n', '<leader>j', function() vscode.action('workbench.action.focusBelowGroup') end)
    map('n', '<leader>k', function() vscode.action('workbench.action.focusAboveGroup') end)
    map('n', '<leader>l', function() vscode.action('workbench.action.focusRightGroup') end)

    -- General Utilities (Save / Quit / Diagnostics)
    map('n', '<leader>w', function() vscode.action('workbench.action.files.save') end)
    map('n', '<leader>q', function() vscode.action('workbench.action.closeActiveEditor') end)
    map('n', '[d', function() vscode.action('editor.action.marker.prev') end)
    map('n', ']d', function() vscode.action('editor.action.marker.next') end)

    -- Quick Actions & Code Tools
    map('n', '<leader>ca', function() vscode.action('editor.action.quickFix') end)
    map('n', '<leader>f', function() vscode.action('workbench.action.quickOpen') end)
    map('n', '<leader>p', function() vscode.action('editor.action.formatDocument') end)
    map('n', 'gh', function() vscode.action('editor.action.showDefinitionPreviewHover') end)

    -- Block Comments
    map('n', 'gb', function() vscode.action('editor.action.blockComment') end)
    map('n', 'gu', function() vscode.action('editor.action.removeCommentBlock') end)


    -- --- VISUAL MODE ---

    -- Indent/Outdent and stay in visual mode
    map('v', '<', function() 
        vscode.action('editor.action.outdentLines')
    end)
    map('v', '>', function() 
        vscode.action('editor.action.indentLines')
    end)

    -- Move selected lines up/down
    map('v', 'J', function() vscode.action('editor.action.moveLinesDownAction') end)
    map('v', 'K', function() vscode.action('editor.action.moveLinesUpAction') end)

    -- Toggle Line Comment with Space + c
    map('v', '<leader>c', function() vscode.action('editor.action.commentLine') end)

    -- Toggle Block Comments in Visual Mode
    map('v', 'gb', function() vscode.action('editor.action.blockComment') end)
    map('v', 'gu', function() vscode.action('editor.action.removeCommentBlock') end)
end

-- ===================================================================
-- Section 3: Highlight on Yank (Text blink when copying)
-- ===================================================================
local highlight_group = vim.api.nvim_create_augroup('YankHighlight', { clear = true })
vim.api.nvim_create_autocmd('TextYankPost', {
    callback = function()
        vim.highlight.on_yank({
            higroup = 'IncSearch', -- Uses the native incsearch color from your VS Code theme
            timeout = 300,         -- Highlight duration in milliseconds (300ms)
        })
    end,
    group = highlight_group,
    pattern = '*',
})