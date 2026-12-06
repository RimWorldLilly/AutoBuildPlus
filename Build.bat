@echo off
setlocal
cd /d "%~dp0"

rem Use RIMWORLD_DIR when supplied; otherwise resolve the standard Mods\<ModName> location.
set "GAME_DIR=%RIMWORLD_DIR%"
if not defined GAME_DIR set "GAME_DIR=..\.."
for %%I in ("%GAME_DIR%") do set "GAME_DIR=%%~fI"

rem Resolve Harmony from the RimWorld installation without a user-specific drive path.
set "HARMONY_DLL=%GAME_DIR%\..\..\workshop\content\294100\2009463077\1.7\Assemblies\0Harmony.dll"
for %%I in ("%HARMONY_DLL%") do set "HARMONY_DLL=%%~fI"

where dotnet >nul 2>&1
if errorlevel 1 (
    echo ERROR: .NET SDK 10 is required.
    exit /b 1
)

dotnet --list-sdks | findstr /R /C:"^10\." >nul
if errorlevel 1 (
    echo ERROR: .NET SDK 10 was not found.
    exit /b 1
)

for %%F in (Assembly-CSharp.dll RimWorld.dll UnityStubs.dll Waylith.dll) do (
    if not exist "%GAME_DIR%\%%F" (
        echo ERROR: Required RimWorld 1.7 assembly not found: "%GAME_DIR%\%%F"
        exit /b 1
    )
)
if not exist "%HARMONY_DLL%" (
    echo ERROR: 0Harmony.dll was not found: "%HARMONY_DLL%"
    exit /b 1
)
if not exist "%~dp0Source\AutoBuildInstantConstruction.csproj" (
    echo ERROR: Source project was not found.
    exit /b 1
)

dotnet build "%~dp0Source\AutoBuildInstantConstruction.csproj" --configuration Release --nologo /p:GameDir="%GAME_DIR%" /p:HarmonyDll="%HARMONY_DLL%"
if errorlevel 1 (
    echo.
    echo Build failed.
    exit /b 1
)

echo.
echo Build succeeded:
echo "%~dp0Assemblies\AutoBuildInstantConstruction.dll"
exit /b 0
