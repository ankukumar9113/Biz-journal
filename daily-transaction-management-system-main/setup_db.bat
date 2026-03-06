@echo off
echo === BizJournal Database Initialization (Windows) ===

set DB_NAME=bizjournal
set DB_USER=root
set DB_PASS=root

:: Auto-detect MySQL if not in PATH
if not exist "%ProgramFiles%\MySQL\MySQL Server 9.5\bin\mysql.exe" goto :CHECK_PATH
set "PATH=%PATH%;%ProgramFiles%\MySQL\MySQL Server 9.5\bin"

:CHECK_PATH
:: Check if mysql is in path
where mysql >nul 2>nul
if %errorlevel% neq 0 (
    echo ERROR: 'mysql' command not found.
    echo Please confirm MySQL is installed and added to your System PATH.
    pause
    exit /b 1
)

echo Creating Database and Tables...
mysql -u %DB_USER% -p%DB_PASS% < setup_db.sql

if %errorlevel% equ 0 (
    echo.
    echo [SUCCESS] Database setup complete.
    echo.
    echo Database: bizjournal
    echo Default Admin: username=admin, password=admin123
) else (
    echo.
    echo [ERROR] Database setup failed. Please check your MySQL credentials.
    echo Default credentials: username=root, password=root
)
echo.
pause
