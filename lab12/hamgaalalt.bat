@echo off
chcp 65001 >nul
rem Lab 12 defense demo: runs hamgaalalt.sh in Ubuntu (WSL)
wsl -d Ubuntu-22.04 --cd "%~dp0." bash hamgaalalt.sh
pause
