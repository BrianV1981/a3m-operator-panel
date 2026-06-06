#!/bin/bash

# ==============================================================
# A.I.M. SOVEREIGN SERVER LAUNCHER (HUMAN OPERATOR MODE)
# ==============================================================
echo "========================================="
echo "   A3M Server Initialization Sequence    "
echo "========================================="

# 1. Compile Global Leaderboards
echo "[1/3] Compiling Global Leaderboards via Python..."
/usr/bin/python3 "/home/brian-vasquez/aim-arma/projects/a3m-sqlite-bridge/scripts/compile_global_leaderboards.py"

# 2. Clean Environment
echo "[2/3] Cleaning up ghost processes..."
pkill -9 -f arma3server_x64 > /dev/null 2>&1 || true
tmux kill-session -t a3m_live > /dev/null 2>&1 || true

# 3. Launch Server in Tmux
# Note: By using 'tmux', the server gets a perfect virtual terminal.
# It will not drop random log files into this directory.
echo "[3/3] Booting Arma 3 Dedicated Server in virtual terminal..."
cd "/home/brian-vasquez/arma3server" || exit
export LD_LIBRARY_PATH="/home/brian-vasquez/arma3server/linux64:$LD_LIBRARY_PATH"

tmux new-session -d -s a3m_live "./arma3server_x64 -port=2302 -config=/home/brian-vasquez/arma3server/server.cfg -cfg=/home/brian-vasquez/arma3server/basic.cfg -profiles=/home/brian-vasquez/arma3server/server_logs -name=a3m_Server -mod=\"@cba_a3;@ace3;@alive\" -serverMod=\"@a3m_db_core\" -autoInit -enableHT -world=empty -nosplash -noSound -filePatching"

echo "========================================="
echo "✅ SERVER IS NOW RUNNING IN THE BACKGROUND!"
echo ""
echo "To view the live server console, run:"
echo "  ./2_VIEW_LIVE_TERMINAL.sh"
echo "========================================="
