# Резервное копирование репозиториев denis-linux

## Установка на Ubuntu

```bash
sudo apt update
sudo apt install -y git gh git-lfs curl
gh auth login
gh auth setup-git
curl -fL https://raw.githubusercontent.com/denis-linux/denis-linux/main/scripts/backup-github.sh -o ~/backup-github.sh
chmod +x ~/backup-github.sh
bash ~/backup-github.sh
```

Авторизуйтесь как denis-linux с доступом к приватным репозиториям. По умолчанию резервная копия находится в ~/github-backup/denis-linux.

## Обновление и внешний диск

```bash
bash ~/backup-github.sh
bash ~/backup-github.sh /mnt/backup/github
```

Скрипт получает список репозиториев через GitHub CLI с пагинацией, создаёт зеркала Git, обновляет их без удаления исчезнувших веток, скачивает Git LFS, пытается сохранить доступные Wiki и проверяет целостность через git fsck. Лог и список репозиториев сохраняются рядом с зеркалами.

## Архив и восстановление

```bash
tar -czf "$HOME/github-backup-$(date +%Y%m%d-%H%M%S).tar.gz" -C "$HOME" github-backup
git clone ~/github-backup/denis-linux/AGI.git AGI
```

Храните отдельные архивы на другом диске: обновление зеркала может перезаписать ссылки после force-push. Проверка Wiki является best effort. Git-резервирование не сохраняет Issues, обсуждения PR, вложения Releases, секреты и настройки GitHub. Не публикуйте архивы приватных репозиториев. Скрипт не протестирован на целевом сервере.
