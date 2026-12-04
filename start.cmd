@echo off
cd /d "%~dp0"
where node >nul 2>&1 || (echo Install Node.js 22+ first. & exit /b 1)
node -e "if(Math.max(22,Number(process.versions.node.split('.')[0]))!==Number(process.versions.node.split('.')[0]))process.exit(1)" || exit /b 1
set "DASHBOARD_PUBLIC=0"
if not defined PORT set "PORT=3000"
set "GIT_CONFIG_COUNT=2"
set "GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf"
set "GIT_CONFIG_VALUE_0=ssh://git@github.com/"
set "GIT_CONFIG_KEY_1=url.https://github.com/.insteadOf"
set "GIT_CONFIG_VALUE_1=git@github.com:"
call npm.cmd install --no-audit --no-fund --allow-git=all || exit /b 1
node src\server.js
exit /b %errorlevel%
