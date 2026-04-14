#!/usr/bin/env bash
set -euo pipefail

BACKUP_ROOT="/backup"
KEEP_DAYS="${1:-3}"
CUTOFF_DATE=$(date -d "${KEEP_DAYS} days ago" +%F)

echo "Rotation started"
echo "Backup root: ${BACKUP_ROOT}"
echo "Keep days: ${KEEP_DAYS}"
echo "Cutoff date: ${CUTOFF_DATE}"

shopt -s nullglob

for dir in "${BACKUP_ROOT}"/*; do
    [ -d "${dir}" ] || continue

    base="$(basename "${dir}")"

    if [[ "${base}" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        if [[ "${base}" < "${CUTOFF_DATE}" ]]; then
            echo "Removing old backup: ${dir}"
            rm -rf -- "${dir}"
        else
            echo "Keeping recent backup: ${dir}"
        fi
    else
        echo "Skipping non-date directory: ${dir}"
    fi
done

echo "Rotation completed"
