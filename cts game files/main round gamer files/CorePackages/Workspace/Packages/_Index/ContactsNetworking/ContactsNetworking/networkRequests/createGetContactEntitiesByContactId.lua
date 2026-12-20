-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsNetworking.ContactsNetworking.networkRequests.createGetContactEntitiesByContactId
-- Decompile time: 0.55 ms

local Parent = script.Parent.Parent
local API_URL = require(Parent.API_URL)

require(Parent.Types.networkRequestsTypes)

return function(a1) -- Line: 5; upvalues: API_URL (val)
    return a1.roduxNetworking.POST(
        "GetContactEntitiesByContactId",
        function(a1, a2) -- Line: 10; upvalues: API_URL (upval)
            return ((((a1(API_URL):path("contacts-api")):path("v1")):path("contacts")):path("entities")):body({userContactIds = a2})
        end
    )
end