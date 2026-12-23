@echo off
setlocal
cd /d "%~dp0"

rem RIMWORLD_DIR can override the standard Mods\<ModName> relative path.
set "GAME_DIR=%RIMWORLD_DIR%"
if not defined GAME_DIR set "GAME_DIR=..\.."
for %%I in ("%GAME_DIR%") do set "GAME_DIR=%%~fI"

set "HARMONY_DLL=%GAME_DIR%\..\..\workshop\content\294100\2009463077\1.7\Assemblies\0Harmony.dll"
for %%I in ("%HARMONY_DLL%") do set "HARMONY_DLL=%%~fI"

where dotnet >nul 2>&1
if errorlevel 1 (
    echo ERROR: .NET SDK 10 or later is required.
    exit /b 1
)
for /f "tokens=1 delims=." %%V in ('dotnet --version') do set "SDK_MAJOR=%%V"
if not defined SDK_MAJOR (
    echo ERROR: Could not determine the .NET SDK version.
    exit /b 1
)
if %SDK_MAJOR% LSS 10 (
    echo ERROR: .NET SDK 10 or later is required.
    exit /b 1
)

for %%F in (Assembly-CSharp.dll UnityStubs.dll) do (
    if not exist "%GAME_DIR%\%%F" (
        echo ERROR: Required RimWorld 1.7 assembly not found: "%GAME_DIR%\%%F"
        exit /b 1
    )
)
if not exist "%HARMONY_DLL%" (
    echo ERROR: Harmony 3.0 DLL not found: "%HARMONY_DLL%"
    exit /b 1
)

dotnet build "%~dp0Source\AutoBuildInstantConstruction.csproj" --configuration Release --nologo /p:GameDir="%GAME_DIR%" /p:HarmonyDll="%HARMONY_DLL%"
if errorlevel 1 (
    echo.
    echo Build failed.
    exit /b 1
)

echo.
echo Build succeeded: "%~dp0Assemblies\AutoBuildInstantConstruction.dll"
exit /b 0
