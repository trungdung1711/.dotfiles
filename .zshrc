# Auto-start tmux
# if [[ -z "$TMUX" && -o interactive ]]; then
#     exec tmux
# fi

# History configuration
HISTFILE=~/.histfile
HISTSIZE=20000
SAVEHIST=20000

setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS

# Aliases
alias ff="fastfetch"
alias mk="make"
alias code="zeditor"
alias tmh="tmux new-session -s home"
alias tmc="tmux new-session -s company"
alias lg="lazygit"
alias ld="lazydocker"
alias rm='trash-put'
alias rmdir='trash-put'
# alias rm='rm -i'

# Completion
# autoload -Uz compinit
# zstyle :compinstall filename "$HOME/.zshrc"
# compinit
# zstyle ':completion:*' menu select

# XDG directories
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# PATH
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/scripts:$PATH"

# Android SDK
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export PATH="$ANDROID_HOME/platform-tools:$PATH"
export PATH="$ANDROID_HOME/emulator:$PATH"
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"

# Bazel
export BAZEL_ROOT="$HOME/emu-workspace/"

# Java
export JAVA_HOME="/usr/lib/jvm/default"
export PATH="$JAVA_HOME/bin:$PATH"

# Custom binaries
export PATH="$HOME/mybin:$PATH"

# Editor
export EDITOR=nvim
export VISUAL=nvim

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# deepseek harness from the repo
export PATH="$PATH:/home/zun/fpt_2026_09_23/aaos-navigation-harness/deepseek-harness/apps/desktop-host/node_modules/.bin"

# Zinit installation
if [[ ! -f "$HOME/.local/share/zinit/zinit.git/zinit.zsh" ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"

    command mkdir -p "$HOME/.local/share/zinit"
    command chmod g-rwX "$HOME/.local/share/zinit"

    command git clone https://github.com/zdharma-continuum/zinit \
        "$HOME/.local/share/zinit/zinit.git" &&
        print -P "%F{33} %F{34}Installation successful.%f%b" ||
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"

autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Plugins
# Autosuggestions
zinit light zsh-users/zsh-autosuggestions

# Syntax highlighting
zinit light zsh-users/zsh-syntax-highlighting

# Extra completions
zinit light zsh-users/zsh-completions

# Command suggestions
zinit light MichaelAquilina/zsh-you-should-use

# Add sudo to previous command
# zinit snippet OMZ::plugins/sudo/sudo.plugin.zsh

function zvm_after_init() {
    bindkey -M viins '^R' fzf-history-widget
    bindkey -M emacs '^R' fzf-history-widget
}

function zvm_after_lazy_keybindings() {
    bindkey -M viins '^R' fzf-history-widget
}

ZVM_VI_SURROUND_BINDKEY=classic
ZVM_VI_EDITOR=nvim
ZVM_SYSTEM_CLIPBOARD_ENABLED=true
ZVM_LINE_INIT_MODE=$ZVM_MODE_INSERT
ZVM_SYSTEM_CLIPBOARD_ENABLED=true
ZVM_VI_INSERT_ESCAPE_BINDKEY=jj

# Vim mode
zinit ice depth=1
zinit light jeffreytse/zsh-vi-mode

# FZF tab completion
zinit light Aloxaf/fzf-tab

# Git plugin
zinit snippet OMZL::git.zsh
zinit snippet OMZ::plugins/git/git.plugin.zsh

# Command not found
zinit snippet OMZP::command-not-found

# History substring search
# zinit load zsh-users/zsh-history-substring-search
# zinit ice wait atload'_history_substring_search_config'

# Zinit annexes
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

# Local environment
[[ -f "$HOME/.local/bin/env" ]] && source "$HOME/.local/bin/env"

# FZF
[[ -f "$(command -v fzf)" ]] && source <(fzf --zsh)

# Conda initialization
__conda_setup="$('/opt/miniconda3/bin/conda' 'shell.zsh' 'hook' 2>/dev/null)"

if [[ $? -eq 0 ]]; then
    eval "$__conda_setup"
elif [[ -f "/opt/miniconda3/etc/profile.d/conda.sh" ]]; then
    source "/opt/miniconda3/etc/profile.d/conda.sh"
else
    export PATH="/opt/miniconda3/bin:$PATH"
fi

unset __conda_setup

# Zoxide
eval "$(zoxide init zsh --cmd cd)"

# Starship prompt
eval "$(starship init zsh)"

# Direnv
eval "$(direnv hook zsh)"

# Bun completions
[[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"
