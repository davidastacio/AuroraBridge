@echo off
setlocal
cd /d "%~dp0"

tasklist /NH | findstr /I /B /C:"aurora-bridge.exe " >nul
if not errorlevel 1 (
    echo Ya hay una instancia de AuroraBridge abierta.
    pause
    exit /b 1
)

rem Edita esta ruta y apunta al dump del juego en tu PC.
set "LARP_GAME_DIR=C:\ruta\a\tu\dump"
if not exist "%LARP_GAME_DIR%\game_scarlett_master.exe" (
    echo Configura LARP_GAME_DIR en este archivo antes de iniciar.
    pause
    exit /b 2
)

set "LARP_DATA_DIR=%~dp0data"
set "LARP_CACHE_DIR=%~dp0cache"
set "TEMP=%~dp0runtime-temp"
set "TMP=%TEMP%"
set "LARP_DLSS_PATH=%~dp0dlss"
set "LARP_STREAMLINE_DIR=%~dp0streamline"
set "LARP_MFG_UNLOCKER=%~dp0mfg\MFGUnlocker.dll"
set "LARP_RESOLUTION=1920x1080"
rem El limite se elige abajo: 30 FPS recomendado o modo desbloqueado para F10.
set "LARP_FRAME_RATE="
set "LARP_LOG=info"
set "LARP_REFLEX_SLEEP=0"
set "LARP_HITCH_TRACE=1"
set "LARP_KEEP_WORLD_LOAD=1"
set "LARP_PREWARM_SLOW_PIPELINES=1"
set "LARP_OVERLAY_THEME=preset=obsidian;accent=#38bdf8;ok=#34d399;warn=#fbbf24;danger=#fb7185"

echo.
echo Selecciona el limite de FPS:
echo [1] 30 FPS (recomendado para estabilidad)
echo [2] Desbloqueado (elige 60 FPS desde F10)
choice /C 12 /N /M "Opcion: "
if errorlevel 2 (
    set "LARP_FRAME_RATE="
    echo Modo desbloqueado: abre F10 y selecciona el limite deseado.
) else (
    set "LARP_FRAME_RATE=30"
    echo Limite fijado a 30 FPS.
)
echo.

if not exist "%~dp0logs" mkdir "%~dp0logs"
"%~dp0aurora-bridge.exe" run "%LARP_GAME_DIR%\game_scarlett_master.exe" --execute --console series-s --stream-budget 3000 > "%~dp0logs\aurora-bridge.log" 2>&1
exit /b %errorlevel%
