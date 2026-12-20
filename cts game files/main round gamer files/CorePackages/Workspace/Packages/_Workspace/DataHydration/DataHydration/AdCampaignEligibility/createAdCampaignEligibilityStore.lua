-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AdCampaignEligibility.createAdCampaignEligibilityStore
-- Decompile time: 10.27 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Players = game:GetService("Players")
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local Signals = require(Parent.Signals)
local FFlagBuildAgentAdCampaignRefreshEligibility = require(Parent.SharedFlags).FFlagBuildAgentAdCampaignRefreshEligibility
local fetchAdCampaignEligibility = require(script.Parent.fetchAdCampaignEligibility)

require(script.Parent.AdCampaignEligibilityStoreTypes)

return function(a1)
    -- Line: 30
    -- upvalues: fetchAdCampaignEligibility (val), createDataCache (val), createDataResolver (val)
    -- upvalues: FFlagBuildAgentAdCampaignRefreshEligibility (val), Signals (val), Players (val)
    -- types: a1: table?
    local fetchEligibility = fetchAdCampaignEligibility

    if a1 and a1.fetchEligibility then
        fetchEligibility = a1.fetchEligibility
    end

    local u4 = nil
    local u19 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(),
        ignoreResponsesAfterTimeout = FFlagBuildAgentAdCampaignRefreshEligibility,
        onClear = if not FFlagBuildAgentAdCampaignRefreshEligibility then
            nil
        else
            function() -- Line: 45; upvalues: u4 (ref)
                u4()
            end,
        fetchFn = function(a1, a2) -- Line: 49; upvalues: fetchEligibility (ref); types: a1: string
            return fetchEligibility((tonumber(a1)))
        end,
    })
    local u20 = {}
    local u23 = if not FFlagBuildAgentAdCampaignRefreshEligibility then nil else {}

    function u4() -- Line: 141; upvalues: FFlagBuildAgentAdCampaignRefreshEligibility (upval), u23 (val), u20 (val)
        if not FFlagBuildAgentAdCampaignRefreshEligibility then
            for i, j in u20 do
                u20[i] = nil
                j()
            end

            return
        end

        for k, n in u23 do
            u23[k] = nil

            if n.dispose ~= nil then
                n.dispose()
            end
        end
    end

    local LocalPlayer = Players.LocalPlayer
    local u39 = (Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
        -- Line: 157
        -- upvalues: Players (upval), LocalPlayer (ref), u4 (ref)
        if Players.LocalPlayer ~= LocalPlayer then
            LocalPlayer = Players.LocalPlayer
            u4()
        end
    end)

    return {
        getEligibility = function(a1) -- Line: 165; upvalues: u19 (val)
            return u19.getCachedItem((tostring(a1)))
        end,
        fetchEligibility = function(a1, a2)
            -- Line: 59
            -- upvalues: FFlagBuildAgentAdCampaignRefreshEligibility (upval), u19 (val), u23 (val), Signals (upval)
            -- upvalues: u20 (val)
            -- types: a1: number, a2: function?
            if not FFlagBuildAgentAdCampaignRefreshEligibility then
                local u61 = tostring(a1)

                if not u19.isRequestInQueueOrInFlight(u61) then
                    return u19.fetchItem(u61)
                end

                local u73 = u19.getCachedItem(u61)

                if u20[u61] == nil then
                    local v1 = Signals.createEffect(function(a1)
                        -- Line: 122
                        -- upvalues: u73 (val), u19 (upval), u61 (val), u20 (upval)
                        u73.data(a1)
                        u73.status(a1)

                        if u19.isRequestInQueueOrInFlight(u61) then
                            return
                        end

                        local v1 = u20[u61]
                        u20[u61] = nil

                        if v1 ~= nil then
                            v1()
                        end

                        u19.fetchItem(u61)
                    end)
                    u20[u61] = v1
                end

                return u73
            end

            local u5 = tostring(a1)
            local v2 = u19.isRequestInQueueOrInFlight(u5)

            if not v2 and a2 == nil then
                return u19.fetchItem(u5)
            end

            local u18 = u19.getCachedItem(u5)
            local v3 = u23[u5]

            if v3 ~= nil then
                v3.pending = true

                if a2 ~= nil then
                    table.insert(v3.nextCallbacks, a2)
                end

                return u18
            end

            local u28 = {pending = v2}
            u28.callbacks = {}
            u28.nextCallbacks = {}

            if a2 ~= nil then
                table.insert(if not v2 then u28.callbacks else u28.nextCallbacks, a2)
            end

            u23[u5] = u28

            if not v2 then
                u19.fetchItem(u5)
            end

            u28.dispose = Signals.createEffect(function(a1)
                -- Line: 88
                -- upvalues: u18 (val), u19 (upval), u5 (val), u28 (val), u23 (upval)
                local v1 = u18.data(a1)
                local v2 = u18.status(a1)

                if v2 ~= "NotReady" and not u19.isRequestInQueueOrInFlight(u5) then
                    local v3
                    local callbacks = u28.callbacks
                    u28.callbacks = u28.nextCallbacks
                    u28.nextCallbacks = {}

                    if not u28.pending then
                        u23[u5] = nil

                        if u28.dispose ~= nil then
                            u28.dispose()
                        end
                    else
                        u28.pending = false
                        u19.fetchItem(u5)
                    end

                    local v4 = nil
                    local v5 = nil

                    for i, j in callbacks, v4, v5 do
                        v3 = if v2 ~= "Ready" then nil else v1
                        j(v3)
                    end
                end
            end)

            return u18
        end,
        getAndFetchEligibility = function(a1) -- Line: 169; upvalues: u19 (val)
            return u19.getAndFetchItem((tostring(a1)))
        end,
        clear = function() -- Line: 172; upvalues: u4 (ref), u19 (val)
            u4()
            u19.clear()
        end,
        dispose = function() -- Line: 176; upvalues: u4 (ref), u39 (ref), u19 (val)
            u4()

            if u39 ~= nil then
                u39:Disconnect()

                u39 = nil
            end

            u19.dispose()
        end,
    }
end