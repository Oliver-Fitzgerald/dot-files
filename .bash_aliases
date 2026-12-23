###########################################0
#  Simple Aliases
############################################

# Application & Utility Aliases
alias navigate='/home/ollie/projects/personal/navigate/build/navigate && source /home/ollie/projects/personal/navigate/src/navigate_cmd.sh'
alias kiro='kiro-cli'
alias vim='nvim'
# General Aliases
alias home="cd /home/$USER"
alias windows="cd /mnt/c/Users/"
# Git Aliases
alias gs="git status"
alias ga="git add"
alias gap="git add --patch"
alias gc="git commit --template=/home/ollie/.config/git/template"
alias gdiff="git difftool -y"
alias gl="git log --graph --abbrev-commit --decorate --pretty=format:\"%C(yellow)%h%Creset %C(auto)%d%Creset %ad - %C(cyan)%an%Creset: %s\" --stat --date=short"
# Tmux Aliases
alias tname="tmux rename-window"
alias tmuxa='tmux attach -t 0'
# Python Aliases
# Disabled: forces python3 and bypasses pyenv shims/.python-version resolution.
# alias python='python3'
# Docker Scripts
alias dbr='source /home/$USER/.local/bin/docker-build-run.sh'
alias ddl='source /home/$USER/.local/bin/docker-delete-last.sh'
alias dda='source /home/$USER/.local/bin/docker-delete-all.sh'
alias ddii='source /home/$USER/.local/bin/docker-delete-images-interactive.sh'
# Docker Aliases
alias drmi="docker rmi"
alias di="docker images"
alias dp="docker ps"
alias dr="docker run"
alias db="docker build"
alias drb="docker run -it --entrypoint /bin/bash"
alias dcrb="docker compose down;docker compose up -d --build;watch docker compose ps"
alias dcu="docker compose down;docker compose up -d;watch docker compose ps"
# Kubernetes Aliases
alias kg="kubectl get"
alias ke="kubectl exec"
alias kl="kubectl logs"
# less Alias
alias less="less -R"
# list Aliases
alias sl='sl -aew'
alias ll='ls -alF --color=always'
alias la='ls -A --color=always'
alias l='ls -CF --color=always'
# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r /home/$USER/.dircolors && eval "$(dircolors -b /home/$USER/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=always'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=always'
    alias fgrep='fgrep --color=always'
    alias egrep='egrep --color=always'
fi

###########################################0
#  Complex Aliases
############################################

# Alias for moving files/directories to rubbish instead of deleting
rm() {

    # Check if Trash directory exists; create it if it doesn't
    RUBISH_DIR="/home/ollie/.rubbish"
    mkdir -p "$RUBISH_DIR"

    # Loop through all arguments passed to rm (files and directories)
    for file in "$@"; do
        if [ -e "$file" ]; then
            # Get the basename of the file and timestamp to avoid overwrites
            filename=$(basename "$file")
            timestamp=$(date +"%Y%m%d%H%M%S")
            mv "$file" "$RUBISH_DIR/${filename}_$timestamp"
            echo "Moved $file to $RUBISH_DIR/${filename}_$timestamp"
        else
            echo "rm: cannot remove '$file': No such file or directory"
        fi
    done
}


#  Alias for docker exec
dexec() {
    docker exec -it $LAST_DOCKER_IMAGE bash
}


# Alias for sourcing python environment
psrc() {

    # Check for python environment
    VIRTUAL_ENVIRONMENT_PATH=$(find . -maxdepth 3 -type f -path ./*/bin/activate)

    # if python environment active
    if [ -n "$VIRTUAL_ENV" ]; then
        deactivate

    # else if python virtual environment present but not active
    elif [ -n $VIRTUAL_ENVIRONMENT_PATH ]; then
        source $VIRTUAL_ENVIRONMENT_PATH
    fi
}

