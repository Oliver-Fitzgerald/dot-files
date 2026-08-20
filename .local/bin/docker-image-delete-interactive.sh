#!/bin/bash
set -eu

# Colors
BOLD='\033[1m'
DIM='\033[2m'
RED='\033[31m'
GREEN='\033[32m'
YELLOW='\033[33m'
CYAN='\033[36m'
RESET='\033[0m'

mapfile -t IMAGES < <(docker images --format '{{.Repository}}:{{.Tag}}')

TOTAL=${#IMAGES[@]}
DELETED=0
KEPT=0

if [[ "$TOTAL" -eq 0 ]]; then
    printf '%bNo docker images found.%b\n' "${DIM}" "${RESET}"
    exit 0
fi

printf '%b%b Docker Image Cleanup %b\n' "${BOLD}" "${CYAN}" "${RESET}"
printf '%bFound %d image(s)%b\n\n' "${DIM}" "${TOTAL}" "${RESET}"

for i in "${!IMAGES[@]}"; do
    IMAGE="${IMAGES[$i]}"
    INDEX=$((i + 1))

    printf '%b[%d/%d]%b %b%s%b\n' "${DIM}" "${INDEX}" "${TOTAL}" "${RESET}" "${BOLD}" "${IMAGE}" "${RESET}"

    USER_INPUT=""
    while [[ "$USER_INPUT" != "y" && "$USER_INPUT" != "n" ]]; do
        USER_INPUT=""
        read -e -p "$(printf '  Delete this image? %b[y/n]%b: ' "${YELLOW}" "${RESET}")" USER_INPUT
        USER_INPUT="${USER_INPUT,,}"
    done

    if [[ "$USER_INPUT" == "y" ]]; then
        if docker rmi "$IMAGE" > /dev/null 2>&1; then
            printf '  %b✔ deleted%b\n\n' "${GREEN}" "${RESET}"
            DELETED=$((DELETED + 1))
        else
            printf '  %b✘ failed to delete (in use or missing dependents)%b\n\n' "${RED}" "${RESET}"
        fi
    else
        printf '  %bkept%b\n\n' "${DIM}" "${RESET}"
        KEPT=$((KEPT + 1))
    fi
done

printf '%b%bSummary:%b %b%d deleted%b, %b%d kept%b\n' "${BOLD}" "${CYAN}" "${RESET}" "${GREEN}" "${DELETED}" "${RESET}" "${DIM}" "${KEPT}" "${RESET}"
