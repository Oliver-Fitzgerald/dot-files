#!/bin/bash
# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples


# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

############################################
#  Pre-Start 
############################################

# Kiro CLI pre block. Keep at the top of this file.
[[ -f "${HOME}/.local/share/kiro-cli/shell/bashrc.pre.bash" ]] && builtin source "${HOME}/.local/share/kiro-cli/shell/bashrc.pre.bash"


# WSL EVNIORNMENT VARRIABNLES FOR DISPLAY SERVER
export DISPLAY=:0
export WAYLAND_DISPLAY=wayland-0
export XDG_RUNTIME_DIR=/mnt/wslg/runtime-dir


# Kiro CLI post block. Keep at the bottom of this file.
export VISUAL=/usr/bin/nvim
[[ -f "${HOME}/.local/share/kiro-cli/shell/bashrc.post.bash" ]] && builtin source "${HOME}/.local/share/kiro-cli/shell/bashrc.post.bash"


# Scripts to be executed on session startup
startup() {
    history -c;
    rm /home/$USER/.history
    touch /home/$USER/.history
    . /home/ollie/projects/personal/navigation/src/main/resources/recent_stops_initialize.sh
}
startup

############################################
#  Miscellaneous 
############################################

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# colored GC
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

# Alias definitions.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f /home/$USER/.bash_aliases ]; then
    . /home/$USER/.bash_aliases
fi


# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

############################################
#  Alias Function Definitions
############################################

upload() { 
    curl -X POST -F "file=@$1"  https://ci-portal.seli.wh.rnd.internal.ericsson.com/dmt/uploadSnapshot/ -o /dev/shm/temp_response.html && \
    grep -oP 'File uploaded Successfully - Link: <a href="\K[^"]+' /dev/shm/temp_response.html && \
    rm -f /dev/shm/temp_response.html;
}

ksn() {
    kubectl config set-context --current --namespace="$1";
}

############################################
#  History Command  Configuration
############################################

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# embeds any new lines present in command to retain formatting 
shopt -s cmdhist lithist

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

############################################
#  Temporary
############################################
rm -r /home/ollie/Downloads >/dev/null 2>/dev/null # Temporary fix
rm -r /home/ollie/Documents >/dev/null 2>/dev/null # Temporary fix

############################################
#  PS1 Configuration
############################################

# Display git branch on PS1
parse_git_branch() {

    # if we're in a git repository (bare or non-bare)
    if git rev-parse --git-dir > /dev/null 2>&1; then

        # Ordinary Repo / Worktree
        if [[ $(git rev-parse --is-inside-git-dir 2>/dev/null) == "true" ]]; then
            echo "(bare root)";

        elif [[ $(basename $(git rev-parse --git-dir 2>/dev/null)) != ".git" ]]; then
            local repo=$(basename $(git rev-parse --git-common-dir));
            local branch=$(git branch --show-current);

            echo "("$repo"/"$branch")";

        else
            local repo=$(basename $(git rev-parse --show-toplevel));
            local branch=$(git branch --show-current);

            echo "("$repo"/"$branch")";

        fi
    fi
}

# Display the active python virtual environment name on PS1,
# falling back to the current shell binary (e.g. /bin/bash) when
# no virtual environment is active. PS1_VENV_NAME is set by psrc()
# in ~/.bash_aliases.
parse_venv_or_shell() {

    if [ -n "$VIRTUAL_ENV" ]; then
        echo "[$(basename $VIRTUAL_ENV)]";
    elif [ $(pyenv local 2>/dev/null) ]; then
        echo "[pyenv $(pyenv local)]"
    else
        echo "[.bashrc]";
    fi
}

# set variable identifying the chroot you work in (used in the prompt below) PS1
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]: \[\033[01;34m\]\W\[\033[00m\]\[\033[33m\] $(parse_git_branch)\[\033[00m\]\n\[\033[36m\]$(parse_venv_or_shell)\[\033[00m\] \$ '

############################################
#  Setting Path & Environment Variables
############################################

export PATH=""

# Prepend a directory to PATH only if it isn't already present.
path_prepend() {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="$1:$PATH" ;;
    esac
}

path_prepend "/bin"
path_prepend "/usr/bin"
path_prepend "/bin/lesspipe"
path_prepend "/usr/bin/lesspipe"
path_prepend "/bin/dircolors"
path_prepend "/usr/bin/dircolors"
path_prepend "/home/efitoli/.local/bin"
# path_prepend "/home/ollie/applications/obsidian/obsidian"
path_prepend "/usr/lib/jvm/java-21-openjdk/bin"
path_prepend "${GOPATH:-$HOME/go}/bin"
path_prepend "/home/ollie/applications/bob/"
path_prepend "/usr/local/bin/yq"
path_prepend "$HOME/.local/bin"
path_prepend "$HOME/.pyenv/shims"
export PATH
unset -f path_prepend

export KUBECTL_EXTERNAL_DIFF="kubectl-diff-fancy"

# Disable pythons virtual enviornment activate script editing o
# the prompt i.e PS1
export VIRTUAL_ENV_DISABLE_PROMPT=1
export VIRTUAL_ENV=""

# Credentials
export ARM_USER="efitoli"
if [ -f "$HOME/.env.secrets" ]; then
    source "$HOME/.env.secrets"
fi

for file in $HOME/.env/*; do
    if [[ -f $file ]]; then
        source "$file";
    else
        echo "not a file: $file";
    fi
done


############################################
#  Post Start Batch Jobs 
############################################

# Scripts to be executed on session completion
cleanup() {
    history -a /home/$USER/.history;
    /home/ollie/projects/personal/navigation/build/recent-stops;
}
trap cleanup EXIT
. "/home/ollie/.deno/env"
