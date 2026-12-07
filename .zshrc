#######################################
########### HISTORY CONFIGS ###########
#######################################
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=$HOME/.zsh_history
HISTORY_IGNORE="(ls *|cd *|pwd|exit|date *|* --help|ll *|lla *)"
setopt histignorealldups sharehistory
setopt appendhistory
setopt hist_ignore_dups
setopt hist_ignore_space

#######################################
############ ZSH CONFIGS ##############
#######################################
bindkey '^R' history-incremental-search-backward
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey "^[[A" up-line-or-beginning-search   # Up arrow
bindkey "^[[B" down-line-or-beginning-search # Down arrow

#######################################
############### PLUGINGS ##############
#######################################
fpath+=(~/.zsh/completions)
autoload -U compinit && compinit

command -v stern &> /dev/null && source <(stern --completion=zsh)
#######################################
################ COMMON ###############
#######################################
export LANG=en_US.UTF-8
export PYTHONSTARTUP=$HOME/.pythonrc

#######################################
############## ALIASES ################
#######################################
alias config='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
alias k='kubectl'
alias d='podman'
alias cdtmp='cd `mktemp -d`'
alias g='git'

#######################################
############## FUNCTIONS ##############
#######################################
function clone () {
    clone_path=$(echo $1 | sed -e 's/^git:\/\///' -e 's/^https\?:\/\///' -e 's/:/\//g' -e 's/\.git$//' -e 's/^git@//')
    clone_path="$HOME/Work/${clone_path}"
    mkdir -p $clone_path
    git clone $1 $clone_path
    cd $clone_path
}

gc() {
    local default current branch

    default=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null)
    default=${default#origin/}

    current=$(git branch --show-current)

    git branch --merged --format='%(refname:short)' |
    while IFS= read -r branch; do
        case "$branch" in
            ""|"$current"|"$default")
                continue
                ;;
        esac

        if ! git log "$branch" --not origin/HEAD --oneline | grep -q .; then
            git branch -d "$branch"
        fi
    done
}

# Source local zshrc
[ -f $HOME/.local.zshrc ] && source $HOME/.local.zshrc

HOMEBREW_PREFIX=$(brew --prefix)
for d in ${HOMEBREW_PREFIX}/opt/*/libexec/gnubin; do
    export PATH=$d:$PATH
done

eval "$(starship init zsh)"

