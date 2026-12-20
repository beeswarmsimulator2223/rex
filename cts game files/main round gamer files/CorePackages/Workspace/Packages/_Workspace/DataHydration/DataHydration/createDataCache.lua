-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.createDataCache
-- Decompile time: 27.75 ms

local Players = game:GetService("Players")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local DataStatus = (require(DataHydration.DataHydrationTypes)).DataStatus
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local getLocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId
local observeLocalPlayerUserId = DataHydrationUtils.observeLocalPlayerUserId
local SharedFlags = require(Parent.SharedFlags)
local FFlagDataHydrationAccountReset = SharedFlags.FFlagDataHydrationAccountReset
local FFlagDataHydrationStaleTime = SharedFlags.FFlagDataHydrationStaleTime
local FFlagSduiReleaseSearchResultsPageState = SharedFlags.FFlagSduiReleaseSearchResultsPageState
local FFlagDataHydrationPreserveIncompleteCatalogResults = require(DataHydration.Flags.FFlagDataHydrationPreserveIncompleteCatalogResults)
local u44 = game:DefineFastInt("LuaAppDefaultDataTtlSec", 3600)
local u50 = game:DefineFastInt("LuaAppDefaultFailedDataTtlSec", 60)

return function(a1, a2, a3)
    -- Line: 33
    -- upvalues: u44 (val), u50 (val), FFlagDataHydrationPreserveIncompleteCatalogResults (val), Signals (val)
    -- upvalues: DataStatus (val), FFlagDataHydrationStaleTime (val), SignalsExperimental (val), Cryo (val)
    -- upvalues: FFlagDataHydrationAccountReset (val), getLocalPlayerUserId (val), observeLocalPlayerUserId (val)
    -- upvalues: Players (val), FFlagSduiReleaseSearchResultsPageState (val)
    -- types: a1: number?, a2: number?
    local u4 = a1

    if not u4 then
        u4 = u44
    end

    local u7 = a2

    if not u7 then
        u7 = u50
    end

    local sanitizeItem = if not a3 then nil else a3.sanitizeItem
    local ttlSecondsForItem = if not FFlagDataHydrationPreserveIncompleteCatalogResults then
        nil
    else
        if not a3 then nil else a3.ttlSecondsForItem
    local u16 = {}
    local u17 = {}
    local u18 = {}
    local u19 = {}
    local u20 = {}

    local function expiryFor(a1, a2)
        -- Line: 50
        -- upvalues: ttlSecondsForItem (val), u4 (val)
        -- types: a1: userdata, a2: number
        if not ttlSecondsForItem then
            return a2
        end

        local v1 = os.clock()
        local v2 = ttlSecondsForItem(a1) or u4

        return v1 + v2
    end

    local function getOrCreateSignals(a1)
        -- Line: 54
        -- upvalues: u16 (ref), u17 (ref), Signals (upval), u18 (ref), DataStatus (upval)
        -- types: a1: string
        if u16[a1] == nil or u17[a1] == nil then
            u16[a1] = {}
            local v1 = u16[a1]
            local v2 = u17
            local v3, v4 = Signals.createSignal(nil)
            v1.data = v3
            v2[a1] = v4
            v1 = u16[a1]
            v2 = u18
            v3, v4 = Signals.createSignal(DataStatus.NotReady)
            v1.status = v3
            v2[a1] = v4
        end

        return u16[a1], u17[a1]
    end

    local function getItem(a1, a2, a3)
        -- Line: 66
        -- upvalues: getOrCreateSignals (val), FFlagDataHydrationStaleTime (upval), DataStatus (upval), u20 (ref)
        -- upvalues: u19 (ref)
        -- types: a1: string, a2: function?, a3: number?
        local v1
        local v2 = getOrCreateSignals(a1)

        if FFlagDataHydrationStaleTime and a3 ~= nil then
            v1 = v2.data(false)
            local v3 = v2.status(false)

            if v3 ~= DataStatus.Failed then
                v3 = u20[a1]
                local v4 = false

                if v1 ~= nil then
                    v4 = false

                    if v3 ~= nil then
                        v4 = os.clock() - v3 < a3
                    end
                end

                if v4 and a2 then
                    return v2, a2(v1)
                end

                return v2, not v4
            end
        end

        v1 = true

        if u19[a1] and os.clock() < u19[a1] then
            local v5 = v2.data(false)
            local v6 = v2.status(false)

            if v5 == nil and v6 ~= DataStatus.Failed then
                return v2, v1
            end

            if a2 then
                return v2, (a2(v5))
            end

            v1 = false
        end

        return v2, v1
    end

    local function getItems(a1, a2, a3)
        -- Line: 106
        -- upvalues: getItem (val)
        -- types: a1: table, a2: function?, a3: number?
        local v1, v2
        local v3 = {}
        local v4 = {}

        if not a1 then
            return v3, v4
        end

        for i, j in a1 do
            v1, v2 = getItem(j, a2, a3)
            v3[j] = v1
            v4[j] = v2
        end

        return v3, v4
    end

    local function replaceItems(a1)
        -- Line: 126
        -- upvalues: u4 (val), getOrCreateSignals (val), sanitizeItem (val), u18 (ref), DataStatus (upval), u19 (ref)
        -- upvalues: ttlSecondsForItem (val), FFlagDataHydrationStaleTime (upval), u20 (ref)
        -- upvalues: SignalsExperimental (upval)
        -- types: a1: table
        local u2 = os.clock()
        local u4_2 = u2 + u4

        SignalsExperimental.batch(function()
            -- Line: 129
            -- upvalues: a1 (val), getOrCreateSignals (upval), sanitizeItem (upval), u18 (upval), DataStatus (upval)
            -- upvalues: u19 (upval), u4_2 (val), ttlSecondsForItem (upval), u4 (upval)
            -- upvalues: FFlagDataHydrationStaleTime (upval), u20 (upval), u2 (val)
            local v1, v2, v3, v4, v5
            local v6 = nil
            local v7 = nil

            for i, j in a1, v6, v7 do
                _, v3 = getOrCreateSignals(i)
                v3(if not sanitizeItem then j else sanitizeItem(j))
                u18[i](DataStatus.Ready)

                v4 = u19

                if not ttlSecondsForItem then
                    v5 = u4_2
                else
                    v1 = os.clock()
                    v2 = ttlSecondsForItem(j) or u4
                    v5 = v1 + v2
                end

                v4[i] = v5

                if FFlagDataHydrationStaleTime then
                    u20[i] = u2
                end
            end
        end)
    end

    local function updateItems(a1, a2)
        -- Line: 143
        -- upvalues: u4 (val), getOrCreateSignals (val), Cryo (upval), sanitizeItem (val), u18 (ref), DataStatus (upval)
        -- upvalues: u19 (ref), ttlSecondsForItem (val), FFlagDataHydrationStaleTime (upval), u20 (ref)
        -- upvalues: SignalsExperimental (upval)
        -- types: a1: table, a2: boolean?
        local u3 = os.clock()
        local u5 = u3 + u4

        SignalsExperimental.batch(function()
            -- Line: 146
            -- upvalues: a1 (val), getOrCreateSignals (upval), Cryo (upval), sanitizeItem (upval), u18 (upval)
            -- upvalues: DataStatus (upval), a2 (val), u19 (upval), u5 (val), ttlSecondsForItem (upval), u4 (upval)
            -- upvalues: FFlagDataHydrationStaleTime (upval), u20 (upval), u3 (val)
            local v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = nil
            local v10 = nil

            for i, j in a1, v9, v10 do
                v4, v5 = getOrCreateSignals(i)
                v6 = v4.data(false)
                v7 = if not v6 then
                    j
                else
                    if type(v6) ~= "table" then
                        j
                    else
                        if type(j) ~= "table" then j else Cryo.Dictionary.join(v6, j)

                v5(if not sanitizeItem then v7 else sanitizeItem(v7))
                u18[i](DataStatus.Ready)

                if a2 ~= false then
                    v8 = u19

                    if not ttlSecondsForItem then
                        v1 = u5
                    else
                        v2 = os.clock()
                        v3 = ttlSecondsForItem(v7) or u4
                        v1 = v2 + v3
                    end

                    v8[i] = v1

                    if FFlagDataHydrationStaleTime then
                        u20[i] = u3
                    end
                end
            end
        end)
    end

    local function updateItem(a1, a2, a3)
        -- Line: 170
        -- upvalues: getOrCreateSignals (val), Cryo (upval), sanitizeItem (val), u18 (ref), DataStatus (upval)
        -- upvalues: u19 (ref), u4 (val), ttlSecondsForItem (val), FFlagDataHydrationStaleTime (upval), u20 (ref)
        -- types: a1: string, a2: userdata, a3: boolean?
        local v1, v2 = getOrCreateSignals(a1)
        local v3 = v1.data(false)
        local v4 = if not v3 then
            a2
        else
            if type(v3) ~= "table" then
                a2
            else
                if type(a2) ~= "table" then a2 else Cryo.Dictionary.join(v3, a2)

        v2(if not sanitizeItem then v4 else sanitizeItem(v4))
        u18[a1](DataStatus.Ready)

        if a3 ~= false then
            local v5
            local v6 = u19
            local v7 = os.clock() + u4

            if not ttlSecondsForItem then
                v5 = v7
            else
                local v8 = os.clock()
                local v9 = ttlSecondsForItem(v4) or u4
                v5 = v8 + v9
            end

            v6[a1] = v5

            if FFlagDataHydrationStaleTime then
                u20[a1] = (os.clock())
            end
        end
    end

    local function replaceItem(a1, a2)
        -- Line: 189
        -- upvalues: getOrCreateSignals (val), sanitizeItem (val), u18 (ref), DataStatus (upval), u19 (ref), u4 (val)
        -- upvalues: ttlSecondsForItem (val), FFlagDataHydrationStaleTime (upval), u20 (ref)
        -- types: a1: string, a2: userdata
        local v1, v2
        _, v1 = getOrCreateSignals(a1)

        v1(if not sanitizeItem then a2 else sanitizeItem(a2))
        u18[a1](DataStatus.Ready)

        local v3 = u19
        local v4 = os.clock() + u4

        if not ttlSecondsForItem then
            v2 = v4
        else
            local v5 = os.clock()
            local v6 = ttlSecondsForItem(a2) or u4
            v2 = v5 + v6
        end

        v3[a1] = v2

        if FFlagDataHydrationStaleTime then
            u20[a1] = (os.clock())
        end
    end

    local function resetFailedItem(a1)
        -- Line: 203
        -- upvalues: u16 (ref), DataStatus (upval), u18 (ref)
        -- types: a1: string
        local v1 = u16[a1]

        if v1 and (v1.status(false)) == DataStatus.Failed then
            u18[a1](DataStatus.NotReady)
        end
    end

    local function resetFailedItems(a1)
        -- Line: 210
        -- upvalues: u16 (ref), DataStatus (upval), u18 (ref)
        -- types: a1: table
        local v1

        for i, j in a1 do
            v1 = u16[j]

            if v1 and (v1.status(false)) == DataStatus.Failed then
                u18[j](DataStatus.NotReady)
            end
        end
    end

    local function markItemsAsFailed(a1)
        -- Line: 216
        -- upvalues: u7 (val), u18 (ref), DataStatus (upval), u19 (ref), SignalsExperimental (upval)
        -- types: a1: table
        local u4 = os.clock() + u7
        SignalsExperimental.batch(function()
            -- Line: 218
            -- upvalues: a1 (val), u18 (upval), DataStatus (upval), u19 (upval), u4 (val)
            local v1 = nil
            local v2 = nil

            for i, j in a1, v1, v2 do
                if u18[j] then
                    u18[j](DataStatus.Failed)
                end

                u19[j] = u4
            end
        end)
    end

    local function releaseEntries()
        -- Line: 229
        -- upvalues: u19 (ref), FFlagDataHydrationStaleTime (upval), u20 (ref), u16 (ref), u17 (ref), u18 (ref)
        u19 = {}

        if FFlagDataHydrationStaleTime then
            u20 = {}
        end

        u16 = {}
        u17 = {}
        u18 = {}
    end

    local function removeItem(a1)
        -- Line: 240
        -- upvalues: u16 (ref), u17 (ref), u18 (ref), u19 (ref), u20 (ref)
        -- types: a1: string
        u16[a1] = nil
        u17[a1] = nil
        u18[a1] = nil
        u19[a1] = nil
        u20[a1] = nil
    end

    local function invalidateEntries()
        -- Line: 249
        -- upvalues: SignalsExperimental (upval), u19 (ref), FFlagDataHydrationStaleTime (upval), u20 (ref), u16 (ref)
        -- upvalues: u17 (ref), u18 (ref), DataStatus (upval)
        SignalsExperimental.batch(function()
            -- Line: 250
            -- upvalues: u19 (upval), FFlagDataHydrationStaleTime (upval), u20 (upval), u16 (upval), u17 (upval)
            -- upvalues: u18 (upval), DataStatus (upval)
            table.clear(u19)

            if FFlagDataHydrationStaleTime then
                table.clear(u20)
            end

            for i in u16 do
                u17[i](nil)
                u18[i](DataStatus.NotReady)
            end
        end)
    end

    local function clear()
        -- Line: 262
        -- upvalues: FFlagDataHydrationAccountReset (upval), SignalsExperimental (upval), u19 (ref)
        -- upvalues: FFlagDataHydrationStaleTime (upval), u20 (ref), u16 (ref), u17 (ref), u18 (ref), DataStatus (upval)
        -- upvalues: releaseEntries (val)
        if FFlagDataHydrationAccountReset then
            SignalsExperimental.batch(function()
                -- Line: 250
                -- upvalues: u19 (upval), FFlagDataHydrationStaleTime (upval), u20 (upval), u16 (upval), u17 (upval)
                -- upvalues: u18 (upval), DataStatus (upval)
                table.clear(u19)

                if FFlagDataHydrationStaleTime then
                    table.clear(u20)
                end

                for i in u16 do
                    u17[i](nil)
                    u18[i](DataStatus.NotReady)
                end
            end)
            return
        end

        releaseEntries()
    end

    local u50_2 = getLocalPlayerUserId()
    local u87 = nil
    local u77 = nil

    if not FFlagDataHydrationAccountReset then
        u87 = (Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
            -- Line: 282
            -- upvalues: getLocalPlayerUserId (upval), u50_2 (ref), FFlagDataHydrationAccountReset (upval)
            -- upvalues: SignalsExperimental (upval), u19 (ref), FFlagDataHydrationStaleTime (upval), u20 (ref)
            -- upvalues: u16 (ref), u17 (ref), u18 (ref), DataStatus (upval), releaseEntries (val)
            local v1 = getLocalPlayerUserId()

            if v1 ~= u50_2 then
                u50_2 = v1

                if FFlagDataHydrationAccountReset then
                    SignalsExperimental.batch(function()
                        -- Line: 250
                        -- upvalues: u19 (upval), FFlagDataHydrationStaleTime (upval), u20 (upval), u16 (upval)
                        -- upvalues: u17 (upval), u18 (upval), DataStatus (upval)
                        table.clear(u19)

                        if FFlagDataHydrationStaleTime then
                            table.clear(u20)
                        end

                        for i in u16 do
                            u17[i](nil)
                            u18[i](DataStatus.NotReady)
                        end
                    end)
                    return
                end

                releaseEntries()
            end
        end)
    elseif if not a3 then true else if a3.observeLocalUser == nil then true else a3.observeLocalUser then
        u77 = observeLocalPlayerUserId(function(a1)
            -- Line: 276
            -- upvalues: u50_2 (ref), FFlagDataHydrationAccountReset (upval), SignalsExperimental (upval), u19 (ref)
            -- upvalues: FFlagDataHydrationStaleTime (upval), u20 (ref), u16 (ref), u17 (ref), u18 (ref)
            -- upvalues: DataStatus (upval), releaseEntries (val)
            u50_2 = a1

            if FFlagDataHydrationAccountReset then
                SignalsExperimental.batch(function()
                    -- Line: 250
                    -- upvalues: u19 (upval), FFlagDataHydrationStaleTime (upval), u20 (upval), u16 (upval), u17 (upval)
                    -- upvalues: u18 (upval), DataStatus (upval)
                    table.clear(u19)

                    if FFlagDataHydrationStaleTime then
                        table.clear(u20)
                    end

                    for i in u16 do
                        u17[i](nil)
                        u18[i](DataStatus.NotReady)
                    end
                end)
                return
            end

            releaseEntries()
        end)
    end

    return {
        getItem = getItem,
        getItems = getItems,
        updateItems = updateItems,
        updateItem = updateItem,
        replaceItems = replaceItems,
        replaceItem = replaceItem,
        markItemsAsFailed = markItemsAsFailed,
        resetFailedItem = resetFailedItem,
        resetFailedItems = resetFailedItems,
        removeItem = if not FFlagSduiReleaseSearchResultsPageState then nil else removeItem,
        clear = clear,
        dispose = function()
            -- Line: 291
            -- upvalues: FFlagDataHydrationAccountReset (upval), u77 (ref), releaseEntries (val), u87 (ref)
            -- upvalues: SignalsExperimental (upval), u19 (ref), FFlagDataHydrationStaleTime (upval), u20 (ref)
            -- upvalues: u16 (ref), u17 (ref), u18 (ref), DataStatus (upval)
            if FFlagDataHydrationAccountReset then
                if u77 then
                    u77()

                    u77 = nil
                end

                releaseEntries()

                return
            end

            if u87 then
                u87:Disconnect()

                u87 = nil
            end

            if FFlagDataHydrationAccountReset then
                SignalsExperimental.batch(function()
                    -- Line: 250
                    -- upvalues: u19 (upval), FFlagDataHydrationStaleTime (upval), u20 (upval), u16 (upval), u17 (upval)
                    -- upvalues: u18 (upval), DataStatus (upval)
                    table.clear(u19)

                    if FFlagDataHydrationStaleTime then
                        table.clear(u20)
                    end

                    for i in u16 do
                        u17[i](nil)
                        u18[i](DataStatus.NotReady)
                    end
                end)
                return
            end

            releaseEntries()
        end,
    }
end