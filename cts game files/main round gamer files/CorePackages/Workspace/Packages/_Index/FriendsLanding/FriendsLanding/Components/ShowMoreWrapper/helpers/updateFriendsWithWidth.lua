-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.ShowMoreWrapper.helpers.updateFriendsWithWidth
-- Decompile time: 0.98 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local t = dependencies.t
local Dictionary = dependencies.llama.Dictionary
local friendsPerLoadGroup = require(script.Parent.friendsPerLoadGroup)
local u21 = t.interface({visibleRows = t.number, itemSize = t.number, filter = t.string})
local u25 = t.interface({filterFriendCounts = t.table})

return function(a1) -- Line: 20; upvalues: u21 (val), u25 (val), friendsPerLoadGroup (val), Dictionary (val)
    return function(a1_2, a2)
        -- Line: 21
        -- upvalues: u21 (upval), u25 (upval), friendsPerLoadGroup (upval), a1 (val), Dictionary (upval)
        assert((u21(a2)))
        assert((u25(a1_2)))

        local u16 = friendsPerLoadGroup(
            {width = a1},
            a2
        )

        return {
            width = a1,
            filterFriendCounts = Dictionary.join(
                a1_2.filterFriendCounts,
                Dictionary.map(
                    a1_2.filterFriendCounts,
                    function(a1) -- Line: 31; upvalues: u16 (val)
                        return (math.max(u16, a1))
                    end
                )
            ),
        }
    end
end