-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.observeAdUpsellEligibility
-- Decompile time: 0.81 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Signals = require(Parent.Signals)
local AdCampaignEligibility = require(Parent.DataHydration.AdCampaignEligibility)

return function(a1, a2, a3)
    -- Line: 23
    -- upvalues: AdCampaignEligibility (val), Signals (val)
    -- types: a1: number, a2: function
    local u12 = (a3 or AdCampaignEligibility.getAdCampaignEligibilityStore(false)).getAndFetchEligibility(a1)
    return Signals.createEffect(function(a1) -- Line: 33; upvalues: u12 (val), a2 (val)
        u12.data(a1)
        u12.status(a1)
        a2()
    end)
end