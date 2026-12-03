cp /ctsms/install/cron/ctsms /etc/cron.d/ctsms
chown root:root /etc/cron.d/ctsms
chmod 644 /etc/cron.d/ctsms
systemctl restart cron