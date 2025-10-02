@echo off
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"

set "JAVAFX_PATH=javafx-sdk-17.0.16\lib"
set "JAR_FILE=target\p2p-chat-1.0-SNAPSHOT.jar"

REM Check if Java is installed
java -version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Error: Java is not installed or not in PATH
    pause
    exit /b 1
)

REM Check if JavaFX exists
if not exist "%JAVAFX_PATH%" (
    echo Error: JavaFX SDK not found
    pause
    exit /b 1
)

REM Check if JAR file exists
if not exist "%JAR_FILE%" (
    echo Error: JAR file not found
    pause
    exit /b 1
)

:menu
cls

echo ===============================
echo P2P Chat Multi-Node Test Tool
echo ===============================
echo 1. Start 2 nodes (Basic test)
echo 2. Start 3 nodes (Full test)
echo 3. Start 4 nodes (Advanced test)
echo 4. Exit
echo ===============================

set /p choice=Enter your choice [1-4]: 

if %choice%==1 goto start_two
if %choice%==2 goto start_three
if %choice%==3 goto start_four
if %choice%==4 goto exit

echo Invalid choice, please try again.
pause
goto menu

:start_two
cls
echo ===============================
echo Starting 2 P2P Chat Nodes
echo ===============================
echo Node 1: Port 8080
echo Node 2: Port 8081
echo ===============================
echo Starting nodes...
echo.

REM Start first node (port 8080)
echo [1/2] Starting node 1 (port 8080)...
start "P2P Chat - Node 1" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8080

echo Waiting for node 1 to start...
timeout /t 5 /nobreak >nul

REM Start second node (port 8081)
echo [2/2] Starting node 2 (port 8081)...
start "P2P Chat - Node 2" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8081 127.0.0.1:8080

echo.
echo ===============================
echo Test Instructions:
echo 1. Two chat windows should appear
echo 2. Node 2 will automatically connect to Node 1
echo 3. Test steps:
echo    - Send group messages in any window
echo    - Try private chat communication
echo    - Test file transfer functionality
echo    - Close one node and check if others continue working
echo ===============================
pause
goto menu

:start_three
cls
echo ===============================
echo Starting 3 P2P Chat Nodes
echo ===============================
echo Node 1: Port 8080
echo Node 2: Port 8081
echo Node 3: Port 8082
echo ===============================
echo Starting nodes...
echo.

REM Start first node (port 8080)
echo [1/3] Starting node 1 (port 8080)...
start "P2P Chat - Node 1" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8080

echo Waiting for node 1 to start...
timeout /t 5 /nobreak >nul

REM Start second node (port 8081)
echo [2/3] Starting node 2 (port 8081)...
start "P2P Chat - Node 2" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8081 127.0.0.1:8080

echo Waiting for node 2 to start...
timeout /t 5 /nobreak >nul

REM Start third node (port 8082)
echo [3/3] Starting node 3 (port 8082)...
start "P2P Chat - Node 3" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8082 127.0.0.1:8081

echo.
echo ===============================
echo Test Instructions:
echo 1. Three chat windows should appear
echo 2. Node 2 connects to Node 1, Node 3 connects to Node 2
echo 3. All nodes should discover each other through DHT
echo 4. Test steps:
echo    - Send group messages to verify broadcast

echo    - Try file transfer between nodes

echo    - Test dynamic joining and exiting

echo    - Verify network self-healing ability

echo ===============================
pause
goto menu

:start_four
cls
echo ===============================
echo Starting 4 P2P Chat Nodes
echo ===============================
echo Node 1: Port 8080
echo Node 2: Port 8081
echo Node 3: Port 8082
echo Node 4: Port 8083
echo ===============================
echo Starting nodes...
echo.

REM Start first node (port 8080)
echo [1/4] Starting node 1 (port 8080)...
start "P2P Chat - Node 1" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8080

echo Waiting for node 1 to start...
timeout /t 5 /nobreak >nul

REM Start second node (port 8081)
echo [2/4] Starting node 2 (port 8081)...
start "P2P Chat - Node 2" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8081 127.0.0.1:8080

echo Waiting for node 2 to start...
timeout /t 5 /nobreak >nul

REM Start third node (port 8082)
echo [3/4] Starting node 3 (port 8082)...
start "P2P Chat - Node 3" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8082 127.0.0.1:8081

echo Waiting for node 3 to start...
timeout /t 5 /nobreak >nul

REM Start fourth node (port 8083)
echo [4/4] Starting node 4 (port 8083)...
start "P2P Chat - Node 4" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8083 127.0.0.1:8082

echo.
echo ===============================
echo Test Instructions:
echo 1. Four chat windows should appear
echo 2. Nodes form network through chain connection
echo 3. Advanced test suggestions:
echo    - Test message delivery in multi-hop network

echo    - Simulate network partition (close middle nodes)

echo    - Test file transfer between many nodes

echo    - Verify DHT routing table correctness

echo ===============================
pause
goto menu

:exit
echo Thank you for using P2P Chat Multi-Node Test Tool!
pause
exit /b 0