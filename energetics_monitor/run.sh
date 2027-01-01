#!/bin/sh
set -e

# Az alkalmazás a data/ mappába ír (SQLite, mentések, napló).
# Ezt a HA add-on perzisztens /data mappájára irányítjuk, hogy
# frissítés és újraindítás után is megmaradjon.
mkdir -p /data/backups
cp /app/schema.json.image /data/schema.json
if [ ! -L /app/data ]; then
    rm -rf /app/data
    ln -s /data /app/data
fi

cd /app
exec uvicorn web_ui.app:app --host 0.0.0.0 --port 8080
