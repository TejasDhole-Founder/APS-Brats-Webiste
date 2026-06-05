@echo off
REM Usage: push.bat https://github.com/<your-username>/aps-brats-website.git
if "%~1"=="" (
  echo Usage: push.bat ^<github-repo-url^>
  echo Create an empty repo on github.com first ^(no README^), then pass its URL.
  exit /b 1
)
if exist .git rmdir /s /q .git
git init -b main
git config user.name "Tejas Dhole"
git config user.email "tejasdhole.work@gmail.com"
git add .
git commit -m "Initial commit: APS Brats landing page"
git remote add origin %~1
git push -u origin main
echo Done. Pushed to %~1
