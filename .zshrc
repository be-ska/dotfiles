# Run tmux at startup in ~/code
if [[ -z "$TMUX" ]]; then
    cd code
    tmux attach || tmux
fi

## zsh config
autoload -U compinit && compinit
eval "$(zoxide init zsh)"

# zsh git status
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' %F{blue}[%b]%f'
setopt PROMPT_SUBST
PROMPT='%F{green}%(3~|%2~|%~)%f${vcs_info_msg_0_} %F{yellow}%f '

# default editor
export EDITOR="nvim"

# zsh autocomplete (up and down arrows to scroll history)
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
bindkey "^[[A" history-beginning-search-backward
bindkey "^[[B" history-beginning-search-forward

# fzf shell integration (Ctrl-R history search, Ctrl-T files, Alt-C cd)
source <(fzf --zsh)

# homebrew local path
export PATH=/usr/local/bin:$PATH

# user local binaries
export PATH=$HOME/.local/bin:$PATH

# aliases
alias sitl='./Tools/autotest/sim_vehicle.py -v Copter --console --map --mavproxy-args "--load-module horizon,graph"'
alias me="MAVExplorer.py"
alias cd="z"
alias mp="python3 ~/code/util/serial-mavproxy.py"
alias crash="uv run --script ~/code/util/log-crash-detector.py"
alias di="say -v Alice"
alias ls="eza"
alias lsd="eza -l --sort date"
alias vi="nvim"
alias g="nvim +Git +only"
alias ur="uv run"
alias f="yazi"
alias ccc="claude"

# direnv
eval "$(direnv hook zsh)"

export STM32CubeMX_PATH=/Applications/STMicroelectronics/STM32CubeMX.app/Contents/Resources
