# i3 Desktop Configuration

A complete i3 window manager setup with beautiful Nord theme, animations, and modern aesthetics.

## Overview

This repository contains all configuration files for a fully customized i3 desktop environment featuring:

- **Window Manager**: i3 with gaps and Nord color scheme
- **Status Bar**: i3status with emoji icons and system information
- **Alternative Bar**: Polybar configuration
- **Compositor**: Picom with animations, blur effects, and transparency
- **Terminal**: Alacritty with Nord theme
- **Shell**: Zsh with Oh My Zsh, Nord Agnoster theme, and vim keybindings
- **Wallpapers**: Nord-themed wallpapers
- **Scripts**: Setup scripts for input devices

## Features

### 🎨 Visual Design
- **Nord Color Palette**: Beautiful, consistent dark theme
- **Window Gaps**: Modern tiling with inner/outer gaps
- **Rounded Corners**: 8px corner radius for all windows
- **Transparency**: Smart opacity rules for different applications
- **Blur Effects**: Background blur for terminal windows
- **Animations**: Smooth window transitions and workspace switching

### ⚡ Performance
- **Hardware Acceleration**: GLX backend for smooth rendering
- **Optimized Animations**: Balanced performance and aesthetics
- **Efficient Blur**: Dual kawase blur method
- **Smart Exclusions**: Performance-critical apps run without effects

### 🎯 Functionality
- **Dual Monitor Support**: Separate bars and workspace assignments
- **Custom Key Bindings**: Vim-like navigation (hjkl)
- **Screenshot Integration**: Print key saves to clipboard and file
- **Volume Controls**: Hardware key support
- **Workspace Management**: Auto back-and-forth switching

## Directory Structure

```
i3-config/
├── i3/                     # i3 window manager config
│   ├── config             # Main i3 configuration
│   └── config.save        # Backup configuration
├── i3status/              # Status bar configuration
│   └── config             # i3status config with emojis
├── picom/                 # Compositor configuration
│   └── picom.conf         # Animations and effects
├── polybar/               # Alternative status bar
│   └── config.ini         # Polybar configuration
├── terminal/              # Terminal configurations
│   └── alacritty.toml     # Alacritty terminal config
├── shell/                 # Shell configurations
│   ├── zsh/
│   │   └── .zshrc         # Zsh configuration
│   └── oh-my-zsh/
│       ├── themes/
│       │   └── nord-agnoster.zsh-theme  # Nord-themed prompt
│       └── plugins/       # Custom zsh plugins
│           ├── zsh-autosuggestions/
│           ├── zsh-syntax-highlighting/
│           └── zsh-vi-mode/
├── wallpapers/            # Nord-themed wallpapers
│   ├── nord-geometric.png
│   ├── nord-textured.png
│   └── nord-gradient.png
├── scripts/               # Utility scripts
│   └── i3-setup.sh       # Input device configuration
└── README.md              # This file
```

## Installation

### Prerequisites

Install required packages:

```bash
# Core i3 components
sudo apt install i3 i3status i3lock

# Compositor with animations
# Install picom-jonaburg from source or use:
sudo apt install picom

# Additional tools
sudo apt install feh maim xclip albert autokey-gtk

# Shell
sudo apt install zsh curl git

# Fonts
sudo apt install fonts-firacode
```

### Setup

1. **Backup existing configs** (if any):
```bash
mkdir -p ~/.config/backup
cp -r ~/.config/i3 ~/.config/backup/ 2>/dev/null || true
cp -r ~/.config/i3status ~/.config/backup/ 2>/dev/null || true
cp -r ~/.config/picom ~/.config/backup/ 2>/dev/null || true
```

2. **Install configurations**:
```bash
# Copy window manager configurations
cp -r i3/ ~/.config/
cp -r i3status/ ~/.config/
cp -r picom/ ~/.config/
cp -r polybar/ ~/.config/  # Optional

# Copy terminal configuration
cp terminal/alacritty.toml ~/.config/alacritty/

# Copy wallpapers
mkdir -p ~/Pictures/wallpapers
cp wallpapers/* ~/Pictures/wallpapers/

# Install scripts
cp scripts/i3-setup.sh ~/
chmod +x ~/i3-setup.sh

# Create screenshots directory
mkdir -p ~/screenshots
```

3. **Install shell configuration**:
```bash
# Install Oh My Zsh (if not already installed)
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Copy shell configurations
cp shell/zsh/.zshrc ~/
cp shell/oh-my-zsh/themes/nord-agnoster.zsh-theme ~/.oh-my-zsh/themes/
cp -r shell/oh-my-zsh/plugins/* ~/.oh-my-zsh/custom/plugins/

# Install additional zsh plugins (if not already present)
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
git clone https://github.com/jeffreytse/zsh-vi-mode ~/.oh-my-zsh/custom/plugins/zsh-vi-mode

# Set zsh as default shell
chsh -s $(which zsh)
```

