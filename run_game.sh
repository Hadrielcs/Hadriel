#!/bin/bash

# Stops the server safely when you press Ctrl+C
trap "echo -e '\n[!] Stopping server...'; pkill -f 'python app.py'; exit" INT

echo "--- CLEANING UP ---"
pkill -f "python app.py" 2>/dev/null
# Safely deletes old photos from the current folder
rm -f audit_*.png 2>/dev/null

echo "--- STARTING PYTHON SERVER ---"
python app.py > server_log.txt 2>&1 & 
sleep 2

echo "--- STARTING CLOUDFLARE TUNNEL ---"
echo "Look for the secure 'https://......trycloudflare.com' link below!"
echo "Send that link to Phone 2."
echo "Press CTRL+C to stop everything."
echo "--------------------------------------------------------"

cloudflared tunnel --url http://127.0.0.1:8000
