-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingContacts.NetworkingContacts.networkRequests.createFindContactFriends
-- Decompile time: 0.63 ms

local Parent = script.Parent.Parent
local API_URL = require(Parent.API_URL)

require(Parent.Types.networkRequestsTypes)
game:DefineFastString("ContactImporterFindFriendsUrl", "contacts")

local FastString = game:GetFastString("ContactImporterFindFriendsUrl")

return function(a1) -- Line: 8; upvalues: API_URL (val), FastString (val)
    return a1.roduxNetworking.GET(
        {Name = "FindContactFriends"},
        function(a1) -- Line: 11; upvalues: API_URL (upval), FastString (upval)
            return ((a1(API_URL):path("contacts-api")):path("v1")):path(FastString)
        end
    )
end