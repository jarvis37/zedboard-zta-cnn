@echo off
cd /d "%~dp0"
python -B live.py
if errorlevel 1 pause
