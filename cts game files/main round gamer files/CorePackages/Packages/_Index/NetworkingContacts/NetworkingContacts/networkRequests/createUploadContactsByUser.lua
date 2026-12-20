-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingContacts.NetworkingContacts.networkRequests.createUploadContactsByUser
-- Decompile time: 0.69 ms

local Parent = script.Parent.Parent
local API_URL = require(Parent.API_URL)

require(Parent.Types.networkRequestsTypes)
game:DefineFastString("ContactImporterUploadUrl", "contacts")

local FastString = game:GetFastString("ContactImporterUploadUrl")

return function(a1) -- Line: 8; upvalues: API_URL (val), FastString (val)
    return a1.roduxNetworking.POST(
        {Name = "UploadContactsByUser"},
        function(a1, a2) -- Line: 13; upvalues: API_URL (upval), FastString (upval)
            return (((a1(API_URL):path("contacts-api")):path("v1")):path(FastString)):body({countryCode = a2.countryCode, contacts = a2.contacts})
        end
    )
end