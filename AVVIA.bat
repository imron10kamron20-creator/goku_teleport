@echo off
setlocal
cd /d "%~dp0"

set "VENV_PY=.venv\Scripts\python.exe"
if not exist "%VENV_PY%" (
  echo [Goku] Creo l'ambiente Python...
  where py >nul 2>nul
  if not errorlevel 1 ( py -3.12 -m venv .venv ) else ( python -m venv .venv )
  if errorlevel 1 goto :error
)

"%VENV_PY%" -c "import cv2, mediapipe, numpy, pyvirtualcam, pygame" >nul 2>nul
if errorlevel 1 (
  echo [Goku] Installo le dipendenze...
  "%VENV_PY%" -m pip install --upgrade pip
  "%VENV_PY%" -m pip install -r requirements.txt
  if errorlevel 1 goto :error
)

"%VENV_PY%" goku_teleport.py %*
if errorlevel 1 goto :error
exit /b 0

:error
echo.
echo Impossibile avviare Goku Teleport.
pause
exit /b 1
