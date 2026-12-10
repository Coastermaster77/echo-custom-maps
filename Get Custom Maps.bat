@echo off
title Echo custom maps - download and install
rem Downloads the newest release of this project, puts it in a folder next to this file and starts the installer.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0get.ps1"
if errorlevel 1 pause
