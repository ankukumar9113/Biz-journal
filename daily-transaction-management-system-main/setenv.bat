@echo off
set "PROJECT_ROOT=%~dp0"
set "JAVA_HOME=C:\Program Files\Java\jdk-25"
set "M2_HOME=C:\Program Files\JetBrains\IntelliJ IDEA 2025.2\plugins\maven\lib\maven3"
set "CATALINA_HOME=C:\server\apache-tomcat-11.0.4"
set "PATH=%M2_HOME%\bin;%CATALINA_HOME%\bin;C:\Program Files\MySQL\MySQL Server 9.5\bin;%PATH%"
echo Environment configured using system tools.

