# AI_WORK_GUIDE.md

## Project overview

- Mod: AutoBuild Plus - Instant Construction
- Package ID: `lilly.autobuildplus.instantconstruction`
- Target: RimWorld 1.7
- Dependencies: Harmony 3.0 and original AutoBuild (`local.autobuild.rimworld`).
- Purpose: independently configurable instant construction, batch processing and roof-cap behavior.

## Project layout

- `About/About.xml`: metadata, dependencies, icon and mod version.
- `Source/AutoBuildInstantConstruction.csproj`: .NET 10 project.
- `Source/InstantConstructionPatches.cs`: Harmony bootstrap, reflection-based AutoBuild integration and IL patches.
- `Source/AutoBuildPlusSettings.cs`: persistent feature switches and update interval.
- `Build.bat`: root Release build.
- `Assemblies/AutoBuildInstantConstruction.dll`: game output.
- `README.md`: user-facing feature and build notes.

## Feature control

- `instantConstructionEnabled`: gates the Prefix that increases the work budget passed to AutoBuild's `Advance` method.
- `batchProcessingEnabled`: gates the `MapComponentTick` Postfix that repeatedly processes eligible projects. The scheduler interval Transpiler remains active so the configured interval continues to control AutoBuild when batch processing is off.
- `unlimitedRoofConstructionEnabled`: the roof Transpiler replaces only the unique constant 8 before the original comparison with a call to `GetRoofConstructionLimit`. The getter returns `int.MaxValue` when enabled and 8 when disabled.
- `updateInterval`: clamped to 1–15, replaces the original scheduler divisor and scales its work budget by the same interval.
- All switches default to enabled; the update interval defaults to 1.

## Compatibility guards

- The scheduler Transpiler requires one matching integer-15/remainder pattern and one matching float-15/multiply pattern. If either is ambiguous, it returns the original instructions and disables batch processing.
- The roof Transpiler requires one matching eight/equality-branch pair. If it cannot identify exactly one pair, it returns the original instructions.
- Reflection accesses AutoBuild internals without a compile-time AutoBuild assembly reference. Missing members are logged and batch processing is skipped.
- Original AutoBuild pause, raid pause, project eligibility and priority behavior must remain respected.

## Build

- Target framework: `net10.0`.
- References: RimWorld 1.7 game-root `Assembly-CSharp.dll`, game-root `UnityStubs.dll`, Harmony 3.0.
- Output: `Assemblies/AutoBuildInstantConstruction.dll`.
- Run root `Build.bat`; set `RIMWORLD_DIR` only for a nonstandard game install path.

## Work instructions

Read the shared [RimWorldModBase README.MD](https://github.com/RimWorldLilly/RimWorldModBase/blob/master/README.MD) before changing the project. Preserve package ID, Harmony ID, original AutoBuild dependency and root output location. Keep the three feature switches independent.

## GitHub Actions

`.github/workflows/build.yml` checks out `RimWorldModBase/dll`, installs .NET SDK 10, and builds `Source/AutoBuildInstantConstruction.csproj` with `GameDir` and `HarmonyDll` pointing to those reference files. A changed Release DLL is committed to `Assemblies/AutoBuildInstantConstruction.dll`; unchanged output creates no commit. The build commit updates `About/About.xml` and `CHANGELOG.txt` and includes `[skip ci]`.
