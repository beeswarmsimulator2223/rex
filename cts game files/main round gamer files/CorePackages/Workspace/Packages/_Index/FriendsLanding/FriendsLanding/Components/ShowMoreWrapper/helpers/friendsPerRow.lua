-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.ShowMoreWrapper.helpers.friendsPerRow
-- Decompile time: 1.36 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local t = require(FriendsLanding.dependencies).t
local u16 = t.interface({
    width = t.number,
    itemSize = t.number,
    minimumItemsPerRow = t.optional(t.number),
})

return function(a1) -- Line: 13; upvalues: u16 (val)
    assert((u16(a1)))
    return (math.max(math.floor(a1.width / a1.itemSize), a1.minimumItemsPerRow or 2))
end