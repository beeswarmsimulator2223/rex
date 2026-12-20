-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorCredit.createMockStore
-- Decompile time: 12.25 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Promise = require(Parent.Promise)
local createDataCache = require(script.Parent.Parent.createDataCache)

require(script.Parent.types)
require(DataHydration.DataHydrationTypes)

local FFlagDataHydrationAccountReset = (require(Parent.SharedFlags)).FFlagDataHydrationAccountReset

local function defaultDailyLimit() -- Line: 49
    return {additionalUsageEnabled = false, dailyLimitSet = true, dailyLimit = 100}
end

local function defaultQuota() -- Line: 57
    return {
        freeTrialDailyAllowance = 100,
        freeTrialRemaining = 72,
        freeTrialPctUsed = 28,
        nextResetEligibleTime = "2026-07-17T00:00:00Z",
        robuxBalance = 500,
        robuxSpentToday = 0,
        limitRemaining = 100,
        freeTrialResetPeriod = "Daily",
        limitSettings = {additionalUsageEnabled = false, dailyLimitSet = true, dailyLimit = 100},
    }
end

return function(a1)
    -- Line: 71
    -- upvalues: createDataCache (val), FFlagDataHydrationAccountReset (val), LuauPolyfill (val), Promise (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u64 = createDataCache(300, 300)
    local u74 = createDataCache(300, 300)
    local u96 = {}
    local u108 = false

    local function getTierEntry(a1, a2)
        -- Line: 78
        -- upvalues: FFlagDataHydrationAccountReset (upval), u108 (ref), u96 (val), createDataCache (upval)
        assert(FFlagDataHydrationAccountReset, "Tier quota requires FFlagDataHydrationAccountReset")
        assert(not u108, "Creator Credit tier store is disposed")

        local v1 = true

        if a1 ~= "PRODUCT_BUILD" then
            v1 = a1 == "PRODUCT_BUILD_IN_STUDIO"
        end

        assert(v1, "Invalid quota product")

        v1 = true

        if a2 ~= "default" then
            v1 = a2 == "advanced"
        end

        assert(v1, "Invalid model tier")

        local v2 = ("%*:%*"):format(a1, a2)

        if u96[v2] == nil then
            u96[v2] = {requested = false, cache = createDataCache(300, 300), product = a1, tier = a2}
        end

        return u96[v2]
    end

    local function setTierQuota(a1, a2, a3) -- Line: 95; upvalues: getTierEntry (val)
        local v1 = getTierEntry(a1, a2)
        v1.quota = a3
        v1.error = nil

        v1.cache.replaceItem("current-user", (table.clone(a3)))
    end

    local function refreshTierQuotaSummary(a1, a2) -- Line: 103; upvalues: getTierEntry (val)
        local v1 = getTierEntry(a1, a2)
        v1.requested = true

        if v1.error == nil and v1.quota ~= nil then
            local quota = v1.quota
            local v2 = getTierEntry(a1, a2)
            v2.quota = quota
            v2.error = nil

            v2.cache.replaceItem("current-user", (table.clone(quota)))

            return v1.cache.getItem("current-user")
        end

        v1.cache.getItem("current-user")
        v1.cache.markItemsAsFailed({"current-user"})

        return v1.cache.getItem("current-user")
    end

    if FFlagDataHydrationAccountReset and v1.initialTierQuotas then
        local v2
        local v3 = nil
        local v4 = nil

        for i, j in v1.initialTierQuotas, v3, v4 do
            for k, n in j do
                v2 = getTierEntry(i, k)
                v2.quota = n
                v2.error = nil

                v2.cache.replaceItem("current-user", (table.clone(n)))
            end
        end
    end

    if v1.initialQuota then
        u64.replaceItem("current-user", v1.initialQuota)
    end

    if v1.initialDailyLimit then
        u74.replaceItem("current-user", v1.initialDailyLimit)
    end

    local u79 = nil
    local u80 = 0

    local function scheduleAutoPopulate()
        -- Line: 136
        -- upvalues: u79 (ref), u80 (ref), u64 (val), LuauPolyfill (upval)
        if u79 == nil then
            return
        end

        local u1 = u79

        if u80 <= 0 then
            u64.replaceItem("current-user", u1)
            return
        end

        LuauPolyfill.setTimeout(
            function() -- Line: 145; upvalues: u64 (upval), u1 (val)
                u64.replaceItem("current-user", u1)
            end,
            u80 * 1000
        )
    end

    local v5 = {
        getQuotaSummary = function() -- Line: 150; upvalues: u64 (val), u79 (ref), u80 (ref), LuauPolyfill (upval)
            local v1, v2 = u64.getItem("current-user")

            if v2 then
                if u79 == nil then
                    return v1
                end

                local u6 = u79

                if u80 <= 0 then
                    u64.replaceItem("current-user", u6)
                    return v1
                end

                LuauPolyfill.setTimeout(
                    function() -- Line: 145; upvalues: u64 (upval), u6 (val)
                        u64.replaceItem("current-user", u6)
                    end,
                    u80 * 1000
                )
            end

            return v1
        end,
        getQuotaSummarySignals = function() -- Line: 158; upvalues: u64 (val)
            return (u64.getItem("current-user"))
        end,
        refreshQuotaSummary = function() -- Line: 163; upvalues: u64 (val), u79 (ref), Promise (upval)
            local v1 = u64.getItem("current-user").data(false)
            local v2 = u79
                or v1
                    or {
                        freeTrialDailyAllowance = 100,
                        freeTrialRemaining = 72,
                        freeTrialPctUsed = 28,
                        nextResetEligibleTime = "2026-07-17T00:00:00Z",
                        robuxBalance = 500,
                        robuxSpentToday = 0,
                        limitRemaining = 100,
                        freeTrialResetPeriod = "Daily",
                        limitSettings = {additionalUsageEnabled = false, dailyLimitSet = true, dailyLimit = 100},
                    }

            u64.replaceItem("current-user", v2)

            return Promise.resolve(v2)
        end,
        getDailyLimit = function() -- Line: 170; upvalues: u74 (val)
            if u74.getItem("current-user").data(false) == nil then
                u74.replaceItem(
                    "current-user",
                    {additionalUsageEnabled = false, dailyLimitSet = true, dailyLimit = 100}
                )
            end

            return (u74.getItem("current-user"))
        end,
        getDailyLimitSignals = function() -- Line: 178; upvalues: u74 (val)
            return (u74.getItem("current-user"))
        end,
        refreshDailyLimit = function() -- Line: 183; upvalues: u74 (val), Promise (upval)
            local v1 = u74.getItem("current-user").data(false)
                or {additionalUsageEnabled = false, dailyLimitSet = true, dailyLimit = 100}
            u74.replaceItem("current-user", v1)

            return Promise.resolve(v1)
        end,
        setDailyLimit = function(a1)
            -- Line: 189
            -- upvalues: u74 (val), FFlagDataHydrationAccountReset (upval), u96 (val), refreshTierQuotaSummary (val)
            -- upvalues: Promise (upval)
            u74.replaceItem("current-user", a1)

            if FFlagDataHydrationAccountReset then
                for i, j in u96 do
                    j.cache.clear()

                    if j.requested then
                        refreshTierQuotaSummary(j.product, j.tier)
                    end
                end
            end

            return Promise.resolve(a1)
        end,
        clear = function() -- Line: 202; upvalues: u64 (val), u74 (val), FFlagDataHydrationAccountReset (upval), u96 (val)
            u64.clear()
            u74.clear()

            if FFlagDataHydrationAccountReset then
                for i, j in u96 do
                    j.cache.clear()

                    j.quota = nil
                    j.error = nil
                end
            end
        end,
        dispose = function()
            -- Line: 214
            -- upvalues: FFlagDataHydrationAccountReset (upval), u108 (ref), u64 (val), u74 (val), u96 (val)
            if FFlagDataHydrationAccountReset then
                if u108 then
                    return
                end

                u108 = true
            end

            u64.dispose()
            u74.dispose()

            if FFlagDataHydrationAccountReset then
                for i, j in u96 do
                    j.cache.dispose()
                end
            end
        end,
        _setQuota = function(a1) -- Line: 240; upvalues: u64 (val)
            u64.replaceItem("current-user", a1)
        end,
        _setDailyLimit = function(a1) -- Line: 243; upvalues: u74 (val)
            u74.replaceItem("current-user", a1)
        end,
        _setError = function() -- Line: 246; upvalues: u64 (val)
            u64.markItemsAsFailed({"current-user"})
        end,
        _setLoading = function() -- Line: 249; upvalues: u64 (val)
            u64.clear()
        end,
        _setAutoPopulate = function(a1, a2) -- Line: 252; upvalues: u79 (ref), u80 (ref); types: a2: number?
            u79 = a1
                or {
                    freeTrialDailyAllowance = 100,
                    freeTrialRemaining = 72,
                    freeTrialPctUsed = 28,
                    nextResetEligibleTime = "2026-07-17T00:00:00Z",
                    robuxBalance = 500,
                    robuxSpentToday = 0,
                    limitRemaining = 100,
                    freeTrialResetPeriod = "Daily",
                    limitSettings = {additionalUsageEnabled = false, dailyLimitSet = true, dailyLimit = 100},
                }
            u80 = a2 or 0
        end,
    }

    if FFlagDataHydrationAccountReset then
        function v5.getTierQuotaSummary(a1, a2)
            -- Line: 258
            -- upvalues: getTierEntry (val), refreshTierQuotaSummary (val)
            local v1 = getTierEntry(a1, a2)
            v1.requested = true
            local v2, v3 = v1.cache.getItem("current-user")

            if v3 and v1.quota then
                refreshTierQuotaSummary(a1, a2)
            end

            return v2
        end

        function v5.getTierQuotaSummarySignals(a1, a2) -- Line: 267; upvalues: getTierEntry (val)
            return getTierEntry(a1, a2).cache.getItem("current-user")
        end

        v5.refreshTierQuotaSummary = refreshTierQuotaSummary
        v5._setTierQuota = setTierQuota

        function v5._setTierError(a1, a2, a3) -- Line: 272; upvalues: getTierEntry (val)
            local v1 = getTierEntry(a1, a2)
            v1.error = a3 or {errorMessage = "Mock tier quota failed"}

            v1.cache.getItem("current-user")
            v1.cache.markItemsAsFailed({"current-user"})
        end

        function v5._setTierLoading(a1, a2) -- Line: 278; upvalues: getTierEntry (val)
            local v1 = getTierEntry(a1, a2)
            v1.cache.clear()

            v1.quota = nil
            v1.error = nil
        end

        function v5._setTierRefreshQuota(a1, a2, a3) -- Line: 284; upvalues: getTierEntry (val)
            local v1 = getTierEntry(a1, a2)
            v1.quota = a3
            v1.error = nil
        end
    end

    return v5
end