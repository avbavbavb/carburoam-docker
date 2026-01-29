#!/bin/sh
set -euo pipefail

mkdir -p /persist/outputs /home/app

# Ensure pid.txt contains a valid integer
if [ ! -s /persist/pid.txt ]; then
  printf '0' > /persist/pid.txt
fi

# lastjob must be a parseable datetime (no trailing newline)
if [ ! -s /persist/lastjob.txt ]; then
  printf %s '1970-01-01 00:00:00.000000' > /persist/lastjob.txt
else
  # remove CR/LF and any surrounding whitespace that breaks strptime
  tr -d '\r\n' < /persist/lastjob.txt | sed -E 's/^[[:space:]]+//; s/[[:space:]]+$//' > /tmp/lastjob.clean
  mv /tmp/lastjob.clean /persist/lastjob.txt
fi

touch /persist/db.sqlite3 || true

ln -sfn /persist/db.sqlite3 /app/db.sqlite3
ln -sfn /persist/pid.txt /app/pid.txt
ln -sfn /persist/lastjob.txt /app/lastjob.txt
ln -sfn /persist/outputs /app/outputs

exec "$@"
