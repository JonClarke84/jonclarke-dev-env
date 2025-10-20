# JonClarke Dev Environment Setup

One-shot dev environment installer for Claude Code, Ghostty, tmux, and Neovim with all configurations.

## Quick Start

```bash
curl -fsSL https://raw.githubusercontent.com/JonClarke84/jonclarke-dev-env/main/setup-dev-env.sh | bash
```

## What Gets Installed

- **Claude Code** - AI-powered CLI for development
- **Ghostty** - Modern terminal emulator (macOS)
- **tmux** - Terminal multiplexer with vim-style navigation
- **Neovim 0.11.4** - Modern text editor with LSP support
- **Language Servers** (via Mason):
  - TypeScript/JavaScript
  - Go
  - Ruby
  - Kotlin
  - And more!

## What Gets Configured

### Neovim
- Modern LSP API (Neovim 0.11+ compatible)
- GitHub Copilot with `<C-l>` acceptance
- nvim-lint for JavaScript, Go, Ruby, Markdown
- Prettier formatting via none-ls
- Kanagawa theme
- Full plugin ecosystem (37+ plugins)

### Tmux
- Vim-style pane navigation (`h`, `j`, `k`, `l`)
- Catppuccin theme
- Mouse support
- TPM plugin manager

## Prerequisites

- macOS (10.13+) or Linux (Ubuntu/Debian)
- git
- Internet connection

## Manual Installation

If you prefer to install manually:

```bash
# Clone this repo
git clone https://github.com/JonClarke84/jonclarke-dev-env.git
cd jonclarke-dev-env

# Run the setup script
chmod +x setup-dev-env.sh
./setup-dev-env.sh
```

## After Installation

1. **Start Claude Code:**
   ```bash
   claude-code
   ```

2. **Start Ghostty:**
   ```bash
   open -a Ghostty
   ```

3. **Start tmux:**
   ```bash
   tmux
   ```

4. **Open Neovim:**
   ```bash
   nvim
   ```

## Customization

### Neovim
- Config: `~/.config/nvim`
- Repository: https://github.com/JonClarke84/neovim-config

### Tmux
- Config: `~/.config/tmux/tmux.conf`
- Repository: https://github.com/JonClarke84/tmux-config

## Keybindings

### Neovim
- `<C-l>` - Accept Copilot suggestion (insert mode)
- `<leader>clw` - Console.log word under cursor
- `<leader>useeffect` - React useEffect boilerplate
- `<C-n>` - Toggle file tree (nvim-tree)
- `<leader>ff` - Fuzzy find files (Telescope)

### Tmux
- `Ctrl-b + h/j/k/l` - Navigate panes
- `Ctrl-b + c` - Create new window
- `Ctrl-b + r` - Reload config
- `Ctrl-b + I` - Install plugins

## Troubleshooting

### Copilot not working
```bash
nvim
:Copilot auth
```

### Neovim slow on first launch
- First startup installs plugins and compiles syntax
- Subsequent launches will be much faster

### tmux colors not displaying correctly
```bash
# Add to ~/.zshrc or ~/.bashrc
export TERM=screen-256color
```

## Support

For issues with specific tools, see:
- [Neovim Config](https://github.com/JonClarke84/neovim-config)
- [Tmux Config](https://github.com/JonClarke84/tmux-config)
- [Claude Code Docs](https://docs.claude.com/en/docs/claude-code/)
