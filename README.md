# My dotfiles

Just another dotfiles repo with some common configuration I use on every machine.

Managed with [chezmoi](https://www.chezmoi.io/).

## Installation

1. Install chezmoi:
   ```bash
   sh -c "$(curl -fsLS get.chezmoi.io)"
   ```
2. Initialize and apply dotfiles:
   ```bash
   # One-liner to initialize from GitHub
   chezmoi init --apply swichers
   ```

Or if you have already cloned this repo:
```bash
chezmoi init
chezmoi apply
```

## Structure

- `dot_config/`: Configurations for fish, etc.
- `dot_gitconfig`: Global git configuration.
- `dot_gitignore.global`: Global git ignore.
- `brews/`: Categorized Homebrew bundle files (`ai.brew`, `cli.brew`, `devtools.brew`, and macOS-only `gui.brew`).
- `.chezmoiscripts/`: Scripts for installing packages and setting up the environment.
