#!/bin/bash
set -eu

mapfile -t IMAGES < <(docker images --format '{{.Repository}}:{{.Tag}}')

for IMAGE in "${IMAGES[@]}"; do
    printf 'Delete: %s\n' "${IMAGE}";

    USER_INPUT=""
    while [[ "$USER_INPUT" != "y" && "$USER_INPUT" != "n" ]]; do

        USER_INPUT="";
        read -e -p "[y/n]:" USER_INPUT;
    done;

    if [[ "$USER_INPUT" == "Y" || "$USER_INPUT" == "y" ]]; then
        echo "$IMAGE";
        docker rmi "$IMAGE";
        echo "";
    fi;
done
