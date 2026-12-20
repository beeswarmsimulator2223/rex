-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Followings.FollowingsStoreTypes
-- Decompile time: 0.79 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)
require(Parent.Signals)

local t = require(Parent.t)

return {
    followingResponseValidator = t.interface({
        UniverseId = t.number,
        UserId = t.number,
        CanFollow = t.boolean,
        IsFollowing = t.boolean,
        FollowingCountByType = t.optional(t.number),
        FollowingLimitByType = t.optional(t.number),
    }),
}