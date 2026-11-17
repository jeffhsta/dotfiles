# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh

ZSH_THEME="robbyrussell"
HYPHEN_INSENSITIVE="true"

plugins=(git docker docker-compose gpg-agent kubectl)
source $ZSH/oh-my-zsh.sh

# User configuration

export EDITOR="nvim"
export COLORTERM=truecolor
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# ASDF setup
export ASDF_DATA_DIR="$HOME/.asdf"
export PATH="$ASDF_DATA_DIR/shims:$PATH"
export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$HOME/.local/bin:$PATH"

eval "$(brew shellenv)"
source $ZSH/oh-my-zsh.sh
# append completions to fpath
fpath=(${ASDF_DATA_DIR:-$HOME/.asdf}/completions $fpath)
# initialise completions with ZSH's compinit
autoload -Uz compinit && compinit

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/jeff/Downloads/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/jeff/Downloads/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/jeff/Downloads/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/jeff/Downloads/google-cloud-sdk/completion.zsh.inc'; fi

# Secret environment variables
source ~/.secrets_env_vars

# Aliases
alias l="ls -la"
alias ssh-connections="sudo lsof -i -n | egrep '\<ssh\>'"
alias dup="docker compose up -d"
alias dps="docker ps"
alias dstop="docker compose stop"
alias ddown="docker compose down"
alias dkill="docker kill \`docker ps -q\`"
alias clear-branches="g branch -D \`git branch | grep -v master | grep -v main \`; git fetch -p"
alias prun="poetry run"
alias ldocker="lazydocker"
alias lgit="lazygit"

autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/terraform terraform

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/jeff/.lmstudio/bin"

