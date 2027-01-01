#!/bin/bash

BACKENDS=(
    "web-1:10.0.10.74"
    "web-2:10.0.10.83"
    "web-3:10.0.10.47"
)

LOG_FILE="$HOME/backend-health.log"

while true; do
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

    for BACKEND in "${BACKENDS[@]}"; do
        NAME="${BACKEND%%:*}"
        IP="${BACKEND##*:}"

        STATUS=$(curl -sS --connect-timeout 3 --max-time 5 \
            -o /dev/null -w "%{http_code}" \
            "http://$IP/" 2>/dev/null)

        if [[ "$STATUS" == "200" ]]; then
            echo "[$TIMESTAMP] OK $NAME ($IP) HTTP $STATUS" | tee -a "$LOG_FILE"
        else
            echo "[$TIMESTAMP] ALERT $NAME ($IP) FAILED HTTP ${STATUS:-000}" | tee -a "$LOG_FILE"
        fi
    done

    sleep 30
done
