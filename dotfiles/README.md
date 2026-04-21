# Terminal Setup — Tokyo Night Storm

A unified terminal setup for a Samsung Odyssey G9 (5120x1440) running Windows with WSL2.

## What you're building

```
┌──────────────┬───────────────────────┬──────────────────────┐
│              │    WezTerm + tmux     │                      │
│   Cursor     │   ┌─────────────┐     │    Dia browser       │
│   (top-left) │   │ Claude Code │     │   - docs             │
│              │   └─────────────┘     │   - localhost        │
│              │   ┌──────┬──────┐     │   - GitHub           │
├──────────────┤   │ dev  │ shell│     │                      │
│   btop       │   │server│      │     │                      │
│  (bot-left)  │   └──────┴──────┘     │                      │
└──────────────┴───────────────────────┴──────────────────────┘
     ~30%              ~35%                     ~35%
```

## Prerequisites (on Windows, before running install)

1. **WSL2 + Ubuntu** — run in PowerShell as admin:
   ```
   wsl --install -d Ubuntu
   ```
   Reboot when prompted, then set up your Linux username/password.

2. **WezTerm** — https://wezterm.org/install/windows.html

3. **GlazeWM** — https://github.com/glzr-io/glazewm/releases

4. **JetBrainsMono Nerd Font** — https://www.nerdfonts.com/font-downloads
   Install to Windows. Required for icons in Starship prompt.

## Installation

### Step 1: Run the installer inside WSL

Open WSL Ubuntu and copy this `dotfiles` folder into your home directory, then:

```bash
cd ~/dotfiles
bash install.sh
```

This installs zsh, tmux, starship, fzf, ripgrep, fd, zoxide, eza, bat, btop, oh-my-zsh, and the tmux plugin manager.

### Step 2: Place the config files

Still inside WSL:

```bash
cp zshrc ~/.zshrc
cp tmux/tmux.conf ~/.tmux.conf
mkdir -p ~/.config/btop/themes
cp starship/starship.toml ~/.config/starship.toml
cp btop/btop.conf ~/.config/btop/btop.conf
cp btop/tokyo-night-storm.theme ~/.config/btop/themes/
mkdir -p ~/dotfiles/scripts
cp scripts/proj ~/dotfiles/scripts/
chmod +x ~/dotfiles/scripts/proj
```

### Step 3: Place Windows-side configs

Open PowerShell or File Explorer and copy:

- `wezterm/wezterm.lua` → `%USERPROFILE%\.config\wezterm\wezterm.lua`
- `glazewm/config.yaml` → `%USERPROFILE%\.glzr\glazewm\config.yaml`

Create the parent directories if they don't exist.

### Step 4: First launch

1. Open WezTerm. It should auto-launch into WSL Ubuntu with the Starship prompt.
2. Run `tmux` to start a session.
3. Press `Ctrl+a` then `Shift+I` to install tmux plugins (takes a few seconds).
4. Start GlazeWM. Use `Alt+Shift+R` to reload config if you edit it later.

## Keybinding cheat sheet

### GlazeWM (whole desktop)
| Key | Action |
|-----|--------|
| `Alt+H/J/K/L` | Move focus left/down/up/right |
| `Alt+Shift+H/J/K/L` | Move window left/down/up/right |
| `Alt+1-5` | Switch to workspace |
| `Alt+Shift+1-5` | Send window to workspace |
| `Alt+Enter` | New WezTerm window |
| `Alt+F` | Toggle fullscreen |
| `Alt+Shift+Space` | Toggle floating |
| `Alt+Shift+Q` | Close window |
| `Alt+Shift+R` | Reload config |

### tmux (prefix = `Ctrl+a`)
| Key | Action |
|-----|--------|
| `prefix \|` | Split pane vertically |
| `prefix -` | Split pane horizontally |
| `prefix H/J/K/L` | Navigate panes (vim-style) |
| `prefix Shift+H/J/K/L` | Resize panes |
| `prefix c` | New window |
| `prefix 1-9` | Switch to window |
| `prefix d` | Detach (session keeps running) |
| `prefix s` | Session switcher |
| `prefix r` | Reload config |
| `prefix [` | Enter scroll mode (q to exit) |

### Shell / CLI tools
| Command | What it does |
|---------|--------------|
| `Ctrl+R` | Fuzzy search command history |
| `Ctrl+T` | Fuzzy find files |
| `z foo` | Jump to directory matching "foo" |
| `ll` | Pretty file listing with git status |
| `cat file.py` | Syntax-highlighted output |
| `rg pattern` | Fast grep |
| `proj myapp` | Launch tmux session with 3-pane layout |

### tmux session management from shell
| Command | What it does |
|---------|--------------|
| `tmux` | Start new session |
| `tmux ls` or `tl` | List sessions |
| `tmux attach -t name` or `ta name` | Attach to session |
| `tmux new -s name` or `tn name` | New named session |

## Customization

- **Change accent color**: Find `#7aa2f7` (the Tokyo Night Storm blue) in `wezterm.lua`, `tmux.conf`, `starship.toml`, and `glazewm/config.yaml` and replace.
- **Change font size**: Edit `font_size` in `wezterm.lua`.
- **Auto-start apps in `proj` script**: Uncomment the `send-keys` lines in `scripts/proj`.
- **Add more workspaces in GlazeWM**: Add entries to the `workspaces:` list and matching keybindings.

## Typical daily workflow

```bash
# Morning: resume yesterday's project
proj myapp            # attaches to existing session or creates new one

# Claude Code opens in top pane; dev server + shell on bottom
# Switch between projects:
tmux detach            # Ctrl+a d
proj otherproject

# End of day:
tmux detach            # Ctrl+a d — everything keeps running
```

With tmux-continuum, sessions auto-save every 15 minutes and restore on reboot.
