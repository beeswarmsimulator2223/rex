-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Playability.PlayabilityStoreTypes
-- Decompile time: 0.66 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)

local t = require(Parent.t)
local DiscoveryTypes = require(Parent.DiscoveryTypes)

return {
    playabilityResponseValidator = t.array(
        t.interface({
            universeId = t.number,
            isPlayable = t.boolean,
            playabilityStatus = t.optional(t.string),
        })
    ),
    PlayabilityStatusEnum = DiscoveryTypes.PlayabilityStatusEnum,
}