-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingBlocking.NetworkingBlocking.createRequestThunks
-- Decompile time: 0.47 ms

local networkRequests = script.Parent.networkRequests
local createGetBlockedUsers = require(networkRequests.createGetBlockedUsers)
local createBlockUserById = require(networkRequests.createBlockUserById)
local createUnblockUserById = require(networkRequests.createUnblockUserById)

return function(a1)
    -- Line: 7
    -- upvalues: createGetBlockedUsers (val), createBlockUserById (val), createUnblockUserById (val)
    -- types: a1: table
    return {
        GetBlockedUsers = createGetBlockedUsers(a1),
        BlockUserById = createBlockUserById(a1),
        UnblockUserById = createUnblockUserById(a1),
    }
end