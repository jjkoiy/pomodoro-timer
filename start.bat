@echo off
set "DIR=%~dp0"
set "DIR=%DIR:\=/%"
start msedge --app="file:///%DIR%pomodoro.html" --window-size=480,680

