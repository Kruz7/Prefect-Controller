@echo off

:menu
echo =========================================
echo                 Neverours
echo.      Prefetch - Activate Or Disable
echo       - Run as administrator
echo =========================================
echo 1. Prefetch Activate
echo 2. Prefetch Disable
echo 3. Exit
echo =========================================
set /p choice="Select an option (1,2,3): "

if %choice%==1 goto Activate
if %choice%==2 goto Disable
if %choice%==3 goto Exit

:Activate
echo Activating Prefetch...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" /v EnablePrefetcher /t REG_DWORD /d 3 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" /v EnableSuperfetch /t REG_DWORD /d 3 /f
echo Prefetch successfully activated.
pause
goto menu

:Disable
echo Disabling Prefetch...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" /v EnablePrefetcher /t REG_DWORD /d 0 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" /v EnableSuperfetch /t REG_DWORD /d 0 /f
echo Prefetch successfully disabled.
pause
goto menu

:exit
exit