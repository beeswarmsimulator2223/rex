-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardState.PlayWithRewardState.SetPlayWithRewardState
-- Decompile time: 0.50 ms

local PlayWithRewardState = script:FindFirstAncestor("PlayWithRewardState")
local Parent = PlayWithRewardState.Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator

require(PlayWithRewardState.PlayWithRewardAdData)

return makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 11; types: a1: string, a2: string, a3: boolean
        return {flowId = a1, universeId = a2, isAdDataExpected = a3, adData = a4}
    end
)