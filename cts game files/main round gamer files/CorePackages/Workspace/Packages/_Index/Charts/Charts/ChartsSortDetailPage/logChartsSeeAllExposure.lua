-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsSortDetailPage.logChartsSeeAllExposure
-- Decompile time: 0.28 ms

local IXPService = game:GetService("IXPService")
local u10 = game:DefineFastString("SduiChartsSeeAllIxpLayer", "PlayerApp.Discovery.Charts.SeeAll.Exposure")

return function() -- Line: 6; upvalues: IXPService (val), u10 (val)
    IXPService:LogFlagLinkedUserLayerExposure(u10)
end