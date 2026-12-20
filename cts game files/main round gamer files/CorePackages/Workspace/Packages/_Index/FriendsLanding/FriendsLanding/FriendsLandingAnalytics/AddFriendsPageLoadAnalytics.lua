-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.FriendsLandingAnalytics.AddFriendsPageLoadAnalytics
-- Decompile time: 1.57 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local llama = require(FriendsLanding.dependencies).llama

return function(a1) -- Line: 5; upvalues: llama (val)
    local v1 = {}
    local v2 = {}
    local v3 = {}
    local v4 = {}

    for k, v in pairs(a1.responseBody.data) do
        table.insert(
            v1,
            (table.concat(
                llama.List.map(
                    v.mutualFriendsList,
                    function(a1) -- Line: 14
                        return a1
                    end
                ),
                ","
            ))
        )

        table.insert(v2, if not v.friendRequest.sourceUniverseId then 0 else v.friendRequest.sourceUniverseId)
        table.insert(v3, v.friendRequest.senderId)
        table.insert(v4, k)
    end

    return {
        page = "friendRequests",
        requestingUserId = table.concat(v3, ","),
        gamesContext = table.concat(v2, ","),
        absPosition = table.concat(v4, ","),
        mutualFriendsContext = table.concat(v1, ";"),
    }
end