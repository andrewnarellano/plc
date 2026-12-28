#!/bin/bash
( set -C; echo $$ > /tmp/plc-refresh.lock ) 2>/dev/null || exit 0
cd ~/plc
git fetch origin 2>/dev/null
git reset --hard origin/main 2>/dev/null
python3 fetch_data.py 2>/dev/null
git add data/
git diff --staged --quiet && exit 0
git commit -m "Auto-refresh data [$(date -u '+%Y-%m-%d %H:%M UTC')]"
git push origin main
