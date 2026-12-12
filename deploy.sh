#!/usr/bin/env bash
# Pull the latest code, rebuild, and (re)start under pm2. Run on the server from the repo folder.
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f .env ]; then
  echo "Missing .env — run: cp .env.example .env && nano .env" >&2
  exit 1
fi

git pull --ff-only
go build -o niftybot.new .
mv niftybot.new niftybot

if pm2 describe nifty-bot >/dev/null 2>&1; then
  pm2 restart nifty-bot
else
  pm2 start ecosystem.config.js
fi
pm2 save
