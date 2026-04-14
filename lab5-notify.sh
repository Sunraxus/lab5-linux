#!/usr/bin/env bash
set -euo pipefail

ALERT_LOG="/var/log/lab5-alerts.log"
MESSAGE="${*:-Unknown lab5 error}"
TIMESTAMP="$(date '+%F %T')"
FULL_MESSAGE="[${TIMESTAMP}] ALERT: ${MESSAGE}"

touch "${ALERT_LOG}"
chmod 640 "${ALERT_LOG}"

echo "${FULL_MESSAGE}" | tee -a "${ALERT_LOG}"
wall "${FULL_MESSAGE}" >/dev/null 2>&1 || true
