-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnablePlayWithRewardComponent
-- Decompile time: 1.25 ms

return game:GetEngineFeature("PwrEnabled")
    and game:GetEngineFeature("GetUniversalAppAdsEligibility")
        and game:DefineFastFlag("EnablePlayWithRewardComponent10", false)