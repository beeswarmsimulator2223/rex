-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AdCampaigns.getAdCampaignsStore
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createAdCampaignsStore = require(script.Parent.createAdCampaignsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createAdCampaignsStore (val)
    return createAdCampaignsStore()
end)