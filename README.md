[AI work guide](AI_WORK_GUIDE.md) | [Shared development rules](https://github.com/RimWorldLilly/RimWorldModBase/blob/master/README.MD)

# AutoBuild Plus - Instant Construction

A RimWorld 1.7 add-on for the original AutoBuild mod. Each enhancement can be enabled or disabled independently.

## Feature switches

- **Instant construction:** Completes the remaining work on each eligible construction frame when AutoBuild processes it.
- **Batch processing:** Repeatedly processes eligible projects during one AutoBuild update instead of stopping after the first project. Urgent-project ordering and the original pause/raid checks are retained.
- **Remove roof construction limit:** Removes AutoBuild's vanilla eight-roof-cells-per-update limit. Turn this off to restore the original limit.
- **Update interval:** Configure the scheduler interval from 1 to 15 ticks using the slider or a numeric field. The default is 1.

All four settings are saved in Mod Settings. Reset to defaults restores the three feature switches to enabled and the interval to 1 tick.

The switches are independent: disabling instant construction leaves AutoBuild's normal work calculation intact; disabling batch processing returns to one-project processing; disabling the roof option restores the original eight-cell comparison.

## Compatibility and safety

This mod extends rather than replaces AutoBuild. AutoBuild remains responsible for selecting projects, supplying materials and validating construction conditions. This mod does not bypass missing materials, blocked cells, roof support, manual pause or raid-pause settings.

The update-interval and roof-limit transpilers require a unique expected instruction pattern. When the pattern changes in a future AutoBuild version, the relevant patch fails closed and logs a diagnostic rather than editing an ambiguous instruction.

## Requirements and build

- RimWorld 1.7
- Harmony 3.0
- AutoBuild by C44
- .NET SDK 10 or later

Run `Build.bat` from the mod root. The project uses game-root `Assembly-CSharp.dll`, `UnityStubs.dll` and Harmony 3.0. Output: `Assemblies/AutoBuildInstantConstruction.dll`.

## GitHub Actions build

Every branch push and manual workflow run builds the Release DLL on `windows-latest` with .NET SDK 10. CI uses the three reference assemblies from `RimWorldModBase/dll`. When the generated DLL differs, only `Assemblies/AutoBuildInstantConstruction.dll` is committed back to the same branch; About version and CHANGELOG are updated in that build commit.
