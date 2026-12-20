-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Presence.createPresenceStore
-- Decompile time: 9.63 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
local DataStatus = (require(DataHydration.DataHydrationTypes)).DataStatus
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local Requests = require(DataHydration.Presence.Requests)

require(script.Parent.Requests.MultiGetPresenceByUserIds)

local normalizePresenceRawData = require(script.Parent.normalizePresenceRawData)
local FFlagProfileCTAHydratePresenceFromMetadata = require(DataHydration.Flags.FFlagProfileCTAHydratePresenceFromMetadata)
local FFlagPresenceStoreRefetchOnClear = require(DataHydration.Flags.FFlagPresenceStoreRefetchOnClear)
local FFlagPresenceStoreKeepLastKnownPresence = require(DataHydration.Flags.FFlagPresenceStoreKeepLastKnownPresence)
local u57 = game:DefineFastInt("PresenceStorePollingTtlSec", 60)
local u63 = game:DefineFastInt("RTEPresenceStorePollingTtlSec", 0)

game:DefineFastInt("PresenceStoreProcessDelaySec", 1)

local function getFIntPresenceStoreProcessDelaySec() -- Line: 58
    return game:GetFastInt("PresenceStoreProcessDelaySec")
end

return function()
    -- Line: 62
    -- upvalues: createDataCache (val), u57 (val), u63 (val), createDataResolver (val)
    -- upvalues: FFlagPresenceStoreKeepLastKnownPresence (val), Cryo (val), Requests (val)
    -- upvalues: normalizePresenceRawData (val), Signals (val), FFlagPresenceStoreRefetchOnClear (val), DataStatus (val)
    -- upvalues: FFlagProfileCTAHydratePresenceFromMetadata (val), SignalsExperimental (val)
    local u2 = createDataCache(u57)
    local u10 = createDataCache(if not (u63 > 0) then (1 / 0) else u63)
    local u11 = {}
    local u12 = {}
    local u23 = createDataResolver({
        cache = u2,
        supportsMutations = FFlagPresenceStoreKeepLastKnownPresence,
        queueProcessDelaySec = game:GetFastInt("PresenceStoreProcessDelaySec"),
        fetchFn = function(a1)
            -- Line: 98
            -- upvalues: Cryo (upval), Requests (upval), normalizePresenceRawData (upval)
            -- types: a1: table
            local v1 = Cryo.Dictionary.keys(a1)
            return (Requests.MultiGetPresenceByUserIds(v1)):andThen(function(a1)
                -- Line: 100
                -- upvalues: normalizePresenceRawData (upval)
                local v1
                local v2 = {}

                for i, j in a1 and a1.responseBody and a1.responseBody.userPresences or {} do
                    v1 = normalizePresenceRawData(j)

                    if v1 then
                        v2[v1.id] = v1
                    end
                end

                return v2
            end)
        end,
    })

    local function updatePresenceCaches(a1, a2, a3)
        -- Line: 156
        -- upvalues: FFlagProfileCTAHydratePresenceFromMetadata (upval), u2 (val), u10 (val), u11 (val)
        -- types: a1: string, a3: table?
        local v1

        if FFlagProfileCTAHydratePresenceFromMetadata and a3 and a3.isRealtimeUnknown then
            u2.replaceItem(a1, a2)
            return
        end

        u2.replaceItem(a1, a2)

        if not a3 then
            v1 = false
        else
            v1 = true

            if a3.isUpdatedRealtime ~= true then
                v1 = false
            end
        end

        u10.replaceItem(a1, v1)

        u11[a1] = v1
    end

    local function disposeLockAwarePresenceEffects()
        -- Line: 214
        -- upvalues: u12 (val), FFlagPresenceStoreKeepLastKnownPresence (upval), u23 (val)
        for i, j in u12 do
            j()

            if FFlagPresenceStoreKeepLastKnownPresence then
                u23.clearMutation(i)
            end
        end

        table.clear(u12)
    end

    return {
        GetPresenceByUserId = function(a1, a2)
            -- Line: 118
            -- upvalues: u23 (val), u12 (val), Signals (upval), u10 (val), FFlagPresenceStoreRefetchOnClear (upval)
            -- upvalues: FFlagPresenceStoreKeepLastKnownPresence (upval), DataStatus (upval)
            -- types: a1: string, a2: table?
            if a2 and a2.skipFetch == true then
                return u23.getCachedItem(a1)
            end

            if u12[a1] == nil then
                u12[a1] = (Signals.createEffect(function(a1_2)
                    -- Line: 125
                    -- upvalues: u10 (upval), a1 (val), u23 (upval), FFlagPresenceStoreRefetchOnClear (upval)
                    -- upvalues: FFlagPresenceStoreKeepLastKnownPresence (upval), DataStatus (upval)
                    local v1 = u10.getItem(a1)
                    local v2 = u23.getCachedItem(a1)

                    if not FFlagPresenceStoreRefetchOnClear then
                        if v1.data(a1_2) == true and v2 ~= nil then
                            return
                        end

                        u23.getAndFetchItem(a1)

                        return
                    end

                    local v3 = v2.data(a1_2)

                    if FFlagPresenceStoreKeepLastKnownPresence then
                        if v3 ~= nil or (v2.status(a1_2)) == DataStatus.Failed then
                            u23.clearMutation(a1)
                        end
                    end

                    if v1.data(a1_2) == true and v3 ~= nil then
                        return
                    end

                    u23.getAndFetchItem(a1)
                end))
            end

            if FFlagPresenceStoreKeepLastKnownPresence then
                return u23.getOptimisticCachedItem(a1)
            end

            return u23.getCachedItem(a1)
        end,
        UpdateUserPresence = function(a1, a2, a3)
            -- Line: 175
            -- upvalues: FFlagPresenceStoreRefetchOnClear (upval), SignalsExperimental (upval)
            -- upvalues: FFlagPresenceStoreKeepLastKnownPresence (upval), u12 (val), u23 (val)
            -- upvalues: FFlagProfileCTAHydratePresenceFromMetadata (upval), u2 (val), u10 (val), u11 (val)
            -- types: a1: string, a3: table?
            local v1

            if FFlagPresenceStoreRefetchOnClear then
                SignalsExperimental.batch(function()
                    -- Line: 182
                    -- upvalues: FFlagPresenceStoreKeepLastKnownPresence (upval), a2 (val), u12 (upval), a1 (val)
                    -- upvalues: u23 (upval), a3 (val), FFlagProfileCTAHydratePresenceFromMetadata (upval), u2 (upval)
                    -- upvalues: u10 (upval), u11 (upval)
                    local v1, v2

                    if FFlagPresenceStoreKeepLastKnownPresence then
                        if a2 ~= nil then
                            if a2 ~= nil then
                                u23.clearMutation(a1)
                            end
                        elseif u12[a1] then
                            v1 = u23.getOptimisticCachedItem(a1).data(false)

                            if v1 ~= nil then
                                u23.clearMutation(a1)
                                u23.setMutation(a1, v1)
                            end
                        elseif a2 ~= nil then
                            u23.clearMutation(a1)
                        end
                    end

                    local v3 = a1
                    v1 = a2
                    local v4 = a3

                    if FFlagProfileCTAHydratePresenceFromMetadata and v4 and v4.isRealtimeUnknown then
                        u2.replaceItem(v3, v1)
                        return
                    end

                    u2.replaceItem(v3, v1)

                    if not v4 then
                        v2 = false
                    else
                        v2 = true

                        if v4.isUpdatedRealtime ~= true then
                            v2 = false
                        end
                    end

                    u10.replaceItem(v3, v2)

                    u11[v3] = v2
                end)
                return
            end

            if FFlagProfileCTAHydratePresenceFromMetadata and a3 and a3.isRealtimeUnknown then
                u2.replaceItem(a1, a2)
                return
            end

            u2.replaceItem(a1, a2)

            if not a3 then
                v1 = false
            else
                v1 = true

                if a3.isUpdatedRealtime ~= true then
                    v1 = false
                end
            end

            u10.replaceItem(a1, v1)

            u11[a1] = v1
        end,
        RefreshPresenceByUserId = function(a1) -- Line: 210; upvalues: u23 (val); types: a1: string
            u23.fetchItem(a1)
        end,
        clear = function() -- Line: 224; upvalues: disposeLockAwarePresenceEffects (val), u10 (val), u23 (val)
            disposeLockAwarePresenceEffects()
            u10.clear()
            u23.clear()
        end,
        dispose = function() -- Line: 230; upvalues: disposeLockAwarePresenceEffects (val), u10 (val), u23 (val)
            disposeLockAwarePresenceEffects()
            u10.dispose()
            u23.dispose()
        end,
    }
end