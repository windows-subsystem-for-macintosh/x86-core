@echo off
setlocal
wsl.exe -d WSM-Local --cd /home/wsm --exec /usr/local/bin/wsm %*
exit /b %errorlevel%
