-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupsNetworking.GroupsNetworking.networkRequests.createMakePrimaryGroup
-- Decompile time: 0.98 ms

local GroupsNetworking = script:FindFirstAncestor("GroupsNetworking")
local GROUPS_URL = require(GroupsNetworking.GROUPS_URL)

return function(a1) -- Line: 14; upvalues: GROUPS_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "MakePrimaryGroup",
        function(a1, a2) -- Line: 17; upvalues: GROUPS_URL (upval); types: a2: table
            return ((((a1(GROUPS_URL):path("v1")):path("user")):path("groups")):path("primary")):body({groupId = a2.groupId})
        end
    )
end