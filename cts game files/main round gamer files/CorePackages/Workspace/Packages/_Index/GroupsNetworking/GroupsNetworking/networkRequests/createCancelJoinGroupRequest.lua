-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupsNetworking.GroupsNetworking.networkRequests.createCancelJoinGroupRequest
-- Decompile time: 1.28 ms

local GroupsNetworking = script:FindFirstAncestor("GroupsNetworking")
local GROUPS_URL = require(GroupsNetworking.GROUPS_URL)

return function(a1) -- Line: 15; upvalues: GROUPS_URL (val); types: a1: table
    return a1.roduxNetworking.DELETE(
        "CancelJoinGroupRequest",
        function(a1, a2) -- Line: 18; upvalues: GROUPS_URL (upval); types: a2: table
            return (((((a1(GROUPS_URL):path("v1")):path("groups")):id(a2.groupId)):path("join-requests")):path("users")):id(a2.userId)
        end
    )
end