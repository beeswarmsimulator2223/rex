-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AdCampaignToolCallStatus.getAdCampaignToolCallStatusStore
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createAdCampaignToolCallStatusStore = require(script.Parent.createAdCampaignToolCallStatusStore)

return Signals.createComputed(function() -- Line: 7; upvalues: createAdCampaignToolCallStatusStore (val)
    return createAdCampaignToolCallStatusStore()
end)