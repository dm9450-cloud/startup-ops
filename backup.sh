#!/bin/bash
# Project 1: back up ~/scripts, keep only the last 3
dest=~/backups
file=$dest/scripts-$(date +%F-%H%M%S).tar.gz
tar -czf "$file" -C ~ scripts
echo "$(date '+%F %T') backup $file" >> $dest/backup.log
ls -1t $dest/scripts-*.tar.gz | tail -n +4 | xargs -r rm -f
# runs every night at 2:00 from cron
