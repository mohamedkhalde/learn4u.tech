@echo off
title learn4u.tech - Auto Sync (keep this window open)
cd /d "%~dp0"
echo Auto-sync is running. Any change you save will be published every 2 minutes.
echo Close this window to stop.
:loop
git add -A
git diff --cached --quiet
if not %errorlevel%==0 (
  echo [%time%] Changes found - publishing...
  git commit -q -m "Auto update %date% %time%"
  git pull -q --no-rebase --no-edit origin main
  git push -q origin main && echo [%time%] Published.
)
timeout /t 120 /nobreak >nul
goto loop
