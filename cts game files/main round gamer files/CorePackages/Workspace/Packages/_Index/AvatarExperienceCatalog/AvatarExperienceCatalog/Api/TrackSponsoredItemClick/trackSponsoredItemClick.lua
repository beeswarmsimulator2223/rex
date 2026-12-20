-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.TrackSponsoredItemClick.trackSponsoredItemClick
-- Decompile time: 0.70 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local HttpService = game:GetService("HttpService")
local Parent = AvatarExperienceCatalog.Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 10; upvalues: Url (val), HttpService (val); types: a2: string
    return a1(
        string.format("%sv2/tracking/click", Url.AD_CONFIGURATION_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                campaignTargetType = "Asset",
                placementLocation = "AvatarShop",
                encryptedAdTrackingData = a2,
            }),
        }
    )
end