#!/bin/bash

LOGFILE=/home/ubuntu/script/logs/nginx.log

echo "=================================" >> $LOGFILE
echo "$(date)" >> $LOGFILE

/home/ubuntu/script/log_rotate.sh /home/ubuntu/script/logs/ >> $LOGFILE 2>&1

/home/ubuntu/script/backup.sh \
/home/ubuntu/script/test-data \
/home/ubuntu/script/backups >> $LOGFILE 2>&1

echo "Maintenance completed" >> $LOGFILE
