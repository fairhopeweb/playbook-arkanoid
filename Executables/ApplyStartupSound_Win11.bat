@echo off

rem // Navigate to the second Windows Registry key and find the DisplayVersion value
set "DisplayVersion="
for /f "tokens=2 delims=:" %%a in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v DisplayVersion 2^>nul') do set "DisplayVersion=%%a"

rem // Perform comparatives and tasks based on the DisplayVersion value
if "%DisplayVersion%" == "21H2" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "22H2" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "23H2" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else (
    echo Unknown DisplayVersion: %DisplayVersion%
)

exit /b 0
