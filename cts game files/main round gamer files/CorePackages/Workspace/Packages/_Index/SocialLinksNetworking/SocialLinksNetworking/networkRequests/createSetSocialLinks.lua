-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialLinksNetworking.SocialLinksNetworking.networkRequests.createSetSocialLinks
-- Decompile time: 1.07 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 17; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "SetSocialLinks",
        function(a1, a2) -- Line: 20; upvalues: API_URL (upval); types: a2: table
            return ((a1(API_URL):path("v1")):path("promotion-channels")):body({
                promotionChannelsVisibilityPrivacy = a2.promotionChannelsVisibilityPrivacy,
                facebook = a2.facebook,
                twitter = a2.twitter,
                youtube = a2.youtube,
                twitch = a2.twitch,
                guilded = a2.guilded,
            })
        end
    )
end