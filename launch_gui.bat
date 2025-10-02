@echo off

REM 直接使用英文，避免编码问题
REM 设置控制台编码以确保正确的字符处理
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"

REM 设置正确的JavaFX路径 - 使用相对路径提高便携性
set JAVAFX_PATH=javafx-sdk-17.0.16\lib

REM 检查Java是否已安装
java -version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java is not installed or not in PATH
    pause
    exit /b 1
)

REM 检查JavaFX路径是否存在
if not exist "%JAVAFX_PATH%" (
    echo ERROR: JavaFX SDK not found at %JAVAFX_PATH%
    pause
    exit /b 1
)

REM 检查JAR文件是否存在
if not exist "target\p2p-chat-1.0-SNAPSHOT.jar" (
    echo ERROR: JAR file not found at target\p2p-chat-1.0-SNAPSHOT.jar
    pause
    exit /b 1
)

REM 使用javaw而不是java来隐藏命令窗口
REM 这是最简单直接的启动方式，与项目中的start_chat.bat类似
start javaw --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar "target\p2p-chat-1.0-SNAPSHOT.jar"

REM 检查是否成功启动
if %ERRORLEVEL% EQU 0 (
    echo Starting P2P Chat GUI...
    echo If the window doesn't appear, check if JavaFX is correctly installed.
) else (
    echo Failed to start application!
    pause
    exit /b 1
)

REM 不暂停，因为应用程序应该在后台运行