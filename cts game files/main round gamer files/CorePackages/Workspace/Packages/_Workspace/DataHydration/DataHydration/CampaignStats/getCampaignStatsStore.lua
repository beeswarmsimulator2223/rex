-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CampaignStats.getCampaignStatsStore
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createCampaignStatsStore = require(script.Parent.createCampaignStatsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createCampaignStatsStore (val)
    return createCampaignStatsStore()
end)