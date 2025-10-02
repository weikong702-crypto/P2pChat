@echo off
setlocal

REM 设置控制台编码以确保正确的字符处理
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"

REM 为第二个实例设置8081端口
set PORT=8081

REM 设置JavaFX模块路径 - 使用相对路径提高便携性
set JAVAFX_PATH=javafx-sdk-17.0.16\lib

REM 获取当前目录
set CURRENT_DIR=%cd%

REM 运行应用程序，指定端口8081
java --module-path "%JAVAFX_PATH%" --add-modules=javafx.controls,javafx.fxml,javafx.graphics -jar "%CURRENT_DIR%\target\p2p-chat-1.0-SNAPSHOT.jar" %PORT%

pause