@echo off
REM Set console encoding to ensure proper character handling
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"
echo Starting P2P Chat...
echo.
java --module-path "..\javafx-sdk-17.0.16\lib" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar target\p2p-chat-1.0-SNAPSHOT.jar
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ========================================
    echo JavaFX module not found!
    echo ========================================
    echo.
    echo Please see INSTALL_JAVAFX.md for solutions:
    echo 1. Install Azul Zulu JDK FX
    echo 2. Download JavaFX SDK
    echo 3. Or use CLI version: start-cli.bat
    echo.
)
pause
