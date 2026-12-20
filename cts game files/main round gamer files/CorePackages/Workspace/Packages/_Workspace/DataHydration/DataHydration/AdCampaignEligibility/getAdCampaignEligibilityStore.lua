-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AdCampaignEligibility.getAdCampaignEligibilityStore
-- Decompile time: 0.90 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createAdCampaignEligibilityStore = require(script.Parent.createAdCampaignEligibilityStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createAdCampaignEligibilityStore (val)
    return createAdCampaignEligibilityStore()
end)