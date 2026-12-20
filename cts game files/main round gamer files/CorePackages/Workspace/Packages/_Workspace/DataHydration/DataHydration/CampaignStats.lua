-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CampaignStats
-- Decompile time: 0.67 ms

local CampaignStatsTypes = require(script.CampaignStatsTypes)
return {
    createCampaignStatsStore = require(script.createCampaignStatsStore),
    getCampaignStatsStore = require(script.getCampaignStatsStore),
    CampaignStatsTypes = CampaignStatsTypes,
    WINDOW_DAYS = require(script.CampaignStatsConstants).WINDOW_DAYS,
}