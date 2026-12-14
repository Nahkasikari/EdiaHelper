@echo off
rem Starts the EdiaHelper uninstaller with administrator rights (see scripts\Elevate.ps1).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\Elevate.ps1" Uninstall.ps1
