# Portable NVChad Installation

This is a completely self-contained NVChad installation that can be moved to any location or system.

## Usage

Launch NVChad using the launcher script:

```bash
./nvim-portable.sh [file]
```

Or use the shorter alias:

```bash
./nvim.sh [file]
```

## First Launch

On first launch, NVChad will automatically install plugins. This may take a few minutes.
Wait for all installations to complete before using.

## Directory Structure

- `nvim/` - Neovim binary and runtime files
- `config/nvim/` - NVChad configuration
- `share/` - Plugin data and installations
- `state/` - Editor state (undo history, etc.)
- `cache/` - Cache files

## Customization

Edit configuration files in `config/nvim/lua/` to customize your setup.

## Moving the Installation

You can move this entire directory to any location or even another computer with the same OS/architecture.
Just ensure the launcher script remains executable:

```bash
chmod +x nvim-portable.sh
```

## Adding to PATH (Optional)

To use from anywhere, add this directory to your PATH or create a symlink:

```bash
# Add to ~/.bashrc or ~/.zshrc
export PATH="$PATH:/path/to/portable-nvchad"

# Or create a symlink
sudo ln -s /path/to/portable-nvchad/nvim-portable.sh /usr/local/bin/nvim-portable
```

## Updating Neovim

To update Neovim, download the latest version and extract it to replace the `nvim/` directory.

## Updating NVChad

Inside NVChad, run:
```
:Lazy sync
```

## Troubleshooting

If you encounter issues:
1. Delete `share/`, `state/`, and `cache/` directories
2. Restart NVChad to rebuild plugin installations

For more help, visit: https://nvchad.com
