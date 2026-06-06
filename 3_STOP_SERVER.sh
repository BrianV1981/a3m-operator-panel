#!/bin/bash

# ==============================================================
# A.I.M. SERVER TERMINATOR
# ==============================================================
echo "Stopping the Arma 3 Dedicated Server..."

pkill -9 -f arma3server_x64 > /dev/null 2>&1 || true
tmux kill-session -t a3m_live > /dev/null 2>&1 || true

echo "✅ Server successfully stopped."
