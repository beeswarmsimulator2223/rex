-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ShareLinksNetworking.ShareLinksNetworking.createRequestThunks
-- Decompile time: 0.63 ms

require(script.Parent.networkingShareLinkTypes)

local networkRequests = script.Parent.networkRequests
local createGenerateLink = require(networkRequests.createGenerateLink)
local createGetOrGenerateLink = require(networkRequests.createGetOrGenerateLink)
local createResolveLinkFromLinkId = require(networkRequests.createResolveLinkFromLinkId)
local createResolveLinkFromLinkIdV2 = require(networkRequests.createResolveLinkFromLinkIdV2)
local createGetMetadata = require(networkRequests.createGetMetadata)

return function(a1)
    -- Line: 10
    -- upvalues: createGenerateLink (val), createGetOrGenerateLink (val), createResolveLinkFromLinkId (val)
    -- upvalues: createResolveLinkFromLinkIdV2 (val), createGetMetadata (val)
    return {
        GenerateLink = createGenerateLink(a1),
        GetOrGenerateLink = createGetOrGenerateLink(a1),
        ResolveLinkFromLinkId = createResolveLinkFromLinkId(a1),
        ResolveLinkFromLinkIdV2 = createResolveLinkFromLinkIdV2(a1),
        GetMetadata = createGetMetadata(a1),
    }
end