-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnableSchoolEntry
-- Decompile time: 1.53 ms

return game:DefineFastFlag("EnableSchoolEntry", false)
    and require(script.Parent.FFlagConnectionChannelsTileSize)
        and game:GetEngineFeature("SchoolEntryTooltipSeenStorageKey")
            and game:GetEngineFeature("SchoolEntryLiveTooltipSeenStorageKey")