4. **Update paths** (if needed):
- Edit `i3/config` to match your username/paths
- Update wallpaper path in i3 config if different
- Update paths in `.zshrc` for your specific setup

5. **Restart and enjoy**:
```bash
# Restart i3
i3-msg restart

# Restart terminal or source zsh config
source ~/.zshrc
```

## Configuration Details

### Color Scheme (Nord)

The configuration uses the Nord color palette:

- **Background**: `#2e3440` (nord0)
- **Foreground**: `#d8dee9` (nord4)
- **Accent**: `#5e81ac` (nord10)
- **Success**: `#a3be8c` (nord14)
- **Warning**: `#d08770` (nord12)
- **Error**: `#bf616a` (nord11)

### Key Bindings

| Key | Action |
|-----|--------|
| `Mod4 + Return` | Open terminal |
| `Mod4 + d` | Application launcher |
| `Mod4 + h/j/k/l` | Focus windows (vim-like) |
| `Mod4 + Shift + h/j/k/l` | Move windows |
| `Mod4 + v` | Split vertically |
| `Mod4 + Shift + v` | Split horizontally |
| `Mod4 + f` | Toggle fullscreen |
| `Mod4 + Shift + A` | Kill window |
| `Mod4 + r` | Resize mode |
| `Print` | Screenshot selection |

### Window Rules

Special styling for different applications:
- **Firefox**: 🌐 icon in title
- **VS Code**: 💻 icon in title  
- **Terminals**: ⚡ icon in title
- **File Managers**: 📁 icon in title
- **Media Players**: 🎵/🎬 icons

### Shell Features

**Nord Agnoster Theme:**
- Beautiful Nord color palette in the prompt
- Git status with visual indicators
- Powerline symbols for professional look
- AWS profile display (when applicable)
- Python virtualenv integration

**Zsh Plugins:**
- **zsh-autosuggestions**: Command completion suggestions
- **zsh-syntax-highlighting**: Real-time syntax highlighting
- **zsh-vi-mode**: Vim keybindings in shell (hjkl navigation, etc.)
- **git**: Enhanced git commands and aliases

**Key Features:**
- Tab completion with suggestions
- Shift+Tab to accept suggestions
- Vim-style editing mode
- Git branch and status in prompt
- Command history with incremental search

### Dual Monitor Setup

- **Primary (HDMI-A-0)**: Workspaces 1-9
- **Secondary (eDP)**: Workspace 10
- Independent status bars on each monitor
- Automatic workspace assignment

## Customization

### Changing Colors

Edit the color variables in `i3/config`:
```bash
set $nord0  #2e3440  # Background
set $nord10 #5e81ac  # Accent
# ... etc
```

### Adjusting Animations

Modify `picom/picom.conf`:
```bash
animation-stiffness-in-tag = 125;
animation-dampening = 15;
animation-for-open-window = "zoom";
```

### Gap Sizes

In `i3/config`:
```bash
gaps inner 8
gaps outer 4
```

### Transparency

Add opacity rules in `picom/picom.conf`:
```bash
opacity-rule = [
    "90:class_g = 'YourApp'"
];
```

## Troubleshooting

### Animations Not Working
- Ensure you're using `picom-jonaburg` or compatible version
- Check if compositor is running: `ps aux | grep picom`

### Font Issues
- Install FiraCode Nerd Font
- Restart i3 after font installation

### Wallpaper Not Loading
- Check if `feh` is installed
- Verify wallpaper path in i3 config
- Ensure wallpaper file exists

### Status Bar Not Showing
- Check i3status config syntax
- Verify font installation
- Look at i3 logs: `i3-dump-log`

## Dependencies

### Core Components
- **i3-wm**: Window manager
- **i3status**: Status bar
- **picom**: Compositor (preferably picom-jonaburg)
- **feh**: Wallpaper setter
- **maim**: Screenshots
- **xclip**: Clipboard integration
- **albert**: Application launcher
- **autokey-gtk**: Key automation

### Shell Components
- **zsh**: Z shell
- **oh-my-zsh**: Zsh framework
- **curl**: For downloading oh-my-zsh
- **git**: For plugin installation

### Fonts
- **FiraCode Nerd Font**: Icons and symbols
- **Powerline fonts**: For theme symbols

## Contributing

Feel free to submit issues and enhancements. When contributing:

1. Test changes on a clean i3 installation
2. Update documentation for any new features
3. Follow the existing color scheme and naming conventions

## License

This configuration is provided as-is. Feel free to use and modify for your own setup.

---

**Enjoy your beautiful i3 desktop! 🚀**
