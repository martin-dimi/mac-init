source $ZDOTDIR/paths.sh
[ -f $ZDOTDIR/secrets.sh ] && source $ZDOTDIR/secrets.sh
[ -f $ZDOTDIR/humanoid.sh ] && source $ZDOTDIR/humanoid.sh
[ -f $ZDOTDIR/olympus.sh ] && source $ZDOTDIR/olympus.sh

export EDITOR='nvim'
bindkey -e # before the plugins, they bind keys too

# Zinit
ZINIT_HOME="$HOME/.local/share/zinit/zinit.git"
[ -d $ZINIT_HOME ] || git clone https://github.com/zdharma-continuum/zinit $ZINIT_HOME
source $ZINIT_HOME/zinit.zsh

# Completion
zinit light zsh-users/zsh-completions
autoload -U compinit && compinit
zinit cdreplay -q
[ -s $BUN/_bun ] && source $BUN/_bun
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# fzf
eval "$(fzf --zsh)"
export FZF_DEFAULT_COMMAND='fd --hidden --strip-cwd-prefix -E .git -E "{*.ttf,*.png}"'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_DEFAULT_OPTS='--height 50% --layout=default --border --color=hl:#2dd4bf'

# Plugins. fzf-tab goes after compinit and before the other two
zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting

# Loading nvm is slow, so wait until it's used and put the default node on the PATH
export NVM_LAZY_LOAD=true NVM_NO_USE=true
() { (( $# )) && path=($1 $path) } ~/.nvm/versions/node/v$(cat ~/.nvm/alias/default 2>/dev/null)*/bin(NnOn)
export NVM_COMPLETION=true
export NVM_SYMLINK_CURRENT="true"
zinit wait lucid light-mode for lukechilds/zsh-nvm

# History
HISTSIZE=5000
# Linux VMs mount this repo; keep their history separate from the Mac's
[[ $OSTYPE == darwin* ]] && HISTFILE=$ZDOTDIR/.zsh_history || HISTFILE=$HOME/.zsh_history
SAVEHIST=$HISTSIZE
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups
bindkey '^n' history-search-backward
bindkey '^p' history-search-forward

source $ZDOTDIR/aliases.sh
[ -f ${ZDOTDIR:A:h}/claude/env.sh ] && source ${ZDOTDIR:A:h}/claude/env.sh

eval "$(starship init zsh)"
eval "$(zoxide init --cmd cd zsh)"
