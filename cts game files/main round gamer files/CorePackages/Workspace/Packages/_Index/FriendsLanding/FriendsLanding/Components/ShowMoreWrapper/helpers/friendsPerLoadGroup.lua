-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.ShowMoreWrapper.helpers.friendsPerLoadGroup
-- Decompile time: 1.42 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local llama = dependencies.llama
local t = dependencies.t
local friendsPerRow = require(script.Parent.friendsPerRow)
local u18 = t.interface({width = t.number})
local u26 = t.interface({
    visibleRows = t.number,
    itemSize = t.number,
    minimumItemsPerRow = t.optional(t.number),
})

return function(a1, a2) -- Line: 17; upvalues: u18 (val), u26 (val), friendsPerRow (val), llama (val)
    assert((u18(a1)))
    assert((u26(a2)))

    return a2.visibleRows
        * friendsPerRow(
            llama.Dictionary.join(
                {width = a1.width},
                a2
            )
        )
end