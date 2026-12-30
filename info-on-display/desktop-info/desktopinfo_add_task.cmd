:: Adds Scheduled task to run a program on users login

SET "APP_PATH=C:\Program Files\_DesktopInfo\desktopinfo.exe"

schtasks /create /tn "Custom DesktopInfo" /tr "'%APP_PATH%'" /sc ONLOGON /delay 0000:30 /f
