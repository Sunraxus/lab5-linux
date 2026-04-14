# Lab 5 Backup Subsystem

Материалы лабораторной работы №5 по системному администрированию Linux.

## Содержимое
- `backup.sh` — скрипт резервного копирования
- `rotate-backups.sh` — скрипт ротации старых бэкапов
- `lab5-backup-healthcheck.sh` — healthcheck подсистемы бэкапов
- `lab5-notify.sh` — уведомления об ошибках
- `lab5-backup.service` / `lab5-backup.timer` — systemd unit и timer для бэкапа
- `lab5-rotate-backups.service` / `lab5-rotate-backups.timer` — unit и timer для ротации
- `inventory.example.ini` — безопасный пример Ansible inventory
- `site.yml` — playbook для развёртывания подсистемы бэкапов

## Примечание
Локальный `inventory.ini`, ключи, пароли и другие секреты в репозиторий не добавляются.
