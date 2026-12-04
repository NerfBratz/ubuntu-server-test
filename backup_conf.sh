
#!/bin/bash

BACKUP_DIR="/var/backups"
DATE=$(date +%Y-%m-%d)
ARCHIVE="$BACKUP_DIR/nginx_$DATE.tar.gz"

# Создание каталога для резервных копий
mkdir -p "$BACKUP_DIR"

# Создание архива конфигурации Nginx
if tar -czf "$ARCHIVE" -C /etc nginx; then

    # Удаление архивов старше 7 дней
    find "$BACKUP_DIR" -maxdepth 1 -type f \
        -name "nginx_*.tar.gz" -mmin +10080 -delete

    logger -t backup_conf "SUCCESS: Backup created: $ARCHIVE"

else
    logger -p user.err -t backup_conf "ERROR: Backup failed"
    exit 1
fi
