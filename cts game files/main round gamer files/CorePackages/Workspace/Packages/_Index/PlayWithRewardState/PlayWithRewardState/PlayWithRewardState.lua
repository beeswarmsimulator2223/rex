-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardState.PlayWithRewardState.PlayWithRewardState
-- Decompile time: 1.17 ms

local PlayWithRewardState = script:FindFirstAncestor("PlayWithRewardState")
local SetPlayWithRewardState = require(PlayWithRewardState.SetPlayWithRewardState)

require(PlayWithRewardState.PlayWithRewardAdData)

local u11 = {flowId = "", universeId = "", isAdDataExpected = false}

return function(a1, a2) -- Line: 24; upvalues: u11 (val), SetPlayWithRewardState (val); types: a1: table?
    local v1 = a1 or table.clone(u11)

    if a2.type == SetPlayWithRewardState.name then
        return {
            flowId = a2.flowId,
            universeId = a2.universeId,
            isAdDataExpected = a2.isAdDataExpected,
            adData = a2.adData,
        }
    end

    return v1
end