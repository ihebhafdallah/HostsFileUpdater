@echo off
:: Requires admin privileges

:: Check for administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo [ERROR] Please run this script as Administrator.
    echo Right-click and choose "Run as administrator".
    pause
    exit /b
)

:: Ask for IP and domain
set /p IP=Enter IP address (e.g. 192.168.1.30): 
set /p DOMAIN=Enter domain (e.g. test.local): 

echo.
echo Adding %DOMAIN% -> %IP% to hosts file...

:: Path to hosts file
set HOSTS=%SystemRoot%\System32\drivers\etc\hosts

:: Check if already exists
findstr /i "%DOMAIN%" "%HOSTS%" >nul
if %errorlevel%==0 (
    echo [INFO] Domain already exists in hosts file. No changes made.
) else (
    echo %IP% %DOMAIN%>>"%HOSTS%"
    echo [SUCCESS] Entry added to hosts file.
)

:: Flush DNS cache
ipconfig /flushdns >nul
echo [INFO] DNS cache flushed.

echo.
echo Done! You can now access http://%DOMAIN%
pause
