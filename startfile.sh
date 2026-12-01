#!/usr/bin/env sh
set -eu

javac -cp "lib/*" -d class-dateien java-dateien/*.java
echo "Starte SimplePostServer..."
java -cp "class-dateien;lib/*" SimplePostServer &
SERVER_PID=$!


echo "Starte FileUploader..."
java -cp "class-dateien;lib/*" FileUploader &
UPLOADER_PID=$!

echo "Server läuft (PID $SERVER_PID, FileUploader PID $UPLOADER_PID)"
wait "$SERVER_PID"
 & "C:\Program Files\Git\bin\bash.exe" startfile.sh