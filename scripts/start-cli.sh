#!/bin/bash
# Set console encoding to ensure proper character handling
export LC_ALL=C.UTF-8
export JAVA_TOOL_OPTIONS="-Dfile.encoding=UTF-8"
echo "Starting P2P Chat Command Line Application..."
java -cp ./target/classes com.group7.chat.Main
