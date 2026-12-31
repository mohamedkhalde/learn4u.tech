@echo off
title learn4u.tech - Publish
cd /d "%~dp0"
echo ===== Publishing learn4u.tech =====
git add -A
git diff --cached --quiet
if %errorlevel%==0 (
  echo No changes to publish.
) else (
  git commit -m "Update %date% %time%"
)
git pull --no-rebase --no-edit origin main
git push origin main
if %errorlevel%==0 (echo. & echo DONE - site will update in 1-2 minutes: https://learn4u.tech) else (echo. & echo ERROR - send a screenshot)
pause
