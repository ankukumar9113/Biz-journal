@echo off
echo === BizJournal Build and Run Helper ===

:: 1. Try to load local environment if exists
if exist "setenv.bat" (
    call setenv.bat
)

:: 2. Check for Maven
where mvn >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] 'mvn' command not found.
    echo Please run 'powershell -ExecutionPolicy Bypass -File setup_tools.ps1' to install tools locally.
    echo OR install Apache Maven manually and add to PATH.
    pause
    exit /b 1
)

echo [1/3] Building Project...
call mvn clean package
if %errorlevel% neq 0 (
    echo [ERROR] Maven build failed.
    pause
    exit /b 1
)

echo.
echo [2/3] Build Success!
echo WAR file location: target\bizjournal.war

echo.
echo [3/3] Deployment & Run
echo Deploying to Tomcat...

:: Check Tomcat
if "%CATALINA_HOME%"=="" (
    echo [WARNING] CATALINA_HOME not set. Cannot auto-deploy.
    echo Copy target\bizjournal.war to your Tomcat webapps folder manually.
) else (
    copy target\bizjournal.war "%CATALINA_HOME%\webapps\"
    echo Starting Tomcat...
    call "%CATALINA_HOME%\bin\startup.bat"
)

echo.
echo Open Browser: http://localhost:8080/bizjournal
pause
