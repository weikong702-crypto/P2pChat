@echo off
REM =========================================
REM P2P Chat 多节点测试脚本
REM 该脚本用于在一台机器上启动多个P2P聊天节点，
REM 测试它们之间的通信能力
REM =========================================

REM 设置控制台编码以确保正确处理中文字符
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"

REM 设置JavaFX路径和JAR文件路径
set "JAVAFX_PATH=javafx-sdk-17.0.16\lib"
set "JAR_FILE=target\p2p-chat-1.0-SNAPSHOT.jar"

REM 检查Java是否安装
java -version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo 错误: 未安装Java或Java不在PATH环境变量中
    pause
    exit /b 1
)

REM 检查JavaFX路径是否存在
if not exist "%JAVAFX_PATH%" (
    echo 错误: 未找到JavaFX SDK，请确保它在正确的路径下
    pause
    exit /b 1
)

REM 检查JAR文件是否存在
if not exist "%JAR_FILE%" (
    echo 错误: 未找到JAR文件，请先编译项目
    pause
    exit /b 1
)

:menu
cls

echo =========================================
echo P2P Chat 多节点测试工具
echo =========================================
echo 请选择要启动的节点数量:
echo 1. 启动2个节点（基本测试）
echo 2. 启动3个节点（完整测试）
echo 3. 启动4个节点（高级测试）
echo 4. 退出
echo =========================================

set /p choice=请输入选择 [1-4]: 

if %choice%==1 goto start_two
if %choice%==2 goto start_three
if %choice%==3 goto start_four
if %choice%==4 goto exit

echo 无效的选择，请重试。
pause
goto menu

:start_two
cls
echo =========================================
echo 启动2个P2P聊天节点
echo =========================================
echo 节点1: 端口 8080
echo 节点2: 端口 8081
echo =========================================
echo 正在启动节点...
echo.

REM 启动第一个节点（端口8080）
echo [1/2] 正在启动节点1（端口8080）...
start "P2P Chat - Node 1" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8080

echo 等待节点1启动...
timeout /t 5 /nobreak >nul

REM 启动第二个节点（端口8081）
echo [2/2] 正在启动节点2（端口8081）...
start "P2P Chat - Node 2" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8081 127.0.0.1:8080

echo.
echo =========================================
echo 测试说明:
echo 1. 两个聊天窗口应该会显示出来
echo 2. 节点2会自动连接到节点1
echo 3. 测试步骤:
echo    - 在任一窗口发送群组消息，检查是否所有节点都能收到
echo    - 尝试进行私聊通信
echo    - 测试文件传输功能
echo    - 关闭一个节点，检查其他节点是否能继续工作
echo =========================================
pause
goto menu

:start_three
cls
echo =========================================
echo 启动3个P2P聊天节点
echo =========================================
echo 节点1: 端口 8080
echo 节点2: 端口 8081
echo 节点3: 端口 8082
echo =========================================
echo 正在启动节点...
echo.

REM 启动第一个节点（端口8080）
echo [1/3] 正在启动节点1（端口8080）...
start "P2P Chat - Node 1" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8080

echo 等待节点1启动...
timeout /t 5 /nobreak >nul

REM 启动第二个节点（端口8081）
echo [2/3] 正在启动节点2（端口8081）...
start "P2P Chat - Node 2" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8081 127.0.0.1:8080

echo 等待节点2启动...
timeout /t 5 /nobreak >nul

REM 启动第三个节点（端口8082）
echo [3/3] 正在启动节点3（端口8082）...
start "P2P Chat - Node 3" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8082 127.0.0.1:8081

echo.
echo =========================================
echo 测试说明:
echo 1. 三个聊天窗口应该会显示出来
echo 2. 节点2会自动连接到节点1，节点3会连接到节点2
echo 3. 通过DHT网络，所有节点应该能够互相发现
echo 4. 测试步骤:
echo    - 发送群组消息，验证消息广播
echo    - 尝试节点间的文件传输
echo    - 测试节点的动态加入和退出
echo    - 验证网络自我修复能力
echo =========================================
pause
goto menu

:start_four
cls
echo =========================================
echo 启动4个P2P聊天节点
echo =========================================
echo 节点1: 端口 8080
echo 节点2: 端口 8081
echo 节点3: 端口 8082
echo 节点4: 端口 8083
echo =========================================
echo 正在启动节点...
echo.

REM 启动第一个节点（端口8080）
echo [1/4] 正在启动节点1（端口8080）...
start "P2P Chat - Node 1" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8080

echo 等待节点1启动...
timeout /t 5 /nobreak >nul

REM 启动第二个节点（端口8081）
echo [2/4] 正在启动节点2（端口8081）...
start "P2P Chat - Node 2" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8081 127.0.0.1:8080

echo 等待节点2启动...
timeout /t 5 /nobreak >nul

REM 启动第三个节点（端口8082）
echo [3/4] 正在启动节点3（端口8082）...
start "P2P Chat - Node 3" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8082 127.0.0.1:8081

echo 等待节点3启动...
timeout /t 5 /nobreak >nul

REM 启动第四个节点（端口8083）
echo [4/4] 正在启动节点4（端口8083）...
start "P2P Chat - Node 4" javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "%JAR_FILE%" 8083 127.0.0.1:8082

echo.
echo =========================================
echo 测试说明:
echo 1. 四个聊天窗口应该会显示出来
echo 2. 节点通过链式连接形成网络
echo 3. 高级测试建议:
echo    - 测试消息在多跳网络中的传递
echo    - 模拟网络分区（关闭中间节点）
echo    - 测试大量节点间的文件传输
echo    - 验证DHT路由表的正确性
echo =========================================
pause
goto menu

:exit
echo 感谢使用P2P聊天多节点测试工具！
pause
exit /b 0