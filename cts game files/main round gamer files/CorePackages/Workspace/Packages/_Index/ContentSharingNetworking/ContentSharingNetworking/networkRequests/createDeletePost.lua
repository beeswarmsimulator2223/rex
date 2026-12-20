-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContentSharingNetworking.ContentSharingNetworking.networkRequests.createDeletePost
-- Decompile time: 0.55 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 12; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "DeletePost",
        function(a1, a2) -- Line: 15; upvalues: API_URL (upval); types: a2: table
            return (((((a1(API_URL):path("posts-api")):path("v1")):path("content-posts")):path("delete")):id(a2.postId)):body({})
        end
    )
end