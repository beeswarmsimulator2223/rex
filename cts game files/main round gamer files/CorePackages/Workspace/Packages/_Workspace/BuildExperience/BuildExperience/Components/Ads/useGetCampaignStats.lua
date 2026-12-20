-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.useGetCampaignStats
-- Decompile time: 2.37 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local CampaignStats = require(Parent.DataHydration.CampaignStats)
local useSignalState = SignalsReact.useSignalState
local createComputed = Signals.createComputed
local u21 = {plays = false, adClicks = false, adViews = false, playtimeSeconds = false}
local u24 = createComputed(function() -- Line: 29
    return nil
end)
local u27 = createComputed(function() -- Line: 32
    return "NotReady"
end)

local function hasFailedMetric(a1) -- Line: 36
    if a1 == nil then
        return false
    end

    local failedMetrics = a1.failedMetrics

    return failedMetrics.plays
        or failedMetrics.adClicks or failedMetrics.adViews or failedMetrics.playtimeSeconds
end

return function(a1, a2)
    -- Line: 44
    -- upvalues: CampaignStats (val), React (val), hasFailedMetric (val), useSignalState (val), u24 (val), u27 (val)
    -- upvalues: u21 (val)
    -- types: a1: number?
    local v1 = a2 or CampaignStats.getCampaignStatsStore(false)
    local v2 = false

    if a1 ~= nil then
        v2 = a1 ~= 0
    end

    local v3 = React.useRef(nil)
    local v4 = nil

    if not v2 then
        v3.current = nil
    else
        local current = v3.current

        if current == nil or current.store ~= v1 or current.universeId ~= a1 then
            v4 = hasFailedMetric
            v3.current = {store = v1, universeId = a1}
        end
    end

    local v5 = if not v2 then nil else v1.getAndFetchCampaignStats(a1, v4)
    local v6 = useSignalState(if v5 == nil then u24 else v5.data)
    local v7 = useSignalState(if v5 == nil then u27 else v5.status)
    local byCampaign = if v6 == nil then nil else v6.byCampaign
    local v8 = v7

    if v6 ~= nil then
        return byCampaign, v8, v6.failedMetrics
    end

    return byCampaign, v8, u21
end