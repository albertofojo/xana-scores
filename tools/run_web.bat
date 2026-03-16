@echo off
setlocal

:: Cambiar ao directorio do proxecto
cd /d "%~dp0\..\picado_fusa"

echo ===============================================
echo    Picado e Fusa - Web Runner (Chrome)
echo ===============================================

if "%1"=="" (
    echo Lanzando no navegador Chrome...
    flutter run -d chrome
) else (
    echo Lanzando no porto: %1...
    flutter run -d chrome --web-port %1
)

pause
