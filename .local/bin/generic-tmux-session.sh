#!/bin/bash

# Define the session name and directories
SESSION_NAME="Tmux_Session"

#Scripts
HAS_TARGET_SESSION="/home/$USER/.local/bin/check-session-exists.sh"

# Check if the session already exists 
"$HAS_TARGET_SESSION" "$SESSION_NAME"
SESSION_EXISTS=$?

if [ $SESSION_EXISTS -eq 0 ]; then
  # Session exists, attach to it
  echo "attaching to existing session"
  tmux attach-session -t $SESSION_NAME
else
  echo "creating new tmux session"
    # Start a new tmux session
    tmux new-session -d -s $SESSION_NAME 

    # edit
    tmux new-window -t $SESSION_NAME -n run
    tmux send-keys -t $SESSION_NAME:2 "ls -la" C-m

    # content
    tmux new-window -t $SESSION_NAME -n other

    # code
    tmux send-keys -t $SESSION_NAME:1 "nvim" C-m


    # Attach to the session
    tmux attach-session -t $SESSION_NAME
fi
