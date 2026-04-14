#!/usr/bin/env bash
set -euo pipefail

DATE=$(date +%F)
BACKUP_DIR="/backup/${DATE}"
LOG_FILE="/var/log/lab5-backup.log"
NOTIFY="/usr/local/bin/lab5-notify.sh"

log() {
    echo "[$(date '+%F %T')] $*"
}

notify_error() {
    local line_no="$1"
    log "ERROR: backup failed at line ${line_no}"
    "${NOTIFY}" "Backup failed on $(hostname) at line ${line_no}"
}

trap 'notify_error $LINENO' ERR

mkdir -p "${BACKUP_DIR}"
touch "${LOG_FILE}"
chmod 640 "${LOG_FILE}"

exec > >(tee -a "${LOG_FILE}") 2>&1

log "START backup run"
log "Backup directory: ${BACKUP_DIR}"
log "Mode: overwrite archives for the same day"

tar -czf "${BACKUP_DIR}/home_ivanov.tar.gz" /home/ivanov
log "Created archive: ${BACKUP_DIR}/home_ivanov.tar.gz"

tar -czf "${BACKUP_DIR}/opt_app.tar.gz" /opt/app
log "Created archive: ${BACKUP_DIR}/opt_app.tar.gz"

log "SUCCESS: backup completed"
