-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.useGetAdCampaigns
-- Decompile time: 0.78 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsReact = require(Parent.SignalsReact)
local AdCampaigns = require(Parent.DataHydration.AdCampaigns)
local useSignalState = SignalsReact.useSignalState

return function(a1) -- Line: 18; upvalues: AdCampaigns (val), useSignalState (val)
    local v1 = (a1 or AdCampaigns.getAdCampaignsStore(false)).getAndFetchAdCampaigns()
    return (useSignalState(v1.data)), (useSignalState(v1.status))
end