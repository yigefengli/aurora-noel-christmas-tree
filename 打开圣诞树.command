#!/bin/zsh
# 双击：在本机起一个只给自己用的网页服务，并用 Chrome 打开手势圣诞树
cd "$(dirname "$0")"
PORT=8983
if command -v node >/dev/null 2>&1; then
  lsof -iTCP:$PORT -sTCP:LISTEN >/dev/null || (node server.js >/dev/null 2>&1 &)
else
  lsof -iTCP:$PORT -sTCP:LISTEN >/dev/null || (python3 -m http.server $PORT --bind 127.0.0.1 >/dev/null 2>&1 &)
fi
sleep 1
open -a "Google Chrome" "http://127.0.0.1:$PORT/index.html"
