@echo off
REM Set console encoding to ensure proper character handling
chcp 65001 >nul
set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"
echo Starting P2P Chat CLI...
java -cp target\classes com.group7.chat.Main
pause
