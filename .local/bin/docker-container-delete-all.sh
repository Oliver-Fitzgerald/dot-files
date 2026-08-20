#!/bin/bash

# Colors
BOLD='\033[1m'
DIM='\033[2m'
RED='\033[31m'
GREEN='\033[32m'
YELLOW='\033[33m'
CYAN='\033[36m'
RESET='\033[0m'

mapfile -t CONTAINERS < <(docker ps -a --format '{{.ID}} {{.Names}}')

TOTAL=${#CONTAINERS[@]}
STOPPED=0
REMOVED=0
FAILED=0

if [[ "$TOTAL" -eq 0 ]]; then
    printf '%bNo containers found. Nothing to do.%b\n' "${DIM}" "${RESET}"
    return 0
fi

printf '%b%bDocker Container Cleanup %b\n' "${BOLD}" "${CYAN}" "${RESET}"
printf '%bFound %d container(s)%b\n\n' "${DIM}" "${TOTAL}" "${RESET}"

for i in "${!CONTAINERS[@]}"; do
    ENTRY="${CONTAINERS[$i]}"
    ID="${ENTRY%% *}"
    NAME="${ENTRY#* }"
    INDEX=$((i + 1))

    printf '%b[%d/%d]%b %b%s%b\n' "${DIM}" "${INDEX}" "${TOTAL}" "${RESET}" "${BOLD}" "${NAME}" "${RESET}"

    if docker kill "$ID" > /dev/null 2>&1; then
        printf '  %b✔ stopped%b\n' "${GREEN}" "${RESET}"
        STOPPED=$((STOPPED + 1))
    else
        printf '  %balready stopped%b\n' "${DIM}" "${RESET}"
    fi

    if docker rm "$ID" > /dev/null 2>&1; then
        printf '  %b✔ removed%b\n\n' "${GREEN}" "${RESET}"
        REMOVED=$((REMOVED + 1))
    else
        printf '  %b✘ failed to remove%b\n\n' "${RED}" "${RESET}"
        FAILED=$((FAILED + 1))
    fi
done

printf '%b%bSummary:%b %b%d removed%b, %b%d stopped%b, %b%d failed%b\n' \
    "${BOLD}" "${CYAN}" "${RESET}" \
    "${GREEN}" "${REMOVED}" "${RESET}" \
    "${YELLOW}" "${STOPPED}" "${RESET}" \
    "${RED}" "${FAILED}" "${RESET}"

printf '\n%bCurrent container list:%b\n' "${DIM}" "${RESET}"
docker ps -a
