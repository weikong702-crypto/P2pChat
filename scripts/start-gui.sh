#!/bin/bash
# Set console encoding to ensure proper character handling
export LC_ALL=C.UTF-8
export JAVA_TOOL_OPTIONS="-Dfile.encoding=UTF-8"
echo "Starting P2P Chat GUI Application..."
java --module-path "../javafx-sdk-17.0.16/lib" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar ./target/p2p-chat-1.0-SNAPSHOT.jar
