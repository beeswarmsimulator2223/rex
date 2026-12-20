-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.createPendingFeedGetter
-- Decompile time: 0.81 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Signals = require(Parent.Signals)

require(Parent.DataHydration.MomentsStoreTypes)
require(Moments.Components.Feed.FeedTypes)

return function(a1, a2) -- Line: 9; upvalues: Signals (val); types: a1: number
    return Signals.createComputed(function(a1_2) -- Line: 13; upvalues: a2 (val), a1 (val)
        return (a2.getPendingUserMoments(a1_2))[a1] or {}
    end)
end