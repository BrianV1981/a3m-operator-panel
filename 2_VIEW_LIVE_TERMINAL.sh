#!/bin/bash

# ==============================================================
# A.I.M. LIVE TERMINAL VIEWER
# ==============================================================
echo "Attaching to the live Arma 3 Dedicated Server console..."
echo "To exit this view WITHOUT stopping the server, press: CTRL+B, then press D"
echo "To exit this view AND KILL the server, press: CTRL+C"
sleep 3

tmux attach -t a3m_live || echo "❌ ERROR: The server is not currently running. Run 1_START_SERVER.sh first."
