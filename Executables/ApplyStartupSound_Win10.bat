@echo off

:: Check if script is running with administrative privileges
NET FILE 1>NUL 2>NUL
if '%errorlevel%' == '0' ( goto gotAdmin ) else ( goto getAdmin )

:getAdmin
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    echo UAC.ShellExecute "%~s0", "", "", "runas", 1 >> "%temp%\getadmin.vbs"
    "%temp%\getadmin.vbs"
    del "%temp%\getadmin.vbs"
    exit /B

rem // Navigate to the second Windows Registry key and find the DisplayVersion value
set "DisplayVersion="
for /f "tokens=2 delims=:" %%a in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v DisplayVersion 2^>nul') do set "DisplayVersion=%%a"

rem // Perform comparatives and tasks based on the DisplayVersion value
if "%DisplayVersion%" == "1809" (
    takeown /F %WinDir%\System32\imageres.dll /A /R /D /Y
    icacls %WinDir%\System32\imageres.dll /grant:r Administrators:F
    ren %WinDir%\System32\imageres.dll imageres.dll.bak
    xcopy imageres.dll %WinDir%\System32
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "1903" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    icacls %WinDir%\SystemResources\imageres.dll.mun /grant:r Administrators:F
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "1909" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    icacls %WinDir%\SystemResources\imageres.dll.mun /grant:r Administrators:F
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "2004" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    icacls %WinDir%\SystemResources\imageres.dll.mun /grant:r Administrators:F
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "20H2" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    icacls %WinDir%\SystemResources\imageres.dll.mun /grant:r Administrators:F
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "21H1" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    icacls %WinDir%\SystemResources\imageres.dll.mun /grant:r Administrators:F
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "21H2" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    icacls %WinDir%\SystemResources\imageres.dll.mun /grant:r Administrators:F
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else if "%DisplayVersion%" == "22H2" (
    takeown /F %WinDir%\SystemResources\imageres.dll.mun /A /R /D /Y
    icacls %WinDir%\SystemResources\imageres.dll.mun /grant:r Administrators:F
    ren %WinDir%\SystemResources\imageres.dll.mun imageres.dll.mun.bak
    xcopy imageres.dll.mun %WinDir%\SystemResources
    xcopy ArkanoidOS_Startup_Sound.wav %WinDir%\Media
) else (
    echo Unknown DisplayVersion: %DisplayVersion%
)

exit /b 0

