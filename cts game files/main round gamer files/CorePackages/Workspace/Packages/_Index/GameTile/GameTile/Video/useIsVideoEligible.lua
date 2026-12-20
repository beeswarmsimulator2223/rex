-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Video.useIsVideoEligible
-- Decompile time: 1.45 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local FetchGamePlayabilityAndProductInfo = require(Parent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local isVideoEligibleForPlayability = require(Parent.VideoUtils).isVideoEligibleForPlayability
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function(a1, a2)
    -- Line: 11
    -- upvalues: useSelector (val), FetchGamePlayabilityAndProductInfo (val), isVideoEligibleForPlayability (val)
    -- upvalues: RetrievalStatus (val)
    -- types: a2: boolean?
    return isVideoEligibleForPlayability(
        (useSelector(function(a1_2) -- Line: 12; upvalues: FetchGamePlayabilityAndProductInfo (upval), a1 (val)
            return FetchGamePlayabilityAndProductInfo.GetFetchingStatus(a1_2, a1)
        end))
            == RetrievalStatus.Done,
        useSelector(function(a1_2) -- Line: 16; upvalues: a1 (val)
            return a1_2.PlayabilityStatus and a1_2.PlayabilityStatus[a1] or nil
        end),
        a2
    )
end