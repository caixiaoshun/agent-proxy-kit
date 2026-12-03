@echo off
chcp 65001 >nul

set "PROXY_URL=http://127.0.0.1:7897"
set "ANTIGRAVITY_EXE=%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe"

if not exist "%ANTIGRAVITY_EXE%" (
    echo 未找到 Antigravity：
    echo %ANTIGRAVITY_EXE%
    echo.
    echo 请确认 Antigravity 已安装，或在脚本中修改可执行文件路径。
    pause
    exit /b 1
)

set "HTTPS_PROXY=%PROXY_URL%"
set "HTTP_PROXY=%PROXY_URL%"
set "ALL_PROXY=%PROXY_URL%"
set "NO_PROXY=localhost,127.0.0.1,::1"

start "" "%ANTIGRAVITY_EXE%"
