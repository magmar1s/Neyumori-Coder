@echo off
chcp 65001 >nul
title Neyumori-Coder
cd /d D:\AI\Neyumori-Coder
echo.
echo   Neyumori-Coder  ^|  3.8 / Qwen 3.8
echo   Terminal assistant starting...
echo   Workspace: D:\AI\Neyumori-Coder\workspace
echo.
if not exist ".venv\Scripts\python.exe" (
  echo Python environment not found. Please wait for setup to finish or reinstall dependencies.
  pause
  exit /b 1
)
set OLLAMA_MODELS=D:\AI\Ollama\Models
set OLLAMA_EXE=C:\Users\neyumori-user\AppData\Local\Programs\Ollama\ollama.exe
set PYTHONPATH=D:\AI\Neyumori-Coder\src
".venv\Scripts\python.exe" -m neyumori_coder.app
if errorlevel 1 pause
