#!/bin/bash
# Dumps the database at start and then once a day; dumps older than 14 days are deleted.
while true; do
  file=/backups/workbookly_$(date +%F_%H%M).dump
  # A dump gets its final name only when it is complete.
  if pg_dump -Fc -f "$file.part" && mv "$file.part" "$file"; then
    find /backups -name 'workbookly_*.dump' -mtime +14 -delete
  else
    echo "Backup failed: $file" >&2
  fi
  sleep 86400
done
