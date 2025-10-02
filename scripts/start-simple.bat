@echo off
REM Set console encoding to ensure proper character handling
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"
echo Starting P2P Chat (Simple Mode)...
echo.
echo Trying direct JAR execution with JavaFX...
java --module-path "..\javafx-sdk-17.0.16\lib" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar target\p2p-chat-1.0-SNAPSHOT.jar
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo GUI version failed. Trying CLI version...
    java -cp target\classes com.group7.chat.Main
)
pause
