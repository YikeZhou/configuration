# Quick Start

## Vim

1. `git clone` repo [Vundle](https://github.com/VundleVim/Vundle.vim#quick-start)
2. open vim and run `:PluginInstall`

## TMUX

Consult the [tpm](https://github.com/tmux-plugins/tpm) readme.

**Tip**: make symbolic link under `~`

## Shared Bash and Zsh aliases

Link the shared file and Markdown renderer from the repository root:

```shell
ln -s "$PWD/.bash_aliases" ~/.bash_aliases
mkdir -p ~/.local/bin
ln -s "$PWD/huh-md" ~/.local/bin/huh-md
```

Add this line to both `~/.zshrc` and `~/.bashrc` if not already present:

```shell
[ -r "$HOME/.bash_aliases" ] && . "$HOME/.bash_aliases"
```

For interactive Bash login shells, make sure the first readable file among
`~/.bash_profile`, `~/.bash_login`, and `~/.profile` loads `~/.bashrc`.
If it doesn't, add:

```shell
if [ -n "${BASH_VERSION:-}" ] && [ -r "$HOME/.bashrc" ]; then
    case $- in *i*) . "$HOME/.bashrc" ;; esac
fi
```

Keep aliases and functions in `.bash_aliases` compatible with both shells.

| Alias | Function | Example |
| --- | --- | --- |
| `huh` | Start a chat with history | `huh` |
| `huh "…"` | Answer once without saving the session | `huh "What is attention?"` |

For terminal Markdown, put `~/.local/bin` on `PATH`. `huh-md` uses Node.js and
Pi's managed installation under `~/.pi/agent/install`. `less -RFX` displays
short answers directly and pages long answers (Space, `b`, `/` to search,
`q` to quit without clearing the screen). Redirects and pipes keep the original
Markdown, e.g. `huh "What is attention?" > answer.md`.

## Git

Global `.gitignore` file:

```shell
git config --global core.excludesfile $(pwd)/global.gitignore
```

Git alias commands:

```shell
curl -O https://raw.githubusercontent.com/GitAlias/gitalias/main/gitalias.txt # optional
git config --global include.path $(pwd)/gitalias.txt
```