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
# JJJJ
# fnm
FNM_PATH="/home/ollie/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "`fnm env`"
fi


# nvm configuration
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# WSL EVNIORNMENT VARRIABNLES FOR DISPLAY SERVER
export DISPLAY=:0
export WAYLAND_DISPLAY=wayland-0
export XDG_RUNTIME_DIR=/mnt/wslg/runtime-dir


# Kiro CLI post block. Keep at the bottom of this file.
export VISUAL=/usr/bin/nvim
[[ -f "${HOME}/.local/share/kiro-cli/shell/bashrc.post.bash" ]] && builtin source "${HOME}/.local/share/kiro-cli/shell/bashrc.post.bash"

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
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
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
#  History Command  Configuration
############################################

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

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
# set variable identifying the chroot you work in (used in the prompt below) PS1
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]: \[\033[01;34m\]\W\[\033[00m\]\[\033[33m\] $(parse_git_branch)\[\033[00m\]\n\$ '

############################################
#  Batch Jobs 
############################################

# Scripts to be executed on session completion
cleanup() {
    /home/ollie/projects/personal/navigation/src/main/resources/recent-stops.sh
}
trap cleanup EXIT

############################################
#  Path 
############################################

export PATH=$PATH:/bin:/usr/bin:/bin/lesspipe:/usr/bin/lesspipe:/bin/dircolors:/usr/bin/dircolors:/home/efitoli/.local/bin:/home/ollie/applications/obsidian/obsidian
export PATH="$HOME/.local/bin:$PATH"
export PATH="/usr/lib/jvm/java-21-openjdk/bin:$PATH"
