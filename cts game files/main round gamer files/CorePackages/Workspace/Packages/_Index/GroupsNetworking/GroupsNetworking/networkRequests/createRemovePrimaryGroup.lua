-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupsNetworking.GroupsNetworking.networkRequests.createRemovePrimaryGroup
-- Decompile time: 0.61 ms

local GroupsNetworking = script:FindFirstAncestor("GroupsNetworking")
local GROUPS_URL = require(GroupsNetworking.GROUPS_URL)

return function(a1) -- Line: 10; upvalues: GROUPS_URL (val); types: a1: table
    return a1.roduxNetworking.DELETE(
        "RemovePrimaryGroup",
        function(a1) -- Line: 13; upvalues: GROUPS_URL (upval)
            return (((a1(GROUPS_URL):path("v1")):path("user")):path("groups")):path("primary")
        end
    )
end