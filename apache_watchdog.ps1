#!/bin/bash
if ! pgrep apache2 > /dev/null; then
echo "$(date): Apache down, restarting..." >> /var/log/apache_watchdog.log
systemctl start apache2
else
echo "$(date): Apache OK" >> /var/log/apache_watchdog.log
fi