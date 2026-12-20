-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsNetworking.ContactsNetworking.networkRequests.createUploadContactsByUser
-- Decompile time: 1.23 ms

local Parent = script.Parent.Parent
local API_URL = require(Parent.API_URL)

require(Parent.Types.networkRequestsTypes)

return function(a1) -- Line: 7; upvalues: API_URL (val)
    return a1.roduxNetworking.POST(
        "UploadContactsByUser",
        function(a1, a2) -- Line: 12; upvalues: API_URL (upval)
            return (((a1(API_URL):path("contacts-api")):path("v1")):path("contacts")):body({
                countryCode = a2.countryCode,
                contacts = a2.contacts,
                source = a2.source,
            })
        end
    )
end