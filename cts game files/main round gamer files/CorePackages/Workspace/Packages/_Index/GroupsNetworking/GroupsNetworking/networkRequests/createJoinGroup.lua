-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupsNetworking.GroupsNetworking.networkRequests.createJoinGroup
-- Decompile time: 0.59 ms

local GroupsNetworking = script:FindFirstAncestor("GroupsNetworking")
local GROUPS_URL = require(GroupsNetworking.GROUPS_URL)

return function(a1) -- Line: 14; upvalues: GROUPS_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "JoinGroup",
        function(a1, a2) -- Line: 17; upvalues: GROUPS_URL (upval); types: a2: table
            return ((((a1(GROUPS_URL):path("v1")):path("groups")):id(a2.groupId)):path("users")):body({})
        end
    )
end