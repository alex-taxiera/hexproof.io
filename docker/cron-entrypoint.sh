#!/bin/sh

# Export env vars so cron jobs can access them
env >> /etc/environment

# Install crontab: run sync daily at 3am
echo "0 3 * * * . /etc/environment; PATH=$PATH hexadmin update . && hexadmin sync symbols && hexadmin sync sets >> /proc/1/fd/1 2>&1" | crontab -

# Run cron in foreground
exec cron -f
