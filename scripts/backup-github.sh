#!/usr/bin/env bash
set -euo pipefail
umask 077
OWNER=denis-linux
BACKUP_DIR="${1:-$HOME/github-backup/$OWNER}"
mkdir -p "$BACKUP_DIR"
cd "$BACKUP_DIR"
LOG="$PWD/backup-$(date +%Y%m%d-%H%M%S).log"
exec > >(tee -a "$LOG") 2>&1
gh auth status
gh auth setup-git
gh api --paginate 'user/repos?affiliation=owner&per_page=100' \
  --jq '.[] | select(.owner.login == "denis-linux") | .full_name' > repositories.txt.tmp
mv repositories.txt.tmp repositories.txt
TOTAL=$(wc -l < repositories.txt)
(( TOTAL > 0 )) || { echo "No repositories found"; exit 1; }
SUCCESS=0
FAILED=0
backup_repo() {
    local url="$1" dest="$2"
    if [[ -d "$dest" ]]; then
        git -C "$dest" fetch --no-prune origin || return 1
    else
        git clone --mirror "$url" "$dest" || return 1
    fi
    git -C "$dest" lfs fetch --all || return 1
    git -C "$dest" fsck --full || return 1
}
while IFS= read -r REPO; do
    NAME="${REPO##*/}"
    echo "Backing up $REPO"
    if backup_repo "https://github.com/$REPO.git" "$NAME.git"; then
        if git ls-remote "https://github.com/$REPO.wiki.git" HEAD 2>/dev/null | grep -q .; then
            if ! backup_repo "https://github.com/$REPO.wiki.git" "$NAME.wiki.git"; then
                FAILED=$((FAILED+1))
                continue
            fi
        fi
        SUCCESS=$((SUCCESS+1))
        echo "[OK] $REPO"
    else
        FAILED=$((FAILED+1))
        echo "[ERROR] $REPO"
    fi
done < repositories.txt
printf 'Total: %s\nSuccess: %s\nFailed: %s\n' "$TOTAL" "$SUCCESS" "$FAILED"
du -sh .
echo "Log: $LOG"
[[ "$FAILED" -eq 0 ]]
