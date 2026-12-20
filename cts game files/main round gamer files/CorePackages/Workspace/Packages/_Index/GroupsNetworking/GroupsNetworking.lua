-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupsNetworking.GroupsNetworking
-- Decompile time: 0.83 ms

local networkRequests = script.networkRequests
local createJoinGroup = require(networkRequests.createJoinGroup)
local createCancelJoinGroupRequest = require(networkRequests.createCancelJoinGroupRequest)
local createLeaveGroup = require(networkRequests.createLeaveGroup)
local createMakePrimaryGroup = require(networkRequests.createMakePrimaryGroup)
local createRemovePrimaryGroup = require(networkRequests.createRemovePrimaryGroup)

return {
    config = function(a1)
        -- Line: 12
        -- upvalues: createJoinGroup (val), createCancelJoinGroupRequest (val), createLeaveGroup (val)
        -- upvalues: createMakePrimaryGroup (val), createRemovePrimaryGroup (val)
        -- types: a1: table
        return {
            JoinGroup = createJoinGroup(a1),
            CancelJoinGroupRequest = createCancelJoinGroupRequest(a1),
            LeaveGroup = createLeaveGroup(a1),
            MakePrimaryGroup = createMakePrimaryGroup(a1),
            RemovePrimaryGroup = createRemovePrimaryGroup(a1),
        }
    end,
    ["jest.config"] = script["jest.config"],
}