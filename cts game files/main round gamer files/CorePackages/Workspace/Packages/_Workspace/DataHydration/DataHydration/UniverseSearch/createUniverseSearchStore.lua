-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseSearch.createUniverseSearchStore
-- Decompile time: 8.14 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchUniverseSearch = require(script.Parent.fetchUniverseSearch)
require(script.Parent.UniverseSearchStoreTypes)

local function paramsKey(a1) -- Line: 29; upvalues: HttpService (val)
    return HttpService:JSONEncode(a1)
end

return function(a1)
    -- Line: 33
    -- upvalues: Cryo (val), createDataCache (val), createDataResolver (val), fetchUniverseSearch (val)
    -- upvalues: HttpService (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u3 = {}
    local u4 = {}
    local u5 = {}

    local function applyItemPatches(a1) -- Line: 40; upvalues: u5 (ref), Cryo (upval)
        local data = a1.data

        if data ~= nil and next(u5) ~= nil then
            local v1
            local v2 = false
            local v3 = table.create(#data)

            for i, j in data do
                v1 = u5[j.id]

                if v1 == nil then
                    v3[i] = j
                else
                    v2 = true
                    v3[i] = (Cryo.Dictionary.join(j, v1))
                end
            end

            if not v2 then
                return a1
            end

            return Cryo.Dictionary.join(
                a1,
                {data = v3}
            )
        end

        return a1
    end

    local u8 = createDataCache()
    local u13 = createDataResolver({
        supportsMultiGet = false,
        cache = u8,
        fetchFn = function(a1, a2)
            -- Line: 71
            -- upvalues: u3 (ref), fetchUniverseSearch (upval), u2 (val), applyItemPatches (val)
            -- types: a1: string
            local v1 = u3[a1]
            return (fetchUniverseSearch(
                v1,
                {network = u2.network, baseUrl = u2.baseUrl}
            )):andThen(applyItemPatches)
        end,
    })

    return {
        getSearch = function(a1) -- Line: 80; upvalues: HttpService (upval), u3 (ref), u13 (val)
            local v1 = HttpService:JSONEncode(a1)
            u3[v1] = a1

            return u13.getCachedItem(v1)
        end,
        fetchSearch = function(a1) -- Line: 86; upvalues: HttpService (upval), u3 (ref), u13 (val)
            local v1 = HttpService:JSONEncode(a1)
            u3[v1] = a1

            return u13.fetchItem(v1)
        end,
        refreshSearch = function(a1)
            -- Line: 92
            -- upvalues: HttpService (upval), u3 (ref), u4 (ref), u8 (val), fetchUniverseSearch (upval), u2 (val)
            -- upvalues: applyItemPatches (val)
            local u5 = HttpService:JSONEncode(a1)
            u3[u5] = a1
            local u10 = (u4[u5] or 0) + 1
            u4[u5] = u10

            u8.resetFailedItem(u5)

            return (((fetchUniverseSearch(
                a1,
                {network = u2.network, baseUrl = u2.baseUrl}
            )):andThen(applyItemPatches)):andThen(function(a1)
                -- Line: 101
                -- upvalues: u4 (upval), u5 (val), u10 (val), u8 (upval)
                if u4[u5] == u10 then
                    u8.replaceItem(u5, a1)
                end

                return a1
            end)):catch(function(a1) -- Line: 107; upvalues: u4 (upval), u5 (val), u10 (val), u8 (upval)
                if u4[u5] == u10 then
                    u8.markItemsAsFailed({u5})
                end

                error(a1)
            end)
        end,
        getAndFetchSearch = function(a1) -- Line: 115; upvalues: HttpService (upval), u3 (ref), u13 (val)
            local v1 = HttpService:JSONEncode(a1)
            u3[v1] = a1

            return u13.getAndFetchItem(v1)
        end,
        updateSearchItem = function(a1, a2)
            -- Line: 123
            -- upvalues: u5 (ref), Cryo (upval), u3 (ref), u13 (val), applyItemPatches (val), u8 (val)
            -- types: a1: number, a2: table
            local v1, v2
            u5[a1] = (Cryo.Dictionary.join(
                u5[a1] or {},
                a2
            ))

            for i in u3 do
                v1 = u13.getCachedItem(i).data(false)

                if v1 ~= nil then
                    v2 = applyItemPatches(v1)

                    if v2 ~= v1 then
                        u8.updateItem(i, v2)
                    end
                end
            end
        end,
        invalidateAll = function() -- Line: 140; upvalues: u3 (ref), u4 (ref), u13 (val)
            u3 = {}
            u4 = {}

            u13.clear()
        end,
        dispose = function() -- Line: 146; upvalues: u3 (ref), u4 (ref), u5 (ref), u13 (val)
            u3 = {}
            u4 = {}
            u5 = {}

            u13.dispose()
        end,
    }
end