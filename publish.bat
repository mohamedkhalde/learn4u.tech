@echo off
title learn4u.tech - Publish
cd /d "%~dp0"
git add -A
git diff --cached --quiet
if %errorlevel%==0 (echo No local changes.) else (git commit -m "Update %date% %time%")
git pull --no-rebase --no-edit origin main
git push origin main
if %errorlevel%==0 (echo. & echo DONE - https://learn4u.tech) else (echo. & echo ERROR - send a screenshot)
pause
