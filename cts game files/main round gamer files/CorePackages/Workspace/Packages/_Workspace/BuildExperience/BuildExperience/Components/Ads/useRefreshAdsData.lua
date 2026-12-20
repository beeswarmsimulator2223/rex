-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.useRefreshAdsData
-- Decompile time: 5.94 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local AdCampaigns = require(Parent.DataHydration.AdCampaigns)
local CampaignStats = require(Parent.DataHydration.CampaignStats)
local AdCampaignEligibility = require(Parent.DataHydration.AdCampaignEligibility)
local useSignalState = SignalsReact.useSignalState
local u30 = Signals.createComputed(function() -- Line: 23
    return "NotReady"
end)
local u33 = Signals.createComputed(function() -- Line: 26
    return nil
end)

return function(a1, a2)
    -- Line: 38
    -- upvalues: AdCampaigns (val), CampaignStats (val), React (val), AdCampaignEligibility (val), useSignalState (val)
    -- upvalues: u30 (val), u33 (val)
    -- types: a1: number?, a2: table?
    local adCampaignEligibilityStore
    local v1 = a2 or {}
    local v2 = v1.includeEligibility == true
    local u12 = false

    if a1 ~= nil then
        u12 = a1 ~= 0
    end

    local adCampaignsStore = v1.adCampaignsStore

    if not adCampaignsStore then
        adCampaignsStore = AdCampaigns.getAdCampaignsStore(false)
    end

    local campaignStatsStore = v1.campaignStatsStore

    if not campaignStatsStore then
        campaignStatsStore = CampaignStats.getCampaignStatsStore(false)
    end

    local u29 = React.useRef(false)
    local u33_2 = React.useRef(nil)

    if not v2 then
        adCampaignEligibilityStore = nil
    else
        adCampaignEligibilityStore = v1.adCampaignEligibilityStore

        if not adCampaignEligibilityStore then
            adCampaignEligibilityStore = AdCampaignEligibility.getAdCampaignEligibilityStore(false)
        end
    end

    local v3 = adCampaignsStore.getAdCampaigns()
    local u63 = if not u12 then nil else campaignStatsStore.getCampaignStats(a1)
    local v4 = useSignalState(v3.status)
    local v5 = useSignalState(v3.data)
    local v6 = useSignalState(if u63 == nil then u30 else u63.status)
    local v7 = useSignalState(if u63 == nil then u33 else u63.data)
    local v8 = {a1, u12, adCampaignsStore, campaignStatsStore, adCampaignEligibilityStore, v3, u63}
    local v9 = React.useCallback(
        function()
            -- Line: 69
            -- upvalues: u29 (val), adCampaignsStore (val), u12 (val), u63 (val), u33_2 (val), campaignStatsStore (val)
            -- upvalues: a1 (val), adCampaignEligibilityStore (val)
            u29.current = adCampaignsStore.isAdCampaignsRequestInQueueOrInFlight()
            adCampaignsStore.fetchAdCampaigns()

            if not u12 or u63 == nil then
                u33_2.current = nil
            else
                u33_2.current = if not campaignStatsStore.isCampaignStatsRequestInQueueOrInFlight(a1) then
                    nil
                else
                    a1
                campaignStatsStore.fetchCampaignStats(a1)
            end

            if adCampaignEligibilityStore ~= nil and u12 then
                adCampaignEligibilityStore.fetchEligibility(a1)
            end
        end,
        v8
    )
    local v10 = {v5, v4, adCampaignsStore}

    React.useEffect(
        function() -- Line: 99; upvalues: u29 (val), adCampaignsStore (val)
            if u29.current and not adCampaignsStore.isAdCampaignsRequestInQueueOrInFlight() then
                u29.current = false
                adCampaignsStore.fetchAdCampaigns()
            end
        end,
        v10
    )

    v10 = {a1, v7, v6, campaignStatsStore}
    React.useEffect(
        function() -- Line: 109; upvalues: a1 (val), u33_2 (val), campaignStatsStore (val)
            if a1 ~= nil
                and u33_2.current == a1
                and not campaignStatsStore.isCampaignStatsRequestInQueueOrInFlight(a1) then
                u33_2.current = nil
                campaignStatsStore.fetchCampaignStats(a1)
            end
        end,
        v10
    )

    return v9
end