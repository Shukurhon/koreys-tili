#!/bin/bash
cd "$(dirname "$0")"
echo "Admin Panel ishga tushmoqda: http://localhost:8080"
xdg-open http://localhost:8080 &
python3 -m http.server 8080
