# Basic stff
source ~/.config/zsh/.zprofile #.zshenv stuff
export TERM="xterm-256color"
export HISTFILE=~/.config/zsh/.zsh_history

export EDITOR='nvim'
export TERMINAL='foot'
export BROWSER='firefox'
export MANPAGER='nvim +Man!'
export GTK_THEME=Breeze-Dark

# Start or attach to tmux automatically with loading tty but not terminal inside of WM (writerdeck stuffs)
if [ -z "$TMUX" ] && [ "$(loginctl show-session "$XDG_SESSION_ID" -p Type --value)" = "tty" ]; then
    exec tmux new -A -s main
fi

# Basic zsh settings
PATH=$PATH:$HOME/.scripts #making my scripts run without typing the whole path
PATH=$PATH:/home/makc/.cargo/bin

bindkey -v # vi-mode
autoload -Uz compinit && compinit #need the next two lines for case insensitive tab completion
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}'

# Prompt Settings
declare -a PROMPTS
PROMPTS=(
    "Σ"
    "ς"
    "Ε"
    "ε"
    "Ρ"
    "ρ"
    "Τ"
    "τ"
    "Υ"
    "υ"
    "Θ"
    "θ"
    "Ι"
    "ι"
    "Ο"
    "ο"
    "Π"
    "π"
    "Α"
    "α"
    "Σ"
    "σ"
    "Δ"
    "δ"
    "Φ"
    "φ"
    "Γ"
    "γ"
    "Η"
    "η"
    "Ξ"
    "ξ"
    "Κ"
    "κ"
    "Λ"
    "λ"
    "Ζ"
    "ζ"
    "Χ"
    "χ"
    "Ψ"
    "ψ"
    "Ω"
    "ω"
    "Β"
    "β"
    "Ν"
    "ν"
    "Μ"
    "μ" 
)
RANDOM=$$$(date +%s)
ignition=${PROMPTS[$RANDOM % ${#RANDOM[*]}+1]}
PROMPT='%F{yellow}%1~%f %F{green}$ignition%f '

## Git Settings
autoload -Uz vcs_info
precmd_vcs_info() { vcs_info }
precmd_functions+=( precmd_vcs_info )
setopt prompt_subst
RPROMPT=\$vcs_info_msg_0_
zstyle ':vcs_info:git:*' formats '%F{yellow}(%b)%r%f'
zstyle ':vcs_info:*' enable git

# Aliases
## App launchers
alias ls='lsd'
alias cat='bat'
alias fetch='clear; neofetch && fortune ~/.scripts/quotes/quotes'

## Terminal maintenance
alias todo="clear; echo -e '\033[1mTo-do\033[0m'; echo '--------------'; bat -p -n --color never ~/Documents/writing/notes/todo.md"
alias todoe='nvim ~/Documents/writing/notes/todo.md'
alias reset='clear; source ~/.config/zsh/.zshrc'
