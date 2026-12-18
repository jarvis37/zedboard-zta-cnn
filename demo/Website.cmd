@echo off
title ZTA-CNN FPGA Demo
prompt ZTA-CNN^> 
cd /d "%~dp0"
python -B bridge.py
if errorlevel 1 pause
