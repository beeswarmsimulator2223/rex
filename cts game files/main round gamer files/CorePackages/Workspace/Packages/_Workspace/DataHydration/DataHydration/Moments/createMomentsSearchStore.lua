-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createMomentsSearchStore
-- Decompile time: 6.06 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
require(script.Parent.MomentsStoreTypes)

local fetchSearchMoments = require(script.Parent.Requests.fetchSearchMoments)
local Promise = require(Parent.Promise)

return function(a1)
    -- Line: 23
    -- upvalues: createDataCache (val), createDataResolver (val), Promise (val), DataHydrationUtils (val)
    -- upvalues: HttpClient (val), fetchSearchMoments (val)
    local u2 = createDataCache()
    local u3 = 0
    local u4 = false
    local u5 = nil
    local u9 = createDataResolver({
        replaceItems = true,
        cache = u2,
        fetchFn = function(a1) -- Line: 32; upvalues: Promise (upval); types: a1: table
            return Promise.reject("Search results must be fetched through searchAsync")
        end,
    })
    local u10 = {}

    local function cancelPendingRequests() -- Line: 37; upvalues: u10 (ref)
        local v1 = u10
        u10 = {}

        for i in v1 do
            i()
        end
    end

    local u16 = DataHydrationUtils.observeLocalPlayerUserId(function()
        -- Line: 44
        -- upvalues: u3 (ref), u5 (ref), u10 (ref), u9 (val)
        u3 = u3 + 1
        u5 = nil
        local v1 = u10
        u10 = {}

        for i in v1 do
            i()
        end

        u9.clear()
    end)

    return {
        searchAsync = function(a1_2, a2)
            -- Line: 53
            -- upvalues: u4 (ref), u5 (ref), u3 (ref), u10 (ref), u9 (val), DataHydrationUtils (upval)
            -- upvalues: HttpClient (upval), fetchSearchMoments (upval), a1 (val), u2 (val)
            -- types: a1_2: string, a2: string?
            local v1
            assert(not u4, "Search store is disposed")

            local v2 = false

            if a2 ~= nil then
                v2 = u5 == nil
            end

            local v3 = if not v2 then a2 else nil

            if v3 ~= nil then
                assert(a1_2 == u5, "A new query requires an empty search cursor")
            else
                u3 = u3 + 1
                u5 = nil
                v1 = u10
                u10 = {}

                for i in v1 do
                    i()
                end

                u9.clear()

                u5 = a1_2
            end

            v1 = u3
            local v4 = DataHydrationUtils.getLocalPlayerUserId()
            local u60 = HttpClient.asPromise(fetchSearchMoments(a1_2, v3, a1))

            local function cancel() -- Line: 69; upvalues: u60 (val)
                u60:cancel()
            end

            u10[cancel] = true
            local v5, v6 = u60:await()
            u10[cancel] = nil

            if not v5 then
                if v2 and v1 == u3 then
                    u5 = nil
                end

                error(v6)
            end

            local v7 = not u4

            if v7 then
                v7 = false

                if v1 == u3 then
                    v7 = v4 == DataHydrationUtils.getLocalPlayerUserId()
                end
            end

            assert(v7, "Search request was superseded")

            v6.reset = if not v2 then nil else true
            local v8 = {}

            for j, k in v6.moments do
                v8[k.momentId] = k
            end

            u2.replaceItems(v8)

            return v6
        end,
        getMoment = function(a1) -- Line: 96; upvalues: u4 (ref), u9 (val); types: a1: string
            if u4 then
                return nil
            end

            return u9.getCachedItem(a1).data(false)
        end,
        dispose = function() -- Line: 102; upvalues: u4 (ref), u3 (ref), u10 (ref), u16 (val), u9 (val)
            if u4 then
                return
            end

            u4 = true
            u3 = u3 + 1
            local v1 = u10
            u10 = {}

            for i in v1 do
                i()
            end

            u16()
            u9.dispose()
        end,
    }
end