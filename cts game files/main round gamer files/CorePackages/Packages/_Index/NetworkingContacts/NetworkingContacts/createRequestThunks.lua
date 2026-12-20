-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingContacts.NetworkingContacts.createRequestThunks
-- Decompile time: 0.68 ms

local Parent = script.Parent
local networkRequests = Parent.networkRequests
local createUploadContactsByUser = require(networkRequests.createUploadContactsByUser)
local createFindContactFriends = require(networkRequests.createFindContactFriends)
local createGetContactEntitiesByContactId = require(networkRequests.createGetContactEntitiesByContactId)

require(Parent.Types.networkRequestsTypes)

return function(a1)
    -- Line: 8
    -- upvalues: createUploadContactsByUser (val), createFindContactFriends (val)
    -- upvalues: createGetContactEntitiesByContactId (val)
    return {
        UploadContactsByUser = createUploadContactsByUser(a1),
        FindContactFriends = createFindContactFriends(a1),
        GetContactEntitiesByContactId = createGetContactEntitiesByContactId(a1),
    }
end