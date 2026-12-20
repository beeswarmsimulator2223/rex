-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.DataStore.createSduiFeedStore
-- Decompile time: 26.80 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local Signals = require(Parent.Signals)

require(ServerDrivenUi.DataStore.SduiFeedStoreTypes)

local DiscoveryEventErrorLogger = (require(Parent.DiscoveryUtils)).DiscoveryEventErrorLogger
local FFlagLuaAppRfySignalApportioning = require(Parent.SharedFlags).FFlagLuaAppRfySignalApportioning
local u26 = game:DefineFastFlag("LuaAppNilApportionedItems", false)
local FFlagLuaAppAddRequestIdToRfySignalApportioning = require(Parent.SharedFlags).FFlagLuaAppAddRequestIdToRfySignalApportioning
local u37 = (game:DefineFastInt("SduiCreateSduiFeedStoreLogDelayMs", 1000)) / 1000

return function()
    -- Line: 27
    -- upvalues: Signals (val), FFlagLuaAppRfySignalApportioning (val)
    -- upvalues: FFlagLuaAppAddRequestIdToRfySignalApportioning (val), u37 (val), DiscoveryEventErrorLogger (val)
    -- upvalues: u26 (val)
    local u0 = {}
    local u1 = {}
    local u2 = {}
    local v1, u7 = Signals.createSignal({})
    local v2, u12 = Signals.createSignal(0)
    local v3, v4 = Signals.createSignal({})
    local u21 = v4

    local function createItemCollectionSignal(a1, a2)
        -- Line: 57
        -- upvalues: Signals (upval), u0 (val)
        -- types: a1: string
        local v1, v2 = Signals.createSignal(a2)
        u0[a1] = {get = v1, set = v2}

        return u0[a1]
    end

    local function getItemCollection(a1, a2)
        -- Line: 66
        -- upvalues: u0 (val), Signals (upval)
        -- types: a1: string, a2: boolean?
        local v1 = u0[a1]

        if v1 == nil then
            if not a2 then
                error((("createSduiFeedStore missing item collection for feedItemKey %*"):format(a1)))
            else
                local v2, v3 = Signals.createSignal(nil)
                u0[a1] = {get = v2, set = v3}
                v1 = u0[a1]
            end
        end

        return v1.get
    end

    local function getFirstItemCollectionWithFilter(a1) -- Line: 81; upvalues: u0 (val); types: a1: function
        for i, j in u0 do
            if a1(j.get(false)) then
                return j.get
            end
        end

        return nil
    end

    local function setItemCollections(a1) -- Line: 93; upvalues: u0 (val), Signals (upval); types: a1: table
        local v1, v2, v3

        for i, j in a1 do
            if not u0[i] then
                v1, v2 = Signals.createSignal(j)
                u0[i] = {get = v1, set = v2}
                v3 = u0[i]
            else
                u0[i].set(j)
            end
        end
    end

    local setApportioningData = nil
    local updateApportioningCapacity = nil
    local getSingleGridApportioningMetadata = nil
    local getApportionedItems = nil

    if FFlagLuaAppRfySignalApportioning then
        local u33 = if not FFlagLuaAppAddRequestIdToRfySignalApportioning then
            nil
        else
            function(a1, a2) -- Line: 106; types: a1: string, a2: string?
                if a2 then
                    return a1 .. "_" .. a2
                end

                return a1
            end

        local function createApportioningDataSignals(a1, a2, a3)
            -- Line: 115
            -- upvalues: FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), u33 (val), Signals (upval), u1 (val)
            -- upvalues: u2 (val)
            -- types: a1: string, a2: table, a3: string?
            local v1 = if not FFlagLuaAppAddRequestIdToRfySignalApportioning then a1 else u33(a1, a3)
            local v2, v3 = Signals.createSignal(a2.items)
            local v4, v5 = Signals.createSignal(a2.gridApportioningMetadata)
            local v6 = {
                isCapacityUpdateScheduled = false,
                getItems = v2,
                setItems = v3,
                getGridApportioningMetadata = v4,
                setGridApportioningMetadata = v5,
                scheduledCapacityUpdates = {},
            }
            local v7, v8 = Signals.createSignal(v6)
            u1[v1] = {get = v7, set = v8}

            if FFlagLuaAppAddRequestIdToRfySignalApportioning then
                local previousKey = u2[a1] and u2[a1].previousKey
                local currentKey = u2[a1] and u2[a1].currentKey

                if previousKey then
                    u1[previousKey] = nil
                end

                u2[a1] = {previousKey = currentKey, currentKey = v1}
            end
        end

        local function u38(a1, a2)
            -- Line: 163
            -- upvalues: FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), u33 (val), u1 (val)
            -- upvalues: createApportioningDataSignals (val)
            -- types: a1: string, a2: string?
            local v1

            if not u1[if not FFlagLuaAppAddRequestIdToRfySignalApportioning then a1 else u33(a1, a2)] then
                createApportioningDataSignals(
                    a1,
                    {items = {}, gridApportioningMetadata = {}},
                    if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else a2
                )
            end

            return u1[v1].get
        end

        function setApportioningData(a1, a2)
            -- Line: 181
            -- upvalues: FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), u33 (val), u1 (val)
            -- upvalues: createApportioningDataSignals (val)
            -- types: a1: table, a2: string?
            local v1, v2
            local v3 = nil
            local v4 = nil
            local v5 = a2

            for i, j in a1, v3, v4 do
                v1 = if not FFlagLuaAppAddRequestIdToRfySignalApportioning then i else u33(i, v5)

                if not u1[v1] then
                    createApportioningDataSignals(i, j, if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else v5)
                else
                    v2 = u1[v1].get(false)
                    v2.setItems(j.items)
                    v2.setGridApportioningMetadata(j.gridApportioningMetadata)

                    v2.scheduledCapacityUpdates = {}
                    v2.isCapacityUpdateScheduled = false

                    if v2.capacityUpdateCoroutine then
                        task.cancel(v2.capacityUpdateCoroutine)

                        v2.capacityUpdateCoroutine = nil
                    end
                end
            end
        end

        local function updateGridApportioningMetadata(a1, a2)
            -- Line: 216
            -- upvalues: u38 (val), FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), u33 (val), u37 (upval)
            -- upvalues: u1 (val), DiscoveryEventErrorLogger (upval)
            -- types: a1: string, a2: string?
            local capacity
            local v1 = u38(a1, if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else a2)(false)
            local v2 = v1.getGridApportioningMetadata(false)
            local scheduledCapacityUpdates = v1.scheduledCapacityUpdates

            if #v2 == 0 then
                local u25 = if not FFlagLuaAppAddRequestIdToRfySignalApportioning then
                    a1
                else
                    u33(a1, a2)
                task.delay(
                    u37,
                    function() -- Line: 232; upvalues: u1 (upval), u25 (val), DiscoveryEventErrorLogger (upval)
                        local v1 = u1[u25].get(false)

                        if #(v1 and v1.getGridApportioningMetadata(false) or {}) == 0 then
                            DiscoveryEventErrorLogger.reportError(
                                "ApportioningEmptyGridMetadata",
                                ("Apportioning grid metadata is empty for %* in updateGridApportioningMetadata"):format(u25),
                                {apportioningKey = u25}
                            )
                        end
                    end
                )

                return
            end

            local v3 = 1
            local v4 = {}
            local v5 = nil
            local v6 = nil

            for i, j in v2, v5, v6 do
                capacity = if not scheduledCapacityUpdates[j.sortIndex] then
                    j.capacity
                else
                    scheduledCapacityUpdates[j.sortIndex]
                table.insert(
                    v4,
                    {sortIndex = j.sortIndex, startingItemIndex = v3, capacity = capacity}
                )

                v3 = v3 + capacity
            end

            v1.setGridApportioningMetadata(v4)
        end

        function updateApportioningCapacity(a1, a2, a3, a4)
            -- Line: 272
            -- upvalues: u38 (val), FFlagLuaAppAddRequestIdToRfySignalApportioning (upval)
            -- upvalues: updateGridApportioningMetadata (val)
            -- types: a1: string, a2: number, a3: number, a4: string?
            local u14 = u38(a1, if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else a4)(false)
            u14.scheduledCapacityUpdates[a2] = a3

            if not u14.isCapacityUpdateScheduled then
                u14.isCapacityUpdateScheduled = true
                u14.capacityUpdateCoroutine = task.defer(function()
                    -- Line: 287
                    -- upvalues: updateGridApportioningMetadata (upval), a1 (val)
                    -- upvalues: FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), a4 (val), u14 (val)
                    updateGridApportioningMetadata(a1, if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else a4)

                    u14.scheduledCapacityUpdates = {}
                    u14.isCapacityUpdateScheduled = false
                    u14.capacityUpdateCoroutine = nil
                end)
            end
        end

        function getSingleGridApportioningMetadata(a1, a2, a3)
            -- Line: 299
            -- upvalues: Signals (upval), u38 (val), FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), u37 (upval)
            -- upvalues: u33 (val), u1 (val), DiscoveryEventErrorLogger (upval)
            -- types: a1: string, a2: number, a3: string?
            return Signals.createComputed(function(a1_2)
                -- Line: 300
                -- upvalues: u38 (upval), a1 (val), FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), a3 (val)
                -- upvalues: u37 (upval), u33 (upval), u1 (upval), DiscoveryEventErrorLogger (upval), a2 (val)
                local v1 = a1
                v1 = u38(v1, if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else a3)(a1_2).getGridApportioningMetadata(a1_2)

                if #v1 == 0 then
                    task.delay(
                        u37,
                        function()
                            -- Line: 311
                            -- upvalues: FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), u33 (upval), a1 (upval)
                            -- upvalues: a3 (upval), u1 (upval), DiscoveryEventErrorLogger (upval), a2 (upval)
                            local v1 = if not FFlagLuaAppAddRequestIdToRfySignalApportioning then
                                a1
                            else
                                u33(a1, a3)
                            local v2 = u1[v1].get(false)

                            if #(v2 and v2.getGridApportioningMetadata(false) or {}) == 0 then
                                DiscoveryEventErrorLogger.reportError(
                                    "ApportioningEmptyGridMetadata",
                                    ("Apportioning grid metadata is empty for %* in getSingleGridApportioningMetadata"):format(v1),
                                    {apportioningKey = v1, sortIndex = a2}
                                )
                            end
                        end
                    )
                    return nil
                end

                for i, j in v1 do
                    if j.sortIndex == a2 then
                        return j
                    end
                end

                return nil
            end)
        end

        function getApportionedItems(a1, a2, a3)
            -- Line: 342
            -- upvalues: Signals (upval), u38 (val), FFlagLuaAppAddRequestIdToRfySignalApportioning (upval)
            -- upvalues: getSingleGridApportioningMetadata (ref), u33 (val), u37 (upval), u1 (val)
            -- upvalues: DiscoveryEventErrorLogger (upval), u26 (upval)
            -- types: a1: string, a2: number, a3: string?
            return Signals.createComputed(function(a1_2)
                -- Line: 343
                -- upvalues: u38 (upval), a1 (val), FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), a3 (val)
                -- upvalues: getSingleGridApportioningMetadata (upval), a2 (val), u33 (upval), u37 (upval), u1 (upval)
                -- upvalues: DiscoveryEventErrorLogger (upval), u26 (upval)
                local v1 = a1
                local v2 = u38(v1, if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else a3)(a1_2)
                v1 = v2.getItems(a1_2)
                local v3 = a2
                local v4 = getSingleGridApportioningMetadata(a1, v3, if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else a3)(a1_2)

                if #v1 == 0 and #v2.getGridApportioningMetadata(false) == 0 then
                    local u42 = if not FFlagLuaAppAddRequestIdToRfySignalApportioning then
                        a1
                    else
                        u33(a1, a3)
                    task.delay(
                        u37,
                        function()
                            -- Line: 361
                            -- upvalues: u1 (upval), u42 (val), DiscoveryEventErrorLogger (upval), a2 (upval)
                            local v1 = u1[u42].get(false)
                            local v2 = v1 and v1.getItems(false) or {}
                            local v3 = v1 and v1.getGridApportioningMetadata(false) or {}

                            if #v2 == 0 and #v3 == 0 then
                                DiscoveryEventErrorLogger.reportError(
                                    "ApportioningEmptyData",
                                    ("All apportioning data is empty for %* in getApportionedItems"):format(u42),
                                    {apportioningKey = u42, sortIndex = a2}
                                )
                            end
                        end
                    )

                    if u26 then
                        return nil
                    end

                    return {}
                end

                if not v4 then
                    local u52 = nil
                    task.delay(
                        u37,
                        function()
                            -- Line: 382
                            -- upvalues: FFlagLuaAppAddRequestIdToRfySignalApportioning (upval), u33 (upval), a1 (upval)
                            -- upvalues: a3 (upval), getSingleGridApportioningMetadata (upval), a2 (upval), u1 (upval)
                            -- upvalues: u52 (ref), DiscoveryEventErrorLogger (upval)
                            local v1 = if not FFlagLuaAppAddRequestIdToRfySignalApportioning then
                                a1
                            else
                                u33(a1, a3)
                            local v2 = getSingleGridApportioningMetadata(a1, a2, if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else a3)

                            if not v2(false) then
                                v2 = u1[v1].get(false)
                                local v3 = v2 and v2.getGridApportioningMetadata(false) or {}
                                local v4 = {}

                                for i, j in v3 do
                                    table.insert(v4, j.sortIndex)
                                end

                                u52 = if not (#v4 > 0) then "none" else table.concat(v4, ",")
                                DiscoveryEventErrorLogger.reportError(
                                    "ApportioningSortIndexNotFound",
                                    ("Sort index %* not found in apportioning data for %*"):format(a2, v1),
                                    {
                                        apportioningKey = v1,
                                        sortIndex = a2,
                                        availableSortIndices = u52,
                                    }
                                )
                            end
                        end
                    )

                    return {}
                end

                local startingItemIndex = v4.startingItemIndex
                local v5 = {}

                for i = startingItemIndex, (math.min(startingItemIndex + v4.capacity - 1, #v1)) do
                    table.insert(v5, v1[i])
                end

                return v5
            end)
        end
    end

    return {
        getFirstItemCollectionWithFilter = getFirstItemCollectionWithFilter,
        getItemCollection = getItemCollection,
        getTemplates = v1,
        getDataUpdatedTimestamp = v2,
        getItemCollectionKeys = v3,
        updateApportioningCapacity = if not FFlagLuaAppRfySignalApportioning then nil else updateApportioningCapacity,
        getSingleGridApportioningMetadata = if not FFlagLuaAppRfySignalApportioning then nil else getSingleGridApportioningMetadata,
        getApportionedItems = if not FFlagLuaAppRfySignalApportioning then nil else getApportionedItems,
        updateData = function(a1, a2)
            -- Line: 431
            -- upvalues: u7 (val), u12 (val), setItemCollections (val), u21 (ref)
            -- upvalues: FFlagLuaAppRfySignalApportioning (upval), setApportioningData (ref)
            -- upvalues: FFlagLuaAppAddRequestIdToRfySignalApportioning (upval)
            -- types: a2: string?
            if a1.templates then
                u7(a1.templates)
            end

            if a1.dataUpdatedTimestamp then
                u12(a1.dataUpdatedTimestamp)
            end

            if a1.itemCollections then
                setItemCollections(a1.itemCollections)

                local v1 = {}

                for i in a1.itemCollections do
                    table.insert(v1, i)
                end

                u21(v1)
            end

            if FFlagLuaAppRfySignalApportioning and a1.apportioningData then
                setApportioningData(a1.apportioningData, if not FFlagLuaAppAddRequestIdToRfySignalApportioning then nil else a2)
            end
        end,
    }
end