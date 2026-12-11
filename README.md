# Neovim configuration

Personal Neovim 0.12+ configuration built around native LSP and Treesitter,
with `lazy.nvim` handling plugins.

## Main stack

- Completion: `blink.cmp` and LuaSnip
- LSP/tools: native `vim.lsp.config`, nvim-lspconfig, Mason, Conform, nvim-lint
- Navigation/UI: Snacks picker, MiniFiles, WhichKey, Lualine, Catppuccin
- Languages: Lua, Python, TypeScript, Go, Rust, Zig, Odin, Elixir, C, and web tooling

## Requirements

- Neovim 0.12 or newer
- Git, ripgrep, and fd
- A Nerd Font
- `make` for LuaSnip's optional regexp support
- Language runtimes required by the servers you enable, such as Node.js, Go,
  Python, Rust, Zig, or Elixir

Mason installs the configured language servers, formatters, and linters after
the LSP configuration first loads.

## Useful mappings

- `<leader>e`: MiniFiles
- `<leader><space>`: smart file picker
- `<leader>sg`: live grep
- `<leader>lf`: format the current buffer
- `<leader>li`: organize imports (Ruff for Python, LSP elsewhere)
- `<leader>lw`: request workspace diagnostics
- `<leader>bu`: native Neovim undo tree
- `<leader>gg`: Lazygit
- `<C-/>`: terminal

Use `<leader>` to open WhichKey and discover the complete mapping set.

## Maintenance

- `:Lazy`: inspect and update plugins
- `:Mason`: inspect external tools
- `:checkhealth`: run all health checks
- `:checkhealth vim.lsp`: inspect native LSP configuration and attachments
- `:ConformInfo`: inspect formatter selection
- `:BlinkCmp status`: inspect completion providers

Run `stylua --check .` before committing configuration changes.
