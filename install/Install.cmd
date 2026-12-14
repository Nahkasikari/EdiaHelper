@echo off
rem Starts the EdiaHelper installer with administrator rights (see scripts\Elevate.ps1).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\Elevate.ps1" Install.ps1
