# Murcklack's Neovim config

A [LazyVim](https://github.com/LazyVim/LazyVim)-based Neovim configuration
with cross-platform glue for tmux, SSH, and Wayland, Python/Jupyter tooling,
and a transparent UI.

![preview](./screenshot.png)

## Features

- LazyVim core, with extras enabled: `neo-tree`, `clangd`, `cmake`, `git`,
  `markdown`, `python`, `rust`, `typst`, `yaml`.
- **Python + Jupyter**: `ruff` as LSP and formatter for `python`/`ipynb`,
  `pyright` for type checking (with `ruff` handling imports),
  [`ipynb.nvim`](https://github.com/ajbucci/ipynb.nvim) for `.ipynb` cells
  under `<leader>k`.
- **Transparent UI**: invisible backgrounds for the editor, floats, status
  line, neo-tree, telescope and notify.
- **Portable clipboard provider**: integrates Wayland (`wl-copy`/`wl-paste`),
  tmux, SSH and Herdr without blocking paste with OSC 52 read queries.
  Self-disables where the host has no relevant integration.
- One-shot theme hot-reload and LazyVim news alerts disabled.
- Disabled scroll animations in `snacks` for a snappier feel.

## Platform notes

- **Linux / Omarchy** (primary host): full feature set. `wl-copy`/`wl-paste`
  recommended for Wayland; tmux and SSH sessions integrate automatically.
- **Windows**: clipboard provider no-ops unless you launch Neovim inside
  tmux/SSH from PowerShell or Windows Terminal — then the tmux path activates
  the same way it does on Linux. All other features (themes, transparency,
  neo-tree, LSP, ipynb) work as usual.
- **macOS**: tmux integration works; Wayland paths skip automatically.

## Requirements

- Neovim **≥ 0.9**
- Git
- A C compiler (`gcc`/`clang`) and `make` for treesitter
- `unzip`, `curl`
- `ripgrep` and `fd` for telescope/fzf pickers
- A Nerd Font (e.g. JetBrains Mono Nerd Font) for icons in neo-tree/lualine

### Linux (Arch / Omarchy)

```sh
sudo pacman -S neovim git ripgrep fd gcc make unzip curl
```

### macOS

```sh
brew install neovim ripgrep fd make unzip curl
```

### Windows (winget)

```powershell
winget install Neovim.Neovim BurntSushi.ripgrep sharkdp.fd
```

## Install — two commands

### Unix (bash / zsh)

```sh
mv ~/.config/nvim ~/.config/nvim.bak
git clone https://github.com/Murcklack/nvim ~/.config/nvim
```

### Windows (PowerShell)

```powershell
Move-Item $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.bak -ErrorAction SilentlyContinue
git clone https://github.com/Murcklack/nvim $env:LOCALAPPDATA\nvim
```

Open `nvim` afterwards — first launch will pull plugins via `lazy.nvim`.

> On Omarchy/Linux, the `$XDG_CONFIG_HOME` value is `$HOME/.config`. On other
> distros it may differ; substitute your actual Neovim config directory in
> the commands above.

## Updating

```sh
cd ~/.config/nvim
# In nvim:
:Lazy update
git add -A
git commit -m "chore: bump plugins"
git push
```

## Notes on locked plugin versions

`lazy-lock.json` is committed so clones get the same set of plugin versions
as the upstream tested with. Update it with `:Lazy update` and commit the
changes alongside any plugin tweaks in `lua/plugins/`.

## Notes on Omarchy runtime symlink

When this config is used inside [Omarchy](https://omarchy.org/), a
`lua/plugins/theme.lua` symlink is created at runtime, pointing at
`~/.local/state/omarchy/current/theme/neovim.lua`. That symlink rewrites on
every theme change to drive the hot-reload in `omarchy-theme-hotreload`. It
is ignored from the repository on purpose — outside Omarchy, simply delete
the symlink or leave it untouched (lazy will not load it).

## License

MIT — see [LICENSE](./LICENSE).
