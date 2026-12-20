-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ShareLinksNetworking.ShareLinksNetworking.networkRequests.createResolveLinkFromLinkId
-- Decompile time: 1.12 ms

local Parent = script.Parent.Parent
local API_URL = require(Parent.API_URL)

require(Parent.networkingShareLinkTypes)

return function(a1) -- Line: 6; upvalues: API_URL (val)
    local v1 = a1.roduxNetworking.POST(
        "resolve-link",
        function(a1, a2) -- Line: 11; upvalues: API_URL (upval)
            return (((a1(API_URL):path("sharelinks")):path("v1")):path("resolve-link")):body({linkType = a2.linkType, linkId = a2.linkId})
        end
    )

    if a1.useMockedResponse then
        v1.Mock.clear()

        v1.Mock.reply(function() -- Line: 21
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