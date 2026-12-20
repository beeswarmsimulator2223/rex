-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContentSharingNetworking.ContentSharingNetworking.networkRequests.createGetActiveCategories
-- Decompile time: 0.44 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 4; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.GET(
        "GetPostsByUserId",
        function(a1) -- Line: 7; upvalues: API_URL (upval)
            return (((a1(API_URL):path("posts-api")):path("v1")):path("content-posts")):path("getActiveCategories")
        end
    )
end