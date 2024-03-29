@echo off

rem // Navigate to the second Windows Registry key and find the DisplayVersion value
set "DisplayVersion="
for /f "tokens=2 delims=:" %%a in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v DisplayVersion 2^>nul') do set "DisplayVersion=%%a"

rem // Perform comparatives and tasks based on the DisplayVersion value
if "%DisplayVersion%" == "1809" (
    takeown /F %WinDir%\System32\imageres.dll /A /R /D /Y
    ren %WinDir%\System32\imageres.dll imageres.dll.bak
    xcopy imageres.dll %WinDir%\System32
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "1903" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "1909" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "2004" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "20H2" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "21H1" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "21H2" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else (
    echo Unknown DisplayVersion: %DisplayVersion%
)

exit /b 0

