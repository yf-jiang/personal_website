#!/usr/bin/env bash
set -euo pipefail

SERVER="root@YOUR_SERVER_IP"
REMOTE_BASE="/srv/personal-site"

# 1) 上传前端产物
rsync -av --delete ./frontend/dist/ "$SERVER:$REMOTE_BASE/frontend/dist/"

# 2) 上传后端代码（别传本地 venv）
rsync -av --delete \
  --exclude ".venv" --exclude "__pycache__" --exclude ".pytest_cache" \
  ./backend/ "$SERVER:$REMOTE_BASE/backend/"

# 3) 服务器端：安装依赖 + 重启服务
ssh "$SERVER" bash -lc "
  set -e
  cd $REMOTE_BASE/backend
  python3.9 -m venv .venv || true
  source .venv/bin/activate
  pip install -U pip
  pip install -r requirements.txt
  sudo systemctl restart personal-api
  sudo systemctl reload nginx
  sudo systemctl status personal-api --no-pager | head -n 20
"
echo "Deploy done."

