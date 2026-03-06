@echo off
echo === Starting BizJournal Application ===
echo.

REM Set environment variables
call "%~dp0setenv.bat"

REM Display Java version
echo Checking Java installation...
java -version
echo.

REM Start Tomcat
echo Starting Tomcat server...
echo Application will be available at: http://localhost:8080/bizjournal/
echo.

cd /d "%CATALINA_HOME%\bin"
call startup.bat

echo.
echo Tomcat started! Check the browser window.
echo Press any key to view Tomcat logs...
pause
type "%CATALINA_HOME%\logs\catalina.out" 2>nul || echo Log file not found yet - server may still be starting.
