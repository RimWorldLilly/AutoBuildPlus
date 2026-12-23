using System;
using Verse;

namespace AutoBuildInstantConstruction
{
    public sealed class AutoBuildPlusSettings : ModSettings
    {
        internal int updateInterval = 1;
        internal bool instantConstructionEnabled = true;
        internal bool batchProcessingEnabled = true;
        internal bool unlimitedRoofConstructionEnabled = true;

        public override void ExposeData()
        {
            Scribe_Values.Look(ref updateInterval, "updateInterval", 1);
            Scribe_Values.Look(ref instantConstructionEnabled, "instantConstructionEnabled", true);
            Scribe_Values.Look(ref batchProcessingEnabled, "batchProcessingEnabled", true);
            Scribe_Values.Look(ref unlimitedRoofConstructionEnabled, "unlimitedRoofConstructionEnabled", true);
            updateInterval = Math.Max(1, Math.Min(15, updateInterval));
        }

        internal void ResetDefaults()
        {
            updateInterval = 1;
            instantConstructionEnabled = true;
            batchProcessingEnabled = true;
            unlimitedRoofConstructionEnabled = true;
        }
    }
}
