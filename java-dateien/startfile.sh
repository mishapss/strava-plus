#!/usr/bin/env sh
set -eu

echo "Starte SimplePostServer..."
java -cp "class-dateien:lib/*" SimplePostServer &
SERVER_PID=$!

echo "Starte FileUploader..."
java -cp "class-dateien:lib/*" FileUploader 


echo "Server läuft (PID $SERVER_PID, FileUploader PID $UPLOADER_PID)"
wait "$SERVER_PID"