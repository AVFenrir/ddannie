#!/bin/bash

PUTB="/var/backups/mysql"
SROK_HRANENIYA=7
VREMYA=$(date +%Y-%m-%d_%H-%M)
FAIL="full_dump_$VREMYA.sql.gz"
mkdir -p "$PUTB"
mysqldump --single-transaction --all-databases | gzip > "$PUTB/$FAIL"
if [ ${PIPESTATUS} -eq 0 ]; then
    echo "OK: $FAIL"
else
    echo "Error"
    exit 1
fi
find "$PUTB" -type f -name "*.sql.gz" -mtime +$SROK_HRANENIYA -delete