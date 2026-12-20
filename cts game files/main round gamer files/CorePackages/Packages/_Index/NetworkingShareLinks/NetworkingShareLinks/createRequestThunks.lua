-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingShareLinks.NetworkingShareLinks.createRequestThunks
-- Decompile time: 1.08 ms

require(script.Parent.networkingShareLinkTypes)

local networkRequests = script.Parent.networkRequests
local createGenerateLink = require(networkRequests.createGenerateLink)
local createGetOrGenerateLink = require(networkRequests.createGetOrGenerateLink)
local createResolveLinkFromLinkId = require(networkRequests.createResolveLinkFromLinkId)

return function(a1)
    -- Line: 9
    -- upvalues: createResolveLinkFromLinkId (val), createGenerateLink (val), createGetOrGenerateLink (val)
    return {
        ResolveLinkFromLinkId = createResolveLinkFromLinkId(a1),
        GenerateLink = createGenerateLink(a1),
        GetOrGenerateLink = createGetOrGenerateLink(a1),
    }
end