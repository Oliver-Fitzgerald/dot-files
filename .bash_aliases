############################################
#  Aliases
############################################

# Application & Utility Aliases
alias obsidian="./obsidian >/dev/null 2>/dev/null &"
alias navigate='/home/ollie/projects/personal/navigate/build/navigate && source /home/ollie/projects/personal/navigate/src/navigate_cmd.sh'
# General Aliases
alias home="cd ~/projects/training_program/k8_developers"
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
alias python='python3'
# Docker Scripts
alias dbr='source ~/.local/bin/docker-build-run.sh'
alias ddl='source ~/.local/bin/docker-delete-last.sh'
alias dda='source ~/.local/bin/docker-delete-all.sh'
alias ddii='source ~/.local/bin/docker-delete-images-interactive.sh'
# Docker Aliases
alias drmi="docker rmi"
alias di="docker images"
alias dp="docker ps"
alias dr="docker run"
alias db="docker build"
alias dcub="docker compose down;docker compose up -d --build;watch docker compose ps"
alias dcu="docker compose down;docker compose up -d;watch docker compose ps"
# list Aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi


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

    if [ -d ".venv" ]; then
        source .venv/bin/activate
    elif [ -d "venv" ]; then
        source venv/bin/activate
    else
        echo "No virtual enviorment in current directory"
    fi
}

