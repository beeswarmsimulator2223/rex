-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GraphQlShared.GraphQlShared.OmniRecommendations.MakeOmniRecommendationsRequest
-- Decompile time: 1.40 ms

local Parent = script:FindFirstAncestor("GraphQlShared").Parent
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local Url = (require(Parent.Http)).Url
local HttpService = game:GetService("HttpService")
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local FFlagEnableContextFeaturesForOmniRecommendations = require(Parent.SharedFlags).FFlagEnableContextFeaturesForOmniRecommendations
local GetFFlagHomePYMKUseProfileFrameThumbnail = require(Parent.SharedFlags).GetFFlagHomePYMKUseProfileFrameThumbnail
local AddSystemInfoToArgs = DiscoveryUtils.AddSystemInfoToArgs
local OmniRecommendationsPageType = DiscoveryUtils.OmniRecommendationsPageType
local u35 = UrlBuilder_3.new({path = "/discovery-api/omni-recommendation", base = Url.APIS_URL})

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 55
    -- upvalues: OmniRecommendationsPageType (val), FFlagEnableContextFeaturesForOmniRecommendations (val)
    -- upvalues: GetFFlagHomePYMKUseProfileFrameThumbnail (val), AddSystemInfoToArgs (val), u35 (val), HttpService (val)
    local v1 = {
        pageType = OmniRecommendationsPageType.fromAppPage(a2),
        sessionId = a3,
        pageToken = a4,
        supportedTreatmentTypes = a5,
        requestIntent = a6,
        topicIds = a7,
        sduiTreatmentTypes = a8,
    }

    if FFlagEnableContextFeaturesForOmniRecommendations and a9 then
        v1.contextFeatures = a9
    end

    if GetFFlagHomePYMKUseProfileFrameThumbnail() and a10 then
        v1.includePymkSortProfileFrame = a10
    end

    AddSystemInfoToArgs(v1)

    return a1(
        u35(),
        "POST",
        {postBody = HttpService:JSONEncode(v1)}
    )
end