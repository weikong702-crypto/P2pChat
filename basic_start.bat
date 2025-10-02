@echo off

REM 设置控制台编码以确保正确的字符处理
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"

REM 设置正确的JavaFX路径 - 使用相对路径提高便携性
set "JAVAFX_PATH=javafx-sdk-17.0.16\lib"
set "JAR_FILE=target\p2p-chat-1.0-SNAPSHOT.jar"

java --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%"

pause