@echo off
REM IMPORTANT: This batch file uses ONLY ASCII characters to avoid encoding issues

setlocal enabledelayedexpansion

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

REM Set common variables
echo Setting up environment...
set "JAVAFX_PATH=javafx-sdk-17.0.16\lib"
set "JAR_FILE=target\p2p-chat-1.0-SNAPSHOT.jar"
set "DEFAULT_PORT=8080"

REM Check if JavaFX path exists
if not exist "%JAVAFX_PATH%" (
    echo WARNING: JavaFX SDK not found. Trying system JavaFX...
    set JAVAFX_PATH=.
) else (
    echo JavaFX path found: %JAVAFX_PATH%
)

REM Check if port parameter is provided
if not "%1"=="" (
    REM Start a single instance with specified port
    echo Starting single instance on port %1...
    start "P2P Chat - Port %1" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" %1
    echo Instance started on port %1
    goto end
)

REM If no port specified, show menu for multiple instances
echo ======================================================
echo P2P Chat - Multiple Instance Launcher
echo ======================================================
echo Choose an option:
echo 1. Start 2 instances (ports 8080 and 8081)
echo 2. Start 3 instances (ports 8080, 8081, 8082)
echo 3. Start 4 instances (ports 8080-8083)
echo 4. Custom number of instances
echo 5. Show help

echo.
set /p choice=Enter your choice (1-5): 

REM Handle user choice
if %choice% EQU 1 (
    call :start_instances 2
) else if %choice% EQU 2 (
    call :start_instances 3
) else if %choice% EQU 3 (
    call :start_instances 4
) else if %choice% EQU 4 (
    set /p num_instances=Enter number of instances: 
    call :start_instances %num_instances%
) else if %choice% EQU 5 (
    call :show_help
) else (
    echo Invalid choice. Please try again.
    goto end
)

goto end

REM Function to start multiple instances
:start_instances
set num=%1
set instance=1
set current_port=%DEFAULT_PORT%

echo Starting %num% instances...

echo Instance 1 will be on port %current_port%
start "P2P Chat - Instance 1 (Port %current_port%)" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" %current_port%

REM Wait a moment before starting next instance
ping -n 2 127.0.0.1 >nul

REM Start additional instances
for /l %%i in (2,1,%num%) do (
    set /a current_port=current_port+1
    echo Instance %%i will be on port !current_port!
    start "P2P Chat - Instance %%i (Port !current_port!)" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" !current_port!
    ping -n 1 127.0.0.1 >nul
)

echo All %num% instances started successfully!
echo You can connect them manually using the connect command in the application.
echo.

goto :eof

REM Function to show help
:show_help
echo ======================================================
echo P2P Chat - Multiple Instance Help
echo ======================================================
echo This tool helps you start multiple P2P Chat instances with different ports.
echo 

echo How to use:
echo 1. Choose an option to start multiple instances.
echo 2. Each instance will be assigned a unique port starting from 8080.
echo 3. Once started, you can connect instances to each other using the 'connect' command.
echo 4. For example, in instance 1, type: connect localhost:8081 to connect to instance 2.
echo 

echo Alternative usage:
echo You can also start a single instance with a specific port by running:
echo   start_multiple_instances.bat [port]
echo 

echo Example:
echo   start_multiple_instances.bat 9000   (starts one instance on port 9000)
echo ======================================================

pause
goto :eof

:end
echo.
pause