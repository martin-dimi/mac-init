#!/usr/bin/env bash
# Symlinks this repo into ~/.config and installs deps. Safe to re-run.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$HOME/.config"
mkdir -p "$CONFIG"

link() { # link <src, absolute or repo-relative> <dest>
  local src="$1" dest="$2"
  [[ "$src" == /* ]] || src="$REPO/$src"
  if [[ "$src" == "$dest" || ( -L "$dest" && "$(readlink "$dest")" == "$src" ) ]]; then
    echo "ok      $dest"; return
  fi
  if [[ -e "$dest" || -L "$dest" ]]; then
    mv "$dest" "$dest.bak.$(date +%s)"
    echo "backup  $dest"
  fi
  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "link    $dest -> $src"
}

# Homebrew
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle --file="$REPO/Brewfile"

# Rust toolchain (+ rust-analyzer for nvim, matched to the toolchain)
"$(brew --prefix rustup)/bin/rustup" toolchain install stable -c rust-analyzer -c rust-src

# Python LSP for nvim
uv tool install ty

# ~/.config links
for d in nvim rex zsh git opencode claude; do link "$d" "$CONFIG/$d"; done
link aerospace/aerospace.toml "$CONFIG/aerospace/aerospace.toml"
link starship.toml            "$CONFIG/starship.toml"
link cheat.md                 "$CONFIG/cheat.md"

# zsh reads its config from ~/.config/zsh
if ! grep -qs ZDOTDIR "$HOME/.zshenv"; then
  echo 'export ZDOTDIR="$HOME/.config/zsh"' >> "$HOME/.zshenv"
  echo "wrote   ~/.zshenv"
fi

# Claude Code: my config lives here, machine state (sessions, memory, auth) stays in ~/.claude
link claude/settings.json "$HOME/.claude/settings.json"

# Agent instructions, context and skills are in a separate private repo, cloned next to this one
AGENTS="$(dirname "$REPO")/agents"
if [[ -x "$AGENTS/link.sh" ]]; then link "$AGENTS" "$CONFIG/agents"; fi
if [[ -x "$HOME/.config/agents/link.sh" ]]; then "$HOME/.config/agents/link.sh"; fi

# secrets (gitignored)
[[ -f "$REPO/zsh/secrets.sh" ]] || cp "$REPO/zsh/secrets.template.sh" "$REPO/zsh/secrets.sh"

echo "Done. Install Rex (https://www.superlogical.com/rex/docs/installation) and open it. Fill in ~/.config/zsh/secrets.sh, then launch nvim once to bootstrap plugins. Run hex (pi) and /login, it installs its extensions on first start."
