-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ProfileInsights.createProfileInsightsStore
-- Decompile time: 8.90 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local ProfileInsightsModel = require(Parent.ProfileInsights).ProfileInsightsModel
local MultiGetProfileInsights = require(script.Parent.Requests.MultiGetProfileInsights)

require(script.Parent.ProfileInsightsStoreTypes)

local FFlagProfileInsightsKeyByRankingStrategy = (require(Parent.SharedFlags)).FFlagProfileInsightsKeyByRankingStrategy
local u42 = game:DefineFastInt("ProfileInsightsStoreProcessDelaySec", 0)

local function createInsightBucket()
    -- Line: 36
    -- upvalues: createDataCache (val), createDataResolver (val), u42 (val), Cryo (val), MultiGetProfileInsights (val)
    -- upvalues: ProfileInsightsModel (val)
    local u2 = {}
    return {
        resolver = createDataResolver({
            replaceItems = true,
            cache = createDataCache(),
            queueProcessDelaySec = u42,
            onClear = function() -- Line: 46; upvalues: u2 (val)
                table.clear(u2)
            end,
            fetchFn = function(a1)
                -- Line: 49
                -- upvalues: Cryo (upval), u2 (val), MultiGetProfileInsights (upval), ProfileInsightsModel (upval)
                -- types: a1: table
                local v1
                local u40 = Cryo.Dictionary.keys(a1)
                local rankingStrategy = nil
                local count = nil
                local v2 = nil
                local v3 = nil

                for i, j in u40, v2, v3 do
                    v1 = u2[j]

                    if v1 then
                        if rankingStrategy == nil then
                            rankingStrategy = v1.rankingStrategy
                        end

                        if count == nil then
                            count = v1.count
                        end

                        u2[j] = nil
                    end
                end

                return (MultiGetProfileInsights({userIds = u40, count = count, rankingStrategy = rankingStrategy})):andThen(function(a1)
                    -- Line: 72
                    -- upvalues: ProfileInsightsModel (upval), u40 (val)
                    local v1 = ProfileInsightsModel.createProfileInsightsList(if not a1 then nil else a1.userInsights)
                    local v2 = {}

                    for i, j in u40 do
                        v2[j] = {isOfflineFrequents = false, targetUserId = j, mutualFriends = {}}
                    end

                    for k, n in v1 do
                        if v2[n.targetUserId] ~= nil then
                            v2[n.targetUserId] = n
                        end
                    end

                    return v2
                end)
            end,
        }),
        pendingFetchOptions = u2,
    }
end

if FFlagProfileInsightsKeyByRankingStrategy then
    return function() -- Line: 102; upvalues: createInsightBucket (val)
        local u0 = {}

        local function getBucket(a1)
            -- Line: 105
            -- upvalues: u0 (val), createInsightBucket (upval)
            -- types: a1: string?
            local v1 = a1 or ""
            local v2 = u0[v1]

            if v2 == nil then
                u0[v1] = (createInsightBucket())
            end

            return v2
        end

        return {
            GetProfileInsight = function(a1, a2) -- Line: 115; upvalues: u0 (val), createInsightBucket (upval)
                local v1 = (if not a2 then nil else a2.rankingStrategy) or ""
                local v2 = u0[v1]

                if v2 == nil then
                    u0[v1] = (createInsightBucket())
                end

                if a2 and a2.skipFetch then
                    return v2.resolver.getCachedItem(a1)
                end

                if a2 then
                    v2.pendingFetchOptions[a1] = {rankingStrategy = a2.rankingStrategy, count = a2.count}
                end

                return v2.resolver.getAndFetchItem(a1)
            end,
            clear = function() -- Line: 131; upvalues: u0 (val)
                for i, j in u0 do
                    j.resolver.clear()
                end
            end,
            dispose = function() -- Line: 136; upvalues: u0 (val)
                for i, j in u0 do
                    j.resolver.dispose()
                end
            end,
        }
    end
end

return function()
    -- Line: 144
    -- upvalues: createDataCache (val), createDataResolver (val), u42 (val), Cryo (val), MultiGetProfileInsights (val)
    -- upvalues: ProfileInsightsModel (val)
    local v1 = createDataCache()
    local u2 = {}
    local u7 = createDataResolver({
        cache = v1,
        queueProcessDelaySec = u42,
        fetchFn = function(a1)
            -- Line: 156
            -- upvalues: Cryo (upval), u2 (val), MultiGetProfileInsights (upval), ProfileInsightsModel (upval)
            -- types: a1: table
            local v1
            local u40 = Cryo.Dictionary.keys(a1)
            local rankingStrategy = nil
            local count = nil
            local v2 = nil
            local v3 = nil

            for i, j in u40, v2, v3 do
                v1 = u2[j]

                if v1 then
                    if rankingStrategy == nil then
                        rankingStrategy = v1.rankingStrategy
                    end

                    if count == nil then
                        count = v1.count
                    end

                    u2[j] = nil
                end
            end

            return (MultiGetProfileInsights({userIds = u40, count = count, rankingStrategy = rankingStrategy})):andThen(function(a1)
                -- Line: 179
                -- upvalues: ProfileInsightsModel (upval), u40 (val)
                local v1 = ProfileInsightsModel.createProfileInsightsList(if not a1 then nil else a1.userInsights)
                local v2 = {}

                for i, j in u40 do
                    v2[j] = {isOfflineFrequents = false, targetUserId = j, mutualFriends = {}}
                end

                for k, n in v1 do
                    if v2[n.targetUserId] ~= nil then
                        v2[n.targetUserId] = n
                    end
                end

                return v2
            end)
        end,
    })

    return {
        GetProfileInsight = function(a1, a2) -- Line: 203; upvalues: u7 (val), u2 (val)
            if a2 and a2.skipFetch then
                return u7.getCachedItem(a1)
            end

            if a2 then
                u2[a1] = {rankingStrategy = a2.rankingStrategy, count = a2.count}
            end

            return u7.getAndFetchItem(a1)
        end,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end