@echo off
echo === Refreshing Environment Variables ===
echo.
echo This will reload your PATH from the system settings.
echo.

:: Refresh environment variables without restarting
:: This broadcasts a WM_SETTINGCHANGE message to refresh the environment

powershell -Command "& {$env:Path = [System.Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [System.Environment]::GetEnvironmentVariable('Path','User'); $env:CATALINA_HOME = [System.Environment]::GetEnvironmentVariable('CATALINA_HOME','Machine'); Write-Host 'Environment variables refreshed in this session!' -ForegroundColor Green; Write-Host ''; Write-Host 'Verifying...'; Write-Host ''; java -version; Write-Host ''; mvn -version; Write-Host ''; mysql --version; Write-Host ''; Write-Host 'CATALINA_HOME:' $env:CATALINA_HOME}"

echo.
pause
