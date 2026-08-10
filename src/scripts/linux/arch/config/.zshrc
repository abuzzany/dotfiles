export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="cloud"

# Plugins
plugins=(git)

source $ZSH/oh-my-zsh.sh

# Aliases
alias 'cat'='bat'
alias 'gprom'='git pull --rebase origin main'
alias 'gcob'='git checkout -b'
alias 'gcom'='git checkout main'
alias 'ls'='eza --icons=always'
alias 'ls -al'='eza --icons=always -l'

# Starship
eval "$(starship init zsh)"
