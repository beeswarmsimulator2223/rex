-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ShareLinksNetworking.ShareLinksNetworking.networkRequests.createResolveLinkFromLinkIdV2
-- Decompile time: 0.48 ms

local Parent = script.Parent.Parent
local API_URL = require(Parent.API_URL)

require(Parent.networkingShareLinkTypes)

return function(a1) -- Line: 6; upvalues: API_URL (val)
    return (a1.roduxNetworking.POST(
        "resolve",
        function(a1, a2) -- Line: 11; upvalues: API_URL (upval)
            return (((a1(API_URL):path("deeplinks")):path("v2")):path("resolve")):body({linkId = a2.linkId, skipFilterCheck = a2.skipFilterCheck})
        end
    ))
end