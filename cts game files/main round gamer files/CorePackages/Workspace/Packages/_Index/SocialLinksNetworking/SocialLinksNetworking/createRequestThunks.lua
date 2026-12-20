-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialLinksNetworking.SocialLinksNetworking.createRequestThunks
-- Decompile time: 0.80 ms

local networkRequests = script.Parent.networkRequests
local createGetSocialLinks = require(networkRequests.createGetSocialLinks)
local createGetSelfSocialLinks = require(networkRequests.createGetSelfSocialLinks)
local createSetSocialLinks = require(networkRequests.createSetSocialLinks)

return function(a1)
    -- Line: 7
    -- upvalues: createGetSocialLinks (val), createGetSelfSocialLinks (val), createSetSocialLinks (val)
    -- types: a1: table
    return {
        GetSocialLinks = createGetSocialLinks(a1),
        GetSelfSocialLinks = createGetSelfSocialLinks(a1),
        SetSocialLinks = createSetSocialLinks(a1),
    }
end