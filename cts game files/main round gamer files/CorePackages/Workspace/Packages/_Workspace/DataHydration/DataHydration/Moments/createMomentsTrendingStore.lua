-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createMomentsTrendingStore
-- Decompile time: 6.39 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local HttpClient = require(Parent.HttpClient)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.MomentsStoreTypes)

local fetchTrendingMoments = require(script.Parent.Requests.fetchTrendingMoments)

local function paramsKey(a1, a2) -- Line: 26; upvalues: HttpService (val); types: a1: string, a2: string?
    return HttpService:JSONEncode({momentsSessionId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
end

return function(a1)
    -- Line: 34
    -- upvalues: createDataCache (val), createDataResolver (val), Promise (val), HttpClient (val)
    -- upvalues: fetchTrendingMoments (val), HttpService (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u3 = {}
    local u10 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(),
        fetchFn = function(a1, a2)
            -- Line: 42
            -- upvalues: u3 (ref), Promise (upval), HttpClient (upval), fetchTrendingMoments (upval), u2 (val)
            -- types: a1: string
            local v1 = u3[a1]

            if v1 == nil then
                return Promise.reject((("Missing trending moments request params for %*"):format(a1)))
            end

            return HttpClient.asPromise(fetchTrendingMoments(v1.momentsSessionId, v1.cursor, u2.network))
        end,
    })

    local function setParams(a1, a2)
        -- Line: 56
        -- upvalues: HttpService (upval), u3 (ref)
        -- types: a1: string, a2: string?
        local v1 = HttpService:JSONEncode({momentsSessionId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
        u3[v1] = {momentsSessionId = a1, cursor = a2}

        return v1
    end

    return {
        getTrending = function(a1, a2, a3)
            -- Line: 86
            -- upvalues: HttpClient (upval), fetchTrendingMoments (upval), u2 (val)
            -- types: a1: string, a2: string?
            return HttpClient.asPromise(fetchTrendingMoments(a1, a2, u2.network, a3))
        end,
        getCachedTrending = function(a1, a2)
            -- Line: 65
            -- upvalues: u10 (val), HttpService (upval), u3 (ref)
            -- types: a1: string, a2: string?
            local getCachedItem = u10.getCachedItem
            local v1 = HttpService:JSONEncode({momentsSessionId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
            u3[v1] = {momentsSessionId = a1, cursor = a2}

            return getCachedItem(v1)
        end,
        fetchTrending = function(a1, a2)
            -- Line: 72
            -- upvalues: u10 (val), HttpService (upval), u3 (ref)
            -- types: a1: string, a2: string?
            local fetchItem = u10.fetchItem
            local v1 = HttpService:JSONEncode({momentsSessionId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
            u3[v1] = {momentsSessionId = a1, cursor = a2}

            return fetchItem(v1)
        end,
        getAndFetchTrending = function(a1, a2)
            -- Line: 79
            -- upvalues: u10 (val), HttpService (upval), u3 (ref)
            -- types: a1: string, a2: string?
            local getAndFetchItem = u10.getAndFetchItem
            local v1 = HttpService:JSONEncode({momentsSessionId = a1, hasCursor = a2 ~= nil, cursor = a2 or ""})
            u3[v1] = {momentsSessionId = a1, cursor = a2}

            return getAndFetchItem(v1)
        end,
        clear = function() -- Line: 90; upvalues: u3 (ref), u10 (val)
            u3 = {}
            u10.clear()
        end,
        dispose = function() -- Line: 95; upvalues: u3 (ref), u10 (val)
            u3 = {}
            u10.dispose()
        end,
    }
end