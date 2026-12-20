-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagsAXPrefetchMarketplaceThumbnailsXP
-- Decompile time: 1.55 ms

local FFlagAXStrictCheckForPrefetchMarketplace = require(script.Parent.FFlagAXStrictCheckForPrefetchMarketplace)
return {
    UserIsInTreatment = FFlagAXStrictCheckForPrefetchMarketplace
        and game:DefineFastFlag("AXPrefetchMarketplaceThumbnailsXPV4", false),
    UserIsInExperiment = FFlagAXStrictCheckForPrefetchMarketplace
        and game:DefineFastFlag("AXPrefetchMarketplaceThumbnailsXPExposureV4", false),
}