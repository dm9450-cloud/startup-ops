#!/bin/bash
# Level 1 Boss Fight: server health check
log=~/scripts/health.log
now=$(date '+%F %T')
status=OK
for svc in nginx startup-api ssh cron; do
  if ! systemctl is-active --quiet $svc; then
    echo "$now FAIL service $svc down" >> $log
    status=FAIL
  fi
done
code=$(curl -s -o /dev/null -w "%{http_code}" localhost:5000/api/status)
if [ "$code" != "200" ]; then
  echo "$now FAIL app http $code" >> $log
  status=FAIL
fi
disk=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$disk" -gt 95 ]; then
  echo "$now WARN disk ${disk}%" >> $log
fi
echo "$now $status (disk ${disk}%)" >> $log
