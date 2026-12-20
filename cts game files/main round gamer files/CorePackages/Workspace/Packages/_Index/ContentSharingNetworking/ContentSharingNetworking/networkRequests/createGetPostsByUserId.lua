-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContentSharingNetworking.ContentSharingNetworking.networkRequests.createGetPostsByUserId
-- Decompile time: 0.94 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 13; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.GET(
        "GetPostsByUserId",
        function(a1, a2) -- Line: 16; upvalues: API_URL (upval); types: a2: table
            return ((((a1(API_URL):path("posts-api")):path("v1")):path("content-posts")):path("findByUser")):queryArgs({limit = a2.limit, userId = a2.userId})
        end
    )
end