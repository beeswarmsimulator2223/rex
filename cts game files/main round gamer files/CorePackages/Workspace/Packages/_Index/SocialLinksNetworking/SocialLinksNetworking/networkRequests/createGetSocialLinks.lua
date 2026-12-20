-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialLinksNetworking.SocialLinksNetworking.networkRequests.createGetSocialLinks
-- Decompile time: 0.75 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 14; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.GET(
        "GetSocialLinks",
        function(a1, a2) -- Line: 17; upvalues: API_URL (upval); types: a2: table
            return ((((a1(API_URL):path("v1")):path("users")):id(a2.userId)):path("promotion-channels")):queryArgs({alwaysReturnUrls = a2.alwaysReturnUrls, filterLink = a2.filterLink})
        end
    )
end