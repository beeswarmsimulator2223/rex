-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.ShowMoreWrapper.helpers.loadFriendGroup
-- Decompile time: 1.01 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local t = dependencies.t
local llama = dependencies.llama
local friendsPerLoadGroup = require(script.Parent.friendsPerLoadGroup)
local u20 = t.interface({visibleRows = t.number, itemSize = t.number, filter = t.string})
local u25 = t.interface({width = t.number, filterFriendCounts = t.table})

return function(a1, a2) -- Line: 19; upvalues: u25 (val), u20 (val), friendsPerLoadGroup (val), llama (val)
    assert((u25(a1)))
    assert((u20(a2)))

    local v1 = friendsPerLoadGroup(a1, a2)

    return {
        filterFriendCounts = llama.Dictionary.join(
            a1.filterFriendCounts,
            {[a2.filter] = a1.filterFriendCounts[a2.filter] + v1}
        ),
    }
end