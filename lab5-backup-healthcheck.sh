#!/usr/bin/env bash
set -euo pipefail

BACKUP_ROOT="/backup"
MAX_AGE_DAYS="${1:-3}"
MIN_FREE_MB="${2:-100}"
NOTIFY="/usr/local/bin/lab5-notify.sh"

cutoff_date="$(date -d "${MAX_AGE_DAYS} days ago" +%F)"

latest_backup=""
has_recent_backup=1

for dir in "${BACKUP_ROOT}"/*; do
    [ -d "${dir}" ] || continue
    base="$(basename "${dir}")"

    if [[ "${base}" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        if [[ -z "${latest_backup}" || "${base}" > "${latest_backup}" ]]; then
            latest_backup="${base}"
        fi

        if [[ "${base}" > "${cutoff_date}" || "${base}" == "${cutoff_date}" ]]; then
            if compgen -G "${dir}"/*.tar.gz > /dev/null; then
                has_recent_backup=0
            fi
        fi
    fi
done

free_kb="$(df --output=avail "${BACKUP_ROOT}" | tail -n 1 | tr -d ' ')"
free_mb=$(( free_kb / 1024 ))

status=0

if [[ ${has_recent_backup} -eq 0 ]]; then
    echo "OK: recent backup exists (cutoff: ${cutoff_date}, latest: ${latest_backup:-none})"
else
    echo "FAIL: no recent backup found in last ${MAX_AGE_DAYS} days"
    status=1
fi

if [[ ${free_mb} -ge ${MIN_FREE_MB} ]]; then
    echo "OK: free space on ${BACKUP_ROOT} is ${free_mb} MB (threshold: ${MIN_FREE_MB} MB)"
else
    echo "FAIL: low free space on ${BACKUP_ROOT}: ${free_mb} MB (threshold: ${MIN_FREE_MB} MB)"
    status=1
fi

if [[ ${status} -ne 0 ]]; then
    "${NOTIFY}" "Backup healthcheck failed on $(hostname)"
fi

exit ${status}
