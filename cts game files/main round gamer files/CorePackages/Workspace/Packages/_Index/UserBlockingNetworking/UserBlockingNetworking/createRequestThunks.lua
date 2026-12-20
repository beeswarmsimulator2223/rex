-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserBlockingNetworking.UserBlockingNetworking.createRequestThunks
-- Decompile time: 0.55 ms

local networkRequests = script.Parent.networkRequests
local createGetBlockedUsers = require(networkRequests.createGetBlockedUsers)
local createBlockUserById = require(networkRequests.createBlockUserById)
local createUnblockUserById = require(networkRequests.createUnblockUserById)
local createIsBlockedById = require(networkRequests.createIsBlockedById)

return function(a1)
    -- Line: 8
    -- upvalues: createGetBlockedUsers (val), createBlockUserById (val), createUnblockUserById (val)
    -- upvalues: createIsBlockedById (val)
    -- types: a1: table
    return {
        GetBlockedUsers = createGetBlockedUsers(a1),
        BlockUserById = createBlockUserById(a1),
        UnblockUserById = createUnblockUserById(a1),
        IsBlockedById = createIsBlockedById(a1),
    }
end