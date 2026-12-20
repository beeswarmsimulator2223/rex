-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingShareLinks.NetworkingShareLinks.networkRequests.createResolveLinkFromLinkId
-- Decompile time: 1.07 ms

local SHARELINKS_URL = require(script.Parent.Parent.SHARELINKS_URL)
require(script.Parent.Parent.networkingShareLinkTypes)

return function(a1) -- Line: 5; upvalues: SHARELINKS_URL (val)
    local v1 = a1.roduxNetworking.POST(
        {Name = "resolve-link"},
        function(a1, a2) -- Line: 10; upvalues: SHARELINKS_URL (upval)
            return ((a1(SHARELINKS_URL):path("v1")):path("resolve-link")):body({linkType = a2.linkType, linkId = a2.linkId})
        end
    )

    if a1.useMockedResponse then
        v1.Mock.clear()

        v1.Mock.reply(function() -- Line: 20
            return {
                responseBody = {
                    experienceInviteData = {
                        instanceId = "ABCDEF",
                        inviterId = 46430379,
                        placeId = 1818,
                        status = "Valid",
                        universeId = 13058,
                    },
                },
            }
        end)
    end

    return v1
end