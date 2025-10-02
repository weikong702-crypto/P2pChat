@echo off

REM IMPORTANT: This batch file uses ONLY ASCII characters to avoid encoding issues

REM Set console encoding to ensure proper character handling
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"

REM Check if Java is installed
echo Checking Java installation...
java -version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java is not installed or not in PATH
    goto end
)

echo ========================================
echo P2P Chat Application Launcher
echo ========================================
echo.

REM Set correct JavaFX module path
echo Setting JavaFX module path...
set "JAVAFX_PATH=javafx-sdk-17.0.16\lib"
set "JAR_FILE=target\p2p-chat-1.0-SNAPSHOT.jar"

REM Check if JavaFX path exists
if not exist "%JAVAFX_PATH%" (
    echo WARNING: JavaFX SDK not found. Trying system JavaFX...
    set JAVAFX_PATH=.
) else (
    echo JavaFX path found: %JAVAFX_PATH%
)

echo [1/3] Attempting to start GUI version with JavaFX...
REM Use javaw instead of java to hide command window
start "P2P Chat" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%"

if %ERRORLEVEL% EQU 0 goto success

REM If GUI fails, try simple JAR

echo GUI failed. [2/3] Trying simple JAR...
java -jar "%JAR_FILE%" 2>nul
if %ERRORLEVEL% EQU 0 goto success

REM If JAR fails, try CLI version

echo JAR failed. [3/3] Starting CLI version...
if exist "target\classes\com\group7\chat\Main.class" (
    echo.
    echo ========================================
    echo Starting Command Line Interface
    echo ========================================
    echo Note: GUI version requires JavaFX support
    echo For GUI version, see: documentation\INSTALL_JAVAFX.md
    echo ========================================
    echo.
    java -cp target\classes com.group7.chat.Main
    if %ERRORLEVEL% EQU 0 goto success
)

:failure
echo.
echo ========================================
echo Unable to start application!
echo ========================================
echo.
echo Solutions:
echo 1. Install Java with JavaFX: https://www.azul.com/downloads/?package=jdk-fx
echo 2. See documentation\INSTALL_JAVAFX.md for detailed help
echo 3. Use scripts\start-cli.bat for command line version
goto end

:success
echo Application started successfully!

:end
echo.
pause
