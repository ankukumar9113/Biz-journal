@echo off
echo === BizJournal Environment Setup ===
echo.
echo This will add Maven, MySQL, and Tomcat to your system PATH.
echo.
echo IMPORTANT: You must run this as Administrator!
echo Right-click this file and select "Run as administrator"
echo.
pause

powershell -ExecutionPolicy Bypass -File "%~dp0setup_path.ps1"
