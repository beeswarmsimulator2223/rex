-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createMomentsUserStore
-- Decompile time: 13.42 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local HttpClient = require(Parent.HttpClient)
local Signals = require(Parent.Signals)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.MomentsStoreTypes)

local fetchUserMoments = require(script.Parent.Requests.fetchUserMoments)

local function paramsKey(a1, a2) -- Line: 27; upvalues: HttpService (val); types: a1: number, a2: string?
    return HttpService:JSONEncode({targetUserId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
end

return function(a1)
    -- Line: 35
    -- upvalues: createDataCache (val), createDataResolver (val), Promise (val), HttpClient (val)
    -- upvalues: fetchUserMoments (val), HttpService (val), Signals (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u3 = {}
    local u4 = {}
    local u5 = {}
    local u12 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(),
        fetchFn = function(a1, a2)
            -- Line: 48
            -- upvalues: u3 (ref), Promise (upval), HttpClient (upval), fetchUserMoments (upval), u2 (val)
            -- types: a1: string
            local v1 = u3[a1]

            if v1 == nil then
                return Promise.reject((("Missing user moments request params for %*"):format(a1)))
            end

            return HttpClient.asPromise(fetchUserMoments(v1.targetUserId, v1.cursor, u2.network))
        end,
    })

    local function setParams(a1, a2)
        -- Line: 57
        -- upvalues: HttpService (upval), u3 (ref)
        -- types: a1: number, a2: string?
        local v1 = HttpService:JSONEncode({targetUserId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
        u3[v1] = {targetUserId = a1, cursor = a2}

        return v1
    end

    local u22, u23 = Signals.createSignal(0)
    local u27, u28 = Signals.createSignal({})

    return {
        getUserMoments = function(a1, a2)
            -- Line: 87
            -- upvalues: HttpService (upval), u4 (ref), HttpClient (upval), fetchUserMoments (upval), u2 (val), u5 (ref)
            -- types: a1: number, a2: string?
            local u13 = HttpService:JSONEncode({targetUserId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
            local v1 = u4[u13]

            if v1 ~= nil then
                return v1
            end

            local v2 = HttpClient.asPromise(fetchUserMoments(a1, a2, u2.network))
            u4[u13] = v2
            u5[u13] = a1

            v2:catch(function() -- Line: 96; upvalues: u4 (upval), u13 (val), u5 (upval)
                u4[u13] = nil
                u5[u13] = nil
            end)

            return v2
        end,
        getFreshUserMoments = function(a1, a2)
            -- Line: 105
            -- upvalues: HttpClient (upval), fetchUserMoments (upval), u2 (val)
            -- types: a1: number, a2: string?
            return HttpClient.asPromise(fetchUserMoments(a1, a2, u2.network))
        end,
        getCachedUserMoments = function(a1, a2)
            -- Line: 66
            -- upvalues: u12 (val), HttpService (upval), u3 (ref)
            -- types: a1: number, a2: string?
            local getCachedItem = u12.getCachedItem
            local v1 = HttpService:JSONEncode({targetUserId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
            u3[v1] = {targetUserId = a1, cursor = a2}

            return getCachedItem(v1)
        end,
        fetchUserMoments = function(a1, a2)
            -- Line: 73
            -- upvalues: u12 (val), HttpService (upval), u3 (ref)
            -- types: a1: number, a2: string?
            local fetchItem = u12.fetchItem
            local v1 = HttpService:JSONEncode({targetUserId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
            u3[v1] = {targetUserId = a1, cursor = a2}

            return fetchItem(v1)
        end,
        getAndFetchUserMoments = function(a1, a2)
            -- Line: 80
            -- upvalues: u12 (val), HttpService (upval), u3 (ref)
            -- types: a1: number, a2: string?
            local getAndFetchItem = u12.getAndFetchItem
            local v1 = HttpService:JSONEncode({targetUserId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
            u3[v1] = {targetUserId = a1, cursor = a2}

            return getAndFetchItem(v1)
        end,
        evictUserMoments = function(a1) -- Line: 236; upvalues: u5 (ref), u4 (ref); types: a1: number
            for i, j in u5 do
                if j == a1 then
                    u4[i] = nil
                    u5[i] = nil
                end
            end
        end,
        invalidateUser = function(a1) -- Line: 245; upvalues: u5 (ref), u4 (ref), u23 (val), u22 (val); types: a1: number
            for i, j in u5 do
                if j == a1 then
                    u4[i] = nil
                    u5[i] = nil
                end
            end

            u23(u22(false) + 1)
        end,
        getUserMomentsVersion = u22,
        getPendingUserMoments = u27,
        prependPendingUserMoment = function(a1, a2, a3) -- Line: 116; upvalues: u27 (val), u28 (val); types: a1: number, a3: number?
            local v1 = table.clone(u27(false))
            local v2 = table.clone(
                v1[a1] or {}
            )

            table.insert(
                v2,
                1,
                {moment = a2, startedAtClock = a3}
            )

            v1[a1] = v2
            u28(v1)
        end,
        removePendingUserMoment = function(a1, a2) -- Line: 128; upvalues: u27 (val), u28 (val); types: a1: number, a2: string
            local v1 = table.clone(u27(false))
            local v2 = v1[a1]

            if v2 == nil then
                return
            end

            local v3 = {}

            for i, j in v2 do
                if j.moment.momentId ~= a2 then
                    table.insert(v3, j)
                end
            end

            v1[a1] = if not (#v3 > 0) then nil else v3
            u28(v1)
        end,
        resolvePendingUserMoment = function(a1, a2, a3) -- Line: 144; upvalues: u27 (val), u28 (val); types: a1: number, a2: string
            local publishedMoment
            local v1 = table.clone(u27(false))
            local v2 = v1[a1] or {}
            local v3 = nil
            local feedItemId = a3.recommendationMetadata.feedItemId
            local v4 = v2
            local v5 = nil

            for i, j in v4, v5 do
                if j.moment.momentId == a2 then
                    v3 = i
                elseif j.publishedMoment ~= nil then
                    publishedMoment = j.publishedMoment

                    if publishedMoment.momentId == a3.momentId then
                        return false
                    end

                    if feedItemId ~= nil
                        and feedItemId ~= ""
                        and publishedMoment.recommendationMetadata.feedItemId == feedItemId then
                        return false
                    end
                end
            end

            if v3 ~= nil and v2[v3].status ~= "Moderated" then
                v4 = table.clone(v2)
                v5 = table.clone(v2[v3])
                v5.publishedMoment = a3
                v4[v3] = v5
                v1[a1] = v4

                u28(v1)

                return true
            end

            return false
        end,
        setPendingUserMomentStatus = function(a1, a2, a3) -- Line: 182; upvalues: u27 (val), u28 (val); types: a1: number, a2: string
            local v1, v2, v3
            local v4 = u27(false)[a1]

            if v4 == nil then
                return false
            end

            for i, j in v4 do
                if j.moment.momentId == a2 then
                    if j.publishedMoment == nil and j.status ~= "Moderated" then
                        v3 = table.clone(u27(false))
                        v1 = table.clone(v4)
                        v2 = table.clone(j)
                        v2.status = a3
                        v1[i] = v2
                        v3[a1] = v1

                        u28(v3)

                        return true
                    end

                    return false
                end
            end

            return false
        end,
        setPendingUserMomentCorrelationId = function(a1, a2, a3) -- Line: 210; upvalues: u27 (val), u28 (val); types: a1: number, a2: string, a3: string
            local v1, v2, v3
            local v4 = u27(false)[a1]

            if v4 == nil then
                return false
            end

            for i, j in v4 do
                if j.moment.momentId == a2 then
                    v3 = table.clone(u27(false))
                    v1 = table.clone(v4)
                    v2 = table.clone(j)
                    v2.correlationId = a3
                    v1[i] = v2
                    v3[a1] = v1

                    u28(v3)

                    return true
                end
            end

            return false
        end,
        clear = function() -- Line: 250; upvalues: u28 (val), u3 (ref), u4 (ref), u5 (ref), u12 (val)
            u28({})

            u3 = {}
            u4 = {}
            u5 = {}

            u12.clear()
        end,
        dispose = function() -- Line: 258; upvalues: u28 (val), u3 (ref), u4 (ref), u5 (ref), u12 (val)
            u28({})

            u3 = {}
            u4 = {}
            u5 = {}

            u12.dispose()
        end,
    }
end