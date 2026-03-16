#!/bin/bash

echo "=================================="
echo "School Management System"
echo "=================================="
echo ""
echo "Starting both API and Flutter App..."
echo ""

cd "$(dirname "$0")"

gnome-terminal --tab --title="API Server" -- bash -c "./start-api.sh; exec bash"

sleep 3

gnome-terminal --tab --title="Flutter App" -- bash -c "./start-flutter.sh; exec bash"

echo ""
echo "Both services started in separate terminals!"
echo "API: http://localhost:3000"
echo "Flutter app will open automatically"
