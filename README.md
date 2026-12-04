# Ubuntu Server Test

Тестовое задание по настройке Ubuntu Server.

## Реализовано
- SSH: авторизация по ключу, запрет root и паролей.
- UFW: открыты порты 22, 80, 443.
- Nginx: обратное проксирование на Python HTTP Server.
- Systemd: автоматический запуск веб-сервиса.
- Bash + Cron: ежедневное резервное копирование Nginx.

## Проверка
- `systemctl status nginx webapp cron`
- `curl http://127.0.0.1`
- `sudo /usr/local/bin/backup_conf.sh`

Сайт: http://192.168.1.95

