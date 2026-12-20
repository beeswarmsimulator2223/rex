-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.refreshAdCampaignEligibility
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local AdCampaignEligibility = require(Parent.DataHydration.AdCampaignEligibility)

return function(a1) -- Line: 9; upvalues: AdCampaignEligibility (val); types: a1: number
    AdCampaignEligibility.getAdCampaignEligibilityStore(false).fetchEligibility(a1)
end