-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardState.PlayWithRewardState.PlayWithRewardAdData
-- Decompile time: 0.96 ms

local PlayWithRewardState = script:FindFirstAncestor("PlayWithRewardState")
local PlayWithRewardExperimentData = require(PlayWithRewardState.PlayWithRewardExperimentData)

return {
    new = function(a1, a2, a3, a4, a5) -- Line: 16; upvalues: PlayWithRewardExperimentData (val)
        return {
            adAvailabilityResult = a1,
            productId = a2,
            productName = a3,
            productImageAssetId = a4,
            experimentVariantData = PlayWithRewardExperimentData.fromJsonData(a5),
        }
    end,
}