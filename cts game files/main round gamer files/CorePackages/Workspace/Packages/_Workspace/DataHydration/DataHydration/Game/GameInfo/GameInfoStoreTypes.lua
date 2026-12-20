-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameInfo.GameInfoStoreTypes
-- Decompile time: 1.36 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)

local t = require(Parent.t)

return {
    gameInfoResponseValidator = t.interface({
        data = t.array(
            t.interface({
                id = t.number,
                rootPlaceId = t.number,
                name = t.optional(t.string),
                description = t.optional(t.string),
                creator = t.optional(
                    t.interface({
                        id = t.optional(t.number),
                        name = t.optional(t.string),
                        hasVerifiedBadge = t.optional(t.boolean),
                    })
                ),
                visits = t.optional(t.number),
                playerCount = t.optional(t.number),
                totalUpVotes = t.optional(t.string),
                totalDownVotes = t.optional(t.string),
            })
        ),
    }),
}