-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContentSharingNetworking.ContentSharingNetworking.networkRequests.createGetThumbnailByAssetId
-- Decompile time: 0.89 ms

local Parent = script.Parent.Parent.Parent
local THUMBNAILS_URL = require(Parent.Http).Url.THUMBNAILS_URL

return function(a1) -- Line: 15; upvalues: THUMBNAILS_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "GetThumbnailByAssetId",
        function(a1, a2) -- Line: 18; upvalues: THUMBNAILS_URL (upval); types: a2: table
            return ((a1(THUMBNAILS_URL):path("v1")):path("batch")):body({{targetId = a2.assetId, type = a2.assetType, size = a2.size}})
        end
    )
end