-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialLinksNetworking.SocialLinksNetworking.networkRequests.createGetSelfSocialLinks
-- Decompile time: 0.70 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 13; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.GET(
        "GetSelfSocialLinks",
        function(a1, a2) -- Line: 16; upvalues: API_URL (upval); types: a2: table
            return ((a1(API_URL):path("v1")):path("promotion-channels")):queryArgs({alwaysReturnUrls = a2.alwaysReturnUrls, filterLink = a2.filterLink})
        end
    )
end