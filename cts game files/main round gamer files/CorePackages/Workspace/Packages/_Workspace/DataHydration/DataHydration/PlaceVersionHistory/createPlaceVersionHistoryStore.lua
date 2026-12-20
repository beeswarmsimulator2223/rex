-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceVersionHistory.createPlaceVersionHistoryStore
-- Decompile time: 9.80 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)

require(Parent.HttpClient)

local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)
local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchPlaceVersionHistory = require(script.Parent.fetchPlaceVersionHistory)

require(script.Parent.PlaceVersionHistoryStoreTypes)

return function(a1)
    -- Line: 28
    -- upvalues: createSingleEntityResolver (val), fetchPlaceVersionHistory (val), Promise (val), Signals (val)
    -- upvalues: Cryo (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {
        network = v1.network,
        baseUrl = v1.baseUrl,
        developBaseUrl = v1.developBaseUrl,
    }
    local u10 = createSingleEntityResolver(function(a1)
        -- Line: 36
        -- upvalues: fetchPlaceVersionHistory (upval), u3 (val)
        -- types: a1: number
        return fetchPlaceVersionHistory.fetchHistory(a1, u3)
    end)
    local u15 = createSingleEntityResolver(
        function(a1) -- Line: 42; upvalues: fetchPlaceVersionHistory (upval), u3 (val); types: a1: number
            return (fetchPlaceVersionHistory.fetchHistory(
                a1,
                u3,
                {isPublished = true, pageSize = 1}
            )):andThen(function(a1) -- Line: 48
                return {placeVersion = a1.placeVersions[1]}
            end)
        end,
        {resolver = {replaceItems = true}}
    )
    local u17 = {}
    local u20 = Promise.resolve()

    local function getFetchingMoreHistorySignal(a1)
        -- Line: 73
        -- upvalues: u17 (val), Signals (upval)
        -- types: a1: number
        local v1 = u17[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(false)
            u17[a1] = {getIsFetching = v2, setIsFetching = v3}
        end

        return v1
    end

    return {
        getHistory = u10.get,
        fetchHistory = u10.fetch,
        getAndFetchHistory = u10.getAndFetch,
        updateHistory = u10.update,
        fetchPageHistory = function(a1, a2)
            -- Line: 56
            -- upvalues: fetchPlaceVersionHistory (upval), u3 (val), u10 (val)
            -- types: a1: number
            return (fetchPlaceVersionHistory.fetchHistory(a1, u3, a2)):andThen(function(a1_2)
                -- Line: 62
                -- upvalues: u10 (upval), a1 (val)
                u10.update(a1, a1_2)
                return a1_2
            end)
        end,
        fetchMoreHistory = function(a1, a2)
            -- Line: 90
            -- upvalues: u10 (val), u17 (val), Signals (upval), u20 (val), fetchPlaceVersionHistory (upval), u3 (val)
            -- upvalues: Cryo (upval)
            -- types: a1: number, a2: string
            local v1
            local u8 = u10.get(a1).data(false)
            local u17_2 = u17[a1]

            if u17_2 == nil then
                local v2
                v1, v2 = Signals.createSignal(false)
                u17_2 = {getIsFetching = v1, setIsFetching = v2}
                u17[a1] = u17_2
            end

            if u8 ~= nil
                and u8.hasMore
                and u8.nextCursor == a2
                and a2 ~= ""
                and not u17_2.getIsFetching(false) then
                u17_2.setIsFetching(true)

                v1 = (fetchPlaceVersionHistory.fetchHistory(
                    a1,
                    u3,
                    {
                        cursor = a2,
                        pageSize = fetchPlaceVersionHistory.DEFAULT_HISTORY_PAGE_SIZE,
                    }
                )):andThen(function(a1_2)
                    -- Line: 108
                    -- upvalues: u10 (upval), a1 (val), u8 (val), a2 (val), Cryo (upval)
                    if (u10.get(a1).data(false)) == u8 then
                        local replaceItem = u10.cache.replaceItem
                        local v1 = tostring(a1)
                        local v2 = {}
                        local hasMore = a1_2.hasMore and a1_2.nextCursor ~= a2
                        v2.hasMore = hasMore
                        v2.nextCursor = a1_2.nextCursor
                        v2.placeVersions = Cryo.List.join(
                            u8.placeVersions or {},
                            a1_2.placeVersions or {}
                        )

                        replaceItem(v1, v2)
                    end
                end)
                v1:finally(function() -- Line: 120; upvalues: u17_2 (val)
                    u17_2.setIsFetching(false)
                end)

                return v1
            end

            return u20
        end,
        getIsFetchingMoreHistory = function(a1) -- Line: 86; upvalues: u17 (val), Signals (upval); types: a1: number
            local v1 = u17[a1]

            if v1 == nil then
                local v2, v3 = Signals.createSignal(false)
                u17[a1] = {getIsFetching = v2, setIsFetching = v3}
            end

            return v1.getIsFetching
        end,
        getLiveVersion = u15.get,
        fetchLiveVersion = u15.fetch,
        getAndFetchLiveVersion = u15.getAndFetch,
        revertVersion = function(a1, a2, a3)
            -- Line: 126
            -- upvalues: fetchPlaceVersionHistory (upval), u3 (val), u10 (val)
            -- types: a1: number, a2: number, a3: number
            return ((fetchPlaceVersionHistory.revertVersion(a2, a3, u3)):andThen(function(a1_2)
                -- Line: 133
                -- upvalues: a2 (val), a3 (val), u10 (upval), a1 (val)
                u10.fetch(a1)
                return {assetId = a2, assetVersionNumber = a3}
            end)):catch(function(a1) -- Line: 142
                error(a1)
            end)
        end,
        rollbackPlace = function(a1, a2, a3, a4)
            -- Line: 147
            -- upvalues: fetchPlaceVersionHistory (upval), u3 (val), u10 (val)
            -- types: a1: number, a2: number, a3: string?, a4: boolean?
            return ((fetchPlaceVersionHistory.rollbackPlace(a1, a2, a3, a4, u3)):andThen(function(a1_2)
                -- Line: 155
                -- upvalues: u10 (upval), a1 (val)
                u10.fetch(a1)
                return a1_2
            end)):catch(function(a1) -- Line: 159
                error(a1)
            end)
        end,
        addVersionNote = function(a1, a2, a3)
            -- Line: 164
            -- upvalues: fetchPlaceVersionHistory (upval), u3 (val), u10 (val)
            -- types: a1: number, a2: string
            return (fetchPlaceVersionHistory.addVersionNote(a1, a2, a3, u3)):andThen(function(a1_2)
                -- Line: 171
                -- upvalues: u10 (upval), a1 (val), a2 (val), a3 (val)
                local v1 = u10.get(a1).data(false)

                if v1 ~= nil and typeof(v1.placeVersions) == "table" then
                    local v2
                    local v3 = {}
                    local v4 = nil
                    local v5 = nil

                    for i, j in v1.placeVersions, v4, v5 do
                        if j.version ~= a2 then
                            v3[i] = j
                        else
                            v2 = {}

                            for k, n in j do
                                v2[k] = n
                            end

                            v2.title = a3.title
                            v2.description = a3.description
                            v3[i] = v2
                        end
                    end

                    u10.cache.replaceItem(
                        tostring(a1),
                        {
                            hasMore = v1.hasMore,
                            nextCursor = v1.nextCursor,
                            placeVersions = v3,
                        }
                    )

                    return a1_2
                end

                return a1_2
            end)
        end,
        clear = function() -- Line: 201; upvalues: u10 (val), u15 (val)
            u10.clear()
            u15.clear()
        end,
        dispose = function() -- Line: 206; upvalues: u10 (val), u15 (val)
            u10.dispose()
            u15.dispose()
        end,
    }
end