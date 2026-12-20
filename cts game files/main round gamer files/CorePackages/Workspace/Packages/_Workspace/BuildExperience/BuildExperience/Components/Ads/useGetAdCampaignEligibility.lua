-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.useGetAdCampaignEligibility
-- Decompile time: 2.00 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local AdCampaignEligibility = require(Parent.DataHydration.AdCampaignEligibility)
local useSignalState = SignalsReact.useSignalState
local createComputed = Signals.createComputed
local u20 = createComputed(function() -- Line: 24
    return nil
end)
local u23 = createComputed(function() -- Line: 27
    return "NotReady"
end)

return function(a1, a2)
    -- Line: 31
    -- upvalues: AdCampaignEligibility (val), useSignalState (val), u20 (val), u23 (val)
    -- types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = a1 ~= 0
    end

    local v2 = if not v1 then
        nil
    else
        a2 or AdCampaignEligibility.getAdCampaignEligibilityStore(false)
    local v3 = if v2 == nil then nil else v2.getAndFetchEligibility(a1)
    local v4 = useSignalState(if v3 == nil then u20 else v3.data)
    local v5 = useSignalState(if v3 == nil then u23 else v3.status)

    return if v5 ~= "Ready" then nil else v4, v5
end