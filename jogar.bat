@echo off
cd /d "%~dp0"
if "%~1"=="" (
    echo Arraste o arquivo game_scarlett_master.exe para cima deste jogar.bat!
    pause
    exit /b
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "& '.\scripts\play.ps1' -Build release -Exe '%~1' -More @{ VICTORY_UPLOAD_AHEAD='0'; VICTORY_RESIDENCY='1'; VICTORY_RESIDENCY_LIMITED='1'; VICTORY_OUTPUT='1280x720'; VICTORY_UPSCALER='6'; VICTORY_RENDER_SCALE='0.5' }"
pause
