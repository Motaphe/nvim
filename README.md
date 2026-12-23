# nvim

My Neovim config: [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) with Catppuccin, format on save, linting and a file tree.

Personal config, used every day on CachyOS with Neovim 0.13.0. No support promised.

![Neovim with the file tree on the left and a Python file with a completion menu open](assets/screenshot.png)

## What is mine and what is kickstart's

Kickstart is a starter config you are meant to copy and change. Most of `init.lua` is still its code and its comments. My part is about 170 changed lines, and I merge kickstart's updates by hand.

What I changed:

- Language servers for Python, TypeScript, HTML, CSS, Markdown, Bash and Lua.
- Format on save for Lua, Python, web files, JSON, YAML and shell. Markdown only gets formatted when I press `Space f`.
- Linters run on save and when leaving insert mode: ruff, eslint_d, shellcheck, markdownlint-cli2.
- Secret files (`.env`, `.pem`, `.key`, `.secrets/`) get no undo history, because Neovim's undo files are plain-text copies.
- Catppuccin Mocha with a transparent background, relative line numbers, Nerd Font icons.
- Gone: tokyonight, the debugger example and kickstart's own docs.

## Requirements

- Neovim 0.12 or newer (it uses the built-in plugin manager, `vim.pack`)
- `git`, `make`, `unzip`, `ripgrep`, `tree-sitter` (the CLI), `clang` or `gcc`, `node` with `npm`, `python3`
- `wl-clipboard` or `xclip` for the system clipboard, and a [Nerd Font](https://www.nerdfonts.com/)

## Install

This puts it beside your own config instead of replacing it:

```sh
git clone https://github.com/Motaphe/nvim.git ~/.config/nvim-motaphe
NVIM_APPNAME=nvim-motaphe nvim
```

The first start downloads 25 plugins at the versions in `nvim-pack-lock.json`, then the language servers and formatters. If it complains that `tree-sitter` is missing, wait until the installs finish and start it again.

To remove it:

```sh
rm -rf ~/.config/nvim-motaphe ~/.local/share/nvim-motaphe ~/.local/state/nvim-motaphe ~/.cache/nvim-motaphe
```

## Main keys

Leader is `Space`. Press it and wait, and which-key shows the rest.

| Key | Does |
|---|---|
| `Space s f` / `Space s g` | find files / search text |
| `Space Space` | switch buffer |
| `\` | file tree |
| `Space f` | format the file |
| `Space r` | save and run the current Python file |
| `g r d` / `g r r` / `g r n` | definition / references / rename |
| `] c` / `Space h s` | next git change / stage it |

## Plugins

- Search: telescope, fzf-native, ui-select
- Code: nvim-lspconfig, mason, blink.cmp, LuaSnip, conform, nvim-lint, nvim-treesitter
- Git: gitsigns
- Interface: catppuccin, which-key, neo-tree, mini.nvim, indent-blankline, todo-comments, fidget
- Editing: nvim-autopairs, guess-indent

## How the colours work

Catppuccin computes its highlights from a table of 26 colours when Neovim starts. `lua/custom/plugins/catppuccin.lua` swaps that table for `~/.config/themes/active/nvim-colors.lua`, a file my desktop theme script writes from the wallpaper. Without that file you get normal Mocha.

## Limits

- Only tested on Linux.
- Startup is not tuned: every plugin loads at start.
- `[[Name]]` in a comment points to my private notes.

## Credits and licence

Based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) by TJ DeVries and contributors. MIT, with kickstart's notice in [LICENSE.md](LICENSE.md). My changes are MIT too. Written with Claude Code; tested on my own hardware.
