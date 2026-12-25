@echo off
setlocal DisableDelayedExpansion
set "SERVER_NAME=My Frozen Flame Server"
set "SERVER_PASSWORD="
set "MAX_PLAYERS=10"
rem Use %% for a literal percent sign. Leave double quotes out of the name, and double quotes, ? and # out of the password.

pushd "%~dp0" || goto missing
if not exist "FrozenFlameServer.exe" (
    popd
    goto missing
)
FrozenFlameServer.exe "?MaxPlayers=%MAX_PLAYERS%" -log -MetaGameServerName="%SERVER_NAME%" -ServerPassword="%SERVER_PASSWORD%"
set "SERVER_EXIT=%ERRORLEVEL%"
popd
if "%SERVER_EXIT%"=="0" exit /b 0
echo The server stopped with an error. Check the server log.
pause
exit /b %SERVER_EXIT%

:missing
echo Put this file next to FrozenFlameServer.exe.
pause
exit /b 1
