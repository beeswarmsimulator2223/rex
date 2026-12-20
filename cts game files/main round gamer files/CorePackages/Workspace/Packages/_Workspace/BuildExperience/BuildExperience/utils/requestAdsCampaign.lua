-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.requestAdsCampaign
-- Decompile time: 0.56 ms

local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local GetAdsCampaignDeepLinkStore = require(BuildExperience.Stores.GetAdsCampaignDeepLinkStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(a1)
    -- Line: 6
    -- upvalues: HttpService (val), GetAdsCampaignDeepLinkStore (val), sendBuildExperienceEvent (val)
    -- types: a1: number
    local v1 = HttpService:GenerateGUID(false)
    GetAdsCampaignDeepLinkStore(false).begin(v1, a1)

    sendBuildExperienceEvent(
        "AD_CAMPAIGN_DEEP_LINK_RECEIVED",
        {universeId = a1},
        {requestId = v1}
    )
end