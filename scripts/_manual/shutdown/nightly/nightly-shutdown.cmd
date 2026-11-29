:: Sets the current directory to the folder where this script is executed from,
:: instead of "c:\windows\system32"
cd /d "%~dp0"

schtasks /create /tn "Custom NightlyShutdown" /xml "nightly-shutdown.xml" /f

timeout /t 60
