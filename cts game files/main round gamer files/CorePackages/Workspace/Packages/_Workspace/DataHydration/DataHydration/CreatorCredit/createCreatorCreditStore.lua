-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorCredit.createCreatorCreditStore
-- Decompile time: 14.83 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local createDataCache = require(script.Parent.Parent.createDataCache)
local createDataResolver = require(script.Parent.Parent.createDataResolver)
local config = require(script.Parent.config)
local responseDecoders = require(script.Parent.responseDecoders)

require(script.Parent.types)

local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local createTierQuotaStore = require(script.Parent.createTierQuotaStore)
local FFlagDataHydrationAccountReset = (require(Parent.SharedFlags)).FFlagDataHydrationAccountReset
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1)
    -- Line: 35
    -- upvalues: config (val), createDataCache (val), Promise (val), DataHydrationUtils (val)
    -- upvalues: FFlagDataHydrationAccountReset (val), createTierQuotaStore (val), asPromise (val), fetch (val)
    -- upvalues: responseDecoders (val), createDataResolver (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local quotaSummaryUrl = v1.quotaSummaryUrl

    if not quotaSummaryUrl then
        quotaSummaryUrl = config.quotaSummaryUrl
    end

    local dailyLimitUrl = v1.dailyLimitUrl

    if not dailyLimitUrl then
        dailyLimitUrl = config.dailyLimitUrl
    end

    local network = v1.network
    local ttlSeconds = v1.ttlSeconds or config.pollIntervalSeconds
    local u20 = createDataCache(ttlSeconds, ttlSeconds)
    local u24 = createDataCache(ttlSeconds, ttlSeconds)
    local u25 = 0
    local u26 = 0
    local u29 = Promise.resolve()
    local u32 = Promise.resolve()
    local u35 = Promise.resolve()
    local u36 = false
    local getLocalPlayerUserId = v1.getLocalPlayerUserId

    if not getLocalPlayerUserId then
        getLocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId
    end

    local u54 = nil

    if FFlagDataHydrationAccountReset then
        u54 = createTierQuotaStore({
            quotaSummaryUrl = quotaSummaryUrl,
            network = network,
            ttlSeconds = ttlSeconds,
            getLocalPlayerUserId = getLocalPlayerUserId,
        })
    end

    local function getTierStore() -- Line: 61; upvalues: u54 (ref)
        assert(u54, "Tier quota requires FFlagDataHydrationAccountReset")
        return u54
    end

    local function fetchQuotaSummary(a1)
        -- Line: 66
        -- upvalues: u25 (ref), FFlagDataHydrationAccountReset (upval), getLocalPlayerUserId (val), u26 (ref), u29 (ref)
        -- upvalues: u36 (ref), Promise (upval), asPromise (upval), fetch (upval), quotaSummaryUrl (val), network (val)
        -- upvalues: responseDecoders (upval), u24 (val)
        -- types: a1: string
        local u1 = u25
        local u5 = if not FFlagDataHydrationAccountReset then nil else getLocalPlayerUserId()
        local u6 = u26
        local v1 = (u29:catch(function() -- Line: 70
            return nil
        end)):andThen(function()
            -- Line: 73
            -- upvalues: u36 (upval), u1 (val), u25 (upval), Promise (upval), FFlagDataHydrationAccountReset (upval)
            -- upvalues: u5 (val), getLocalPlayerUserId (upval), asPromise (upval), fetch (upval)
            -- upvalues: quotaSummaryUrl (upval), network (upval), responseDecoders (upval), u6 (val), u26 (upval)
            -- upvalues: u24 (upval)
            if not u36 and u1 == u25 then
                if FFlagDataHydrationAccountReset and u5 ~= getLocalPlayerUserId() then
                    return Promise.reject("Creator Credit store changed before queued quota read")
                end

                return (asPromise(
                    (fetch({
                        method = "GET",
                        analyticsKey = "creator-credit.get-quota-summary",
                        url = quotaSummaryUrl,
                        network = network,
                        decode = responseDecoders.decodeQuotaSummary,
                    }))
                )):andThen(function(a1)
                    -- Line: 86
                    -- upvalues: u36 (upval), u1 (upval), u25 (upval), Promise (upval)
                    -- upvalues: FFlagDataHydrationAccountReset (upval), u5 (upval), getLocalPlayerUserId (upval)
                    -- upvalues: u6 (upval), u26 (upval), u24 (upval)
                    if not u36 and u1 == u25 then
                        if FFlagDataHydrationAccountReset and u5 ~= getLocalPlayerUserId() then
                            return Promise.reject("Creator Credit store changed during quota read")
                        end

                        if u6 ~= u26 then
                            local v1 = u24.getItem("current-user").data(false)

                            if v1 then
                                a1.limitSettings = v1
                            end
                        end

                        return a1
                    end

                    return Promise.reject("Creator Credit store changed during quota read")
                end)
            end

            return Promise.reject("Creator Credit store changed before queued quota read")
        end)
        u29 = v1

        return v1
    end

    local u75 = createDataResolver({supportsMultiGet = false, cache = u20, fetchFn = fetchQuotaSummary})

    local function fetchDailyLimit(a1)
        -- Line: 112
        -- upvalues: u25 (ref), FFlagDataHydrationAccountReset (upval), getLocalPlayerUserId (val), u26 (ref), u32 (ref)
        -- upvalues: u36 (ref), Promise (upval), asPromise (upval), fetch (upval), dailyLimitUrl (val), network (val)
        -- upvalues: responseDecoders (upval), u24 (val)
        -- types: a1: string
        local u1 = u25
        local u5 = if not FFlagDataHydrationAccountReset then nil else getLocalPlayerUserId()
        local u6 = u26
        local v1 = (u32:catch(function() -- Line: 116
            return nil
        end)):andThen(function()
            -- Line: 119
            -- upvalues: u36 (upval), u1 (val), u25 (upval), Promise (upval), FFlagDataHydrationAccountReset (upval)
            -- upvalues: u5 (val), getLocalPlayerUserId (upval), asPromise (upval), fetch (upval), dailyLimitUrl (upval)
            -- upvalues: network (upval), responseDecoders (upval), u6 (val), u26 (upval), u24 (upval)
            if not u36 and u1 == u25 then
                if FFlagDataHydrationAccountReset and u5 ~= getLocalPlayerUserId() then
                    return Promise.reject("Creator Credit store changed before queued daily-limit read")
                end

                return (asPromise(
                    (fetch({
                        method = "GET",
                        analyticsKey = "creator-credit.get-daily-limit",
                        url = dailyLimitUrl,
                        network = network,
                        decode = responseDecoders.decodeDailyLimitSettings,
                    }))
                )):andThen(function(a1)
                    -- Line: 132
                    -- upvalues: u36 (upval), u1 (upval), u25 (upval), Promise (upval)
                    -- upvalues: FFlagDataHydrationAccountReset (upval), u5 (upval), getLocalPlayerUserId (upval)
                    -- upvalues: u6 (upval), u26 (upval), u24 (upval)
                    if not u36 and u1 == u25 then
                        if FFlagDataHydrationAccountReset and u5 ~= getLocalPlayerUserId() then
                            return Promise.reject("Creator Credit store changed during daily-limit read")
                        end

                        if u6 ~= u26 then
                            return u24.getItem("current-user").data(false) or a1
                        end

                        return a1
                    end

                    return Promise.reject("Creator Credit store changed during daily-limit read")
                end)
            end

            return Promise.reject("Creator Credit store changed before queued daily-limit read")
        end)
        u32 = v1

        return v1
    end

    local u85 = createDataResolver({supportsMultiGet = false, cache = u24, fetchFn = fetchDailyLimit})

    local function getQuotaSummary() -- Line: 155; upvalues: u75 (val)
        return u75.getAndFetchItem("current-user")
    end

    local function getQuotaSummarySignals() -- Line: 159; upvalues: u75 (val)
        return u75.getCachedItem("current-user")
    end

    local function refreshQuotaSummary()
        -- Line: 163
        -- upvalues: u25 (ref), FFlagDataHydrationAccountReset (upval), getLocalPlayerUserId (val)
        -- upvalues: fetchQuotaSummary (val), u36 (ref), Promise (upval), u20 (val)
        local u0 = u25
        local u4 = if not FFlagDataHydrationAccountReset then nil else getLocalPlayerUserId()

        return (fetchQuotaSummary("current-user")):andThen(function(a1)
            -- Line: 166
            -- upvalues: u36 (upval), u0 (val), u25 (upval), Promise (upval), FFlagDataHydrationAccountReset (upval)
            -- upvalues: u4 (val), getLocalPlayerUserId (upval), u20 (upval)
            if not u36 and u0 == u25 then
                if FFlagDataHydrationAccountReset and u4 ~= getLocalPlayerUserId() then
                    return Promise.reject("Creator Credit store changed during quota refresh")
                end

                u20.replaceItem("current-user", a1)

                return a1
            end

            return Promise.reject("Creator Credit store changed during quota refresh")
        end)
    end

    local function getDailyLimit() -- Line: 178; upvalues: u85 (val)
        return u85.getAndFetchItem("current-user")
    end

    local function getDailyLimitSignals() -- Line: 182; upvalues: u85 (val)
        return u85.getCachedItem("current-user")
    end

    local function refreshDailyLimit()
        -- Line: 186
        -- upvalues: u25 (ref), FFlagDataHydrationAccountReset (upval), getLocalPlayerUserId (val)
        -- upvalues: fetchDailyLimit (val), u36 (ref), Promise (upval), u24 (val)
        local u0 = u25
        local u4 = if not FFlagDataHydrationAccountReset then nil else getLocalPlayerUserId()

        return (fetchDailyLimit("current-user")):andThen(function(a1)
            -- Line: 189
            -- upvalues: u36 (upval), u0 (val), u25 (upval), Promise (upval), FFlagDataHydrationAccountReset (upval)
            -- upvalues: u4 (val), getLocalPlayerUserId (upval), u24 (upval)
            if not u36 and u0 == u25 then
                if FFlagDataHydrationAccountReset and u4 ~= getLocalPlayerUserId() then
                    return Promise.reject("Creator Credit store changed during daily-limit refresh")
                end

                u24.replaceItem("current-user", a1)

                return a1
            end

            return Promise.reject("Creator Credit store changed during daily-limit refresh")
        end)
    end

    local function setDailyLimit(a1)
        -- Line: 201
        -- upvalues: u25 (ref), FFlagDataHydrationAccountReset (upval), getLocalPlayerUserId (val), u35 (ref)
        -- upvalues: Promise (upval), u36 (ref), fetch (upval), dailyLimitUrl (val), network (val)
        -- upvalues: responseDecoders (upval), asPromise (upval), u26 (ref), u24 (val), u20 (val), u54 (ref)
        local u1 = u25
        local u5 = if not FFlagDataHydrationAccountReset then nil else getLocalPlayerUserId()
        local v1 = (u35:catch(function() -- Line: 204
        end)):andThen(function()
            -- Line: 205
            -- upvalues: FFlagDataHydrationAccountReset (upval), u5 (val), getLocalPlayerUserId (upval), Promise (upval)
            -- upvalues: u36 (upval), u1 (val), u25 (upval), fetch (upval), dailyLimitUrl (upval), a1 (val)
            -- upvalues: network (upval), responseDecoders (upval), asPromise (upval)
            if FFlagDataHydrationAccountReset and u5 ~= getLocalPlayerUserId() then
                return Promise.reject("Creator Credit account changed before daily-limit write")
            end

            if not u36 and u1 == u25 then
                return asPromise(
                    (fetch({
                        method = "PUT",
                        analyticsKey = "creator-credit.set-daily-limit",
                        url = dailyLimitUrl,
                        body = a1,
                        network = network,
                        decode = responseDecoders.decodeDailyLimitSettings,
                    }))
                )
            end

            return Promise.reject("Creator Credit store changed before queued daily-limit write")
        end)
        u35 = v1

        return v1:andThen(function(a1)
            -- Line: 225
            -- upvalues: FFlagDataHydrationAccountReset (upval), u5 (val), getLocalPlayerUserId (upval), Promise (upval)
            -- upvalues: u36 (upval), u1 (val), u25 (upval), u26 (upval), u24 (upval), u20 (upval), u54 (upval)
            if FFlagDataHydrationAccountReset and u5 ~= getLocalPlayerUserId() then
                return Promise.reject("Creator Credit account changed during daily-limit write")
            end

            if not u36 and u1 == u25 then
                u26 = u26 + 1
                u24.replaceItem("current-user", a1)

                local v1 = u20.getItem("current-user").data(false)

                if v1 then
                    local v2 = table.clone(v1)
                    v2.limitSettings = a1

                    u20.replaceItem("current-user", v2)
                end

                if FFlagDataHydrationAccountReset then
                    assert(u54, "Tier quota requires FFlagDataHydrationAccountReset")
                    u54.invalidate()
                end
            end

            return a1
        end)
    end

    local function clear()
        -- Line: 246
        -- upvalues: u25 (ref), u26 (ref), u75 (val), u85 (val), FFlagDataHydrationAccountReset (upval), u29 (ref)
        -- upvalues: Promise (upval), u32 (ref), u54 (ref)
        u25 = u25 + 1
        u26 = u26 + 1

        u75.clear()
        u85.clear()

        if FFlagDataHydrationAccountReset then
            u29 = Promise.resolve()
            u32 = Promise.resolve()

            assert(u54, "Tier quota requires FFlagDataHydrationAccountReset")
            u54.clear()
        end
    end

    local u108 = nil

    if FFlagDataHydrationAccountReset then
        u108 = (v1.observeLocalPlayerUserId or DataHydrationUtils.observeLocalPlayerUserId)(clear)
    end

    local v2 = {
        getQuotaSummary = getQuotaSummary,
        getQuotaSummarySignals = getQuotaSummarySignals,
        refreshQuotaSummary = refreshQuotaSummary,
        getDailyLimit = getDailyLimit,
        getDailyLimitSignals = getDailyLimitSignals,
        refreshDailyLimit = refreshDailyLimit,
        setDailyLimit = setDailyLimit,
        clear = clear,
        dispose = function()
            -- Line: 267
            -- upvalues: u36 (ref), u25 (ref), u26 (ref), u75 (val), u85 (val), FFlagDataHydrationAccountReset (upval)
            -- upvalues: u108 (ref), u54 (ref)
            if u36 then
                return
            end

            u36 = true
            u25 = u25 + 1
            u26 = u26 + 1

            u75.dispose()
            u85.dispose()

            if FFlagDataHydrationAccountReset then
                if u108 then
                    u108()
                end

                assert(u54, "Tier quota requires FFlagDataHydrationAccountReset")
                u54.dispose()
            end
        end,
    }

    if FFlagDataHydrationAccountReset then
        assert(u54, "Tier quota requires FFlagDataHydrationAccountReset")

        local v3 = u54
        v2.getTierQuotaSummary = v3.getTierQuotaSummary
        v2.getTierQuotaSummarySignals = v3.getTierQuotaSummarySignals
        v2.refreshTierQuotaSummary = v3.refreshTierQuotaSummary
    end

    return v2
end