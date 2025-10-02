@echo off
REM =========================================
REM P2P Chat 关闭所有节点脚本
REM 该脚本用于停止所有正在运行的P2P聊天节点
REM =========================================

REM 设置控制台编码以确保正确处理中文字符
chcp 65001 >nul

:menu
cls
echo =========================================
echo P2P Chat 关闭工具
echo =========================================
echo 1. 停止所有P2P聊天节点（安全模式）
echo 2. 强制停止所有Java进程（强制模式）
echo 3. 退出
echo =========================================

set /p choice=请输入选择 [1-3]: 

if %choice%==1 goto safe_stop
if %choice%==2 goto force_stop
if %choice%==3 goto exit

echo 无效的选择，请重试。
pause
goto menu

:safe_stop
cls
echo =========================================
echo 正在安全停止所有P2P聊天节点...
echo =========================================

REM 查找所有标题包含"P2P Chat"的窗口并关闭它们
taskkill /FI "WINDOWTITLE eq P2P Chat*" /T /F >nul 2>nul

if %ERRORLEVEL% EQU 0 (
    echo 已成功关闭所有P2P聊天窗口。
) else (
    echo 未找到P2P聊天窗口，可能已经关闭。
)

echo.
echo =========================================
echo 操作完成！
echo =========================================
pause
goto menu

:force_stop
cls
echo =========================================
echo 正在强制停止所有Java进程...
echo 警告：这将关闭所有正在运行的Java应用程序！
echo =========================================

choice /C YN /M "确定要继续吗？"
if %ERRORLEVEL% NEQ 1 goto menu

REM 强制终止所有Java进程
taskkill /IM java.exe /F >nul 2>nul
taskkill /IM javaw.exe /F >nul 2>nul

echo 已尝试终止所有Java进程。
echo.
echo =========================================
echo 操作完成！
echo 注意：所有Java应用程序都已被关闭。
echo =========================================
pause
goto menu

:exit
echo 感谢使用P2P聊天关闭工具！
pause
exit /b 0