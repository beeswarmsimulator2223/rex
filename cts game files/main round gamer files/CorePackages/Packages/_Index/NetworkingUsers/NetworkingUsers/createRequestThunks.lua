-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingUsers.NetworkingUsers.createRequestThunks
-- Decompile time: 0.75 ms

local networkRequests = script.Parent.networkRequests
local createGetSkinnyUsersFromUserIds = require(networkRequests.createGetSkinnyUsersFromUserIds)
local createGetUsernameHistoryFromUserId = require(networkRequests.createGetUsernameHistoryFromUserId)
local createGetUserV2FromUserId = require(networkRequests.createGetUserV2FromUserId)
local createGetDisplayNameValidation = require(networkRequests.createGetDisplayNameValidation)
local createSetDisplayName = require(networkRequests.createSetDisplayName)
local createSetDescription = require(networkRequests.createSetDescription)

return function(a1)
    -- Line: 9
    -- upvalues: createGetSkinnyUsersFromUserIds (val), createGetUsernameHistoryFromUserId (val)
    -- upvalues: createGetUserV2FromUserId (val), createGetDisplayNameValidation (val), createSetDisplayName (val)
    -- upvalues: createSetDescription (val)
    return {
        GetSkinnyUsersFromUserIds = createGetSkinnyUsersFromUserIds(a1),
        GetUsernameHistoryFromUserId = createGetUsernameHistoryFromUserId(a1),
        GetUserV2FromUserId = createGetUserV2FromUserId(a1),
        GetDisplayNameValidation = createGetDisplayNameValidation(a1),
        SetDisplayName = createSetDisplayName(a1),
        SetDescription = createSetDescription(a1),
    }
end