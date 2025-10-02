@echo off

REM IMPORTANT: This batch file uses ONLY ASCII characters to avoid encoding issues
REM Set correct JavaFX path - using relative path for portability
set "JAVAFX_PATH=javafx-sdk-17.0.16\lib"

REM Set console encoding to ensure proper character handling
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"
set "JAR_FILE=target\p2p-chat-1.0-SNAPSHOT.jar"

REM Create a log file to track startup process
echo %date% %time%: Starting P2P Chat GUI application... > p2p_chat_startup.log

REM Check if Java is installed
java -version >> p2p_chat_startup.log 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java is not installed or not in PATH >> p2p_chat_startup.log
    echo ERROR: Java is not installed or not in PATH
    pause
    exit /b 1
)

REM Check if JavaFX path exists
if not exist "%JAVAFX_PATH%" (
    echo ERROR: JavaFX SDK not found at %JAVAFX_PATH% >> p2p_chat_startup.log
    echo ERROR: JavaFX SDK not found at %JAVAFX_PATH%
    pause
    exit /b 1
)

REM Check if JAR file exists
if not exist "%JAR_FILE%" (
    echo ERROR: JAR file not found at %JAR_FILE% >> p2p_chat_startup.log
    echo ERROR: JAR file not found at %JAR_FILE%
    pause
    exit /b 1
)

REM Start application using javaw (no console window)
start "P2P Chat" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%"

REM Check if started successfully
if %ERRORLEVEL% EQU 0 (
    echo %date% %time%: Application started successfully. >> p2p_chat_startup.log
    echo Application started. Please check if the P2P Chat window appears.
    echo If not, check the p2p_chat_startup.log file.
) else (
    echo %date% %time%: Failed to start application. >> p2p_chat_startup.log
    echo Failed to start application! Check p2p_chat_startup.log
    pause
    exit /b 1
)