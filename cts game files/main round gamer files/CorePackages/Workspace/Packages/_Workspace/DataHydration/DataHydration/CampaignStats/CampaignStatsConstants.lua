-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CampaignStats.CampaignStatsConstants
-- Decompile time: 0.91 ms

return {
    WINDOW_DAYS = math.clamp(game:DefineFastInt("BuildAdsCampaignStatsWindowDays", 60), 1, 365),
}