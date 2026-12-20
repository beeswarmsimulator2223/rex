-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.createJoiningUniverseId
-- Decompile time: 16.47 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local Signals = require(Parent.Signals)
local PlaceDetails = require(Parent.DataHydration.PlaceDetails)
local FFlagDataHydrationAccountResetGeneration = require(Parent.DataHydration.FFlagDataHydrationAccountResetGeneration)
local LoadingScreenTelemetry = require(ProgressLoading.LoadingScreenTelemetry)

return function(a1, a2, a3)
    -- Line: 30
    -- upvalues: Signals (val), LoadingScreenTelemetry (val), PlaceDetails (val)
    -- upvalues: FFlagDataHydrationAccountResetGeneration (val)
    -- types: a1: number, a2: number?, a3: table?
    local dataModel = if not a3 then game else if not a3.dataModel then game else a3.dataModel
    local placeDetailsStore = a3

    if placeDetailsStore then
        placeDetailsStore = a3.placeDetailsStore
    end

    local u15 = if not a2 then nil else if not (a2 > 0) then nil else a2
    local GameId = if not (0 < dataModel.GameId) then u15 or 0 else dataModel.GameId
    local v1, u30 = Signals.createSignal(GameId)
    local u35 = 0 < dataModel.GameId
    local v2 = if not (a1 > 0) then math.max(dataModel.PlaceId, 0) else a1
    local u83 = nil
    local u97 = nil
    local u123 = nil
    local u53 = nil
    local u54 = false

    local function resolveUniverseId(a1)
        -- Line: 52
        -- upvalues: u35 (ref), u83 (ref), u15 (val), LoadingScreenTelemetry (upval), u30 (val)
        -- types: a1: number
        if not u35 and not (a1 <= 0) then
            u35 = true

            if u83 then
                u83:Disconnect()

                u83 = nil
            end

            if u15 and a1 ~= u15 then
                LoadingScreenTelemetry.countJoiningUniverseIdHintMismatch()
            end

            u30(a1)
        end
    end

    local function startLookup(a1)
        -- Line: 67
        -- upvalues: u54 (ref), u35 (ref), u123 (ref), placeDetailsStore (val), PlaceDetails (upval), u53 (ref)
        -- upvalues: Signals (upval), FFlagDataHydrationAccountResetGeneration (upval), u83 (ref), u15 (val)
        -- upvalues: LoadingScreenTelemetry (upval), u30 (val)
        -- types: a1: number
        if not u54 and not (a1 <= 0) and not u35 then
            u54 = true
            local u7 = tostring(a1)
            u123 = task.defer(function()
                -- Line: 73
                -- upvalues: u123 (upval), placeDetailsStore (upval), PlaceDetails (upval), u53 (upval), Signals (upval)
                -- upvalues: u35 (upval), FFlagDataHydrationAccountResetGeneration (upval), u7 (val), u83 (upval)
                -- upvalues: u15 (upval), LoadingScreenTelemetry (upval), u30 (upval)
                u123 = nil
                local u5 = placeDetailsStore

                if not u5 then
                    u5 = PlaceDetails.getPlaceDetailsStore(false)
                end

                local getAccountResetGeneration = u5.getAccountResetGeneration
                u53 = Signals.createEffect(function(a1)
                    -- Line: 78
                    -- upvalues: u35 (upval), FFlagDataHydrationAccountResetGeneration (upval)
                    -- upvalues: getAccountResetGeneration (val), u5 (val), u7 (upval), u83 (upval), u15 (upval)
                    -- upvalues: LoadingScreenTelemetry (upval), u30 (upval)
                    if u35 then
                        return
                    end

                    if FFlagDataHydrationAccountResetGeneration and getAccountResetGeneration then
                        getAccountResetGeneration(a1)
                    end

                    local v1 = u5.getAndFetchPlaceDetails(u7).data(a1)
                    local v2 = if not v1 or not v1.universeId then
                        nil
                    else
                        tonumber(v1.universeId)

                    if v2 and not u35 then
                        if v2 <= 0 then
                            return
                        end

                        u35 = true

                        if u83 then
                            u83:Disconnect()

                            u83 = nil
                        end

                        if u15 and v2 ~= u15 then
                            LoadingScreenTelemetry.countJoiningUniverseIdHintMismatch()
                        end

                        u30(v2)
                    end
                end)
            end)
        end
    end

    if dataModel.GameId <= 0 then
        u83 = (dataModel:GetPropertyChangedSignal("GameId")):Connect(function()
            -- Line: 96
            -- upvalues: dataModel (val), u35 (ref), u83 (ref), u15 (val), LoadingScreenTelemetry (upval), u30 (val)
            local GameId = dataModel.GameId

            if not u35 then
                if GameId <= 0 then
                    return
                end

                u35 = true

                if u83 then
                    u83:Disconnect()

                    u83 = nil
                end

                if u15 and GameId ~= u15 then
                    LoadingScreenTelemetry.countJoiningUniverseIdHintMismatch()
                end

                u30(GameId)
            end
        end)
    end

    if v2 <= 0 then
        u97 = (dataModel:GetPropertyChangedSignal("PlaceId")):Connect(function()
            -- Line: 100
            -- upvalues: dataModel (val), u97 (ref), u54 (ref), u35 (ref), u123 (ref), placeDetailsStore (val)
            -- upvalues: PlaceDetails (upval), u53 (ref), Signals (upval)
            -- upvalues: FFlagDataHydrationAccountResetGeneration (upval), u83 (ref), u15 (val)
            -- upvalues: LoadingScreenTelemetry (upval), u30 (val)
            local PlaceId = dataModel.PlaceId

            if PlaceId <= 0 then
                return
            end

            if u97 then
                u97:Disconnect()

                u97 = nil
            end

            if not u54 and not (PlaceId <= 0) then
                if u35 then
                    return
                end

                u54 = true
                local u16 = tostring(PlaceId)
                u123 = task.defer(function()
                    -- Line: 73
                    -- upvalues: u123 (upval), placeDetailsStore (upval), PlaceDetails (upval), u53 (upval)
                    -- upvalues: Signals (upval), u35 (upval), FFlagDataHydrationAccountResetGeneration (upval)
                    -- upvalues: u16 (val), u83 (upval), u15 (upval), LoadingScreenTelemetry (upval), u30 (upval)
                    u123 = nil
                    local u5 = placeDetailsStore

                    if not u5 then
                        u5 = PlaceDetails.getPlaceDetailsStore(false)
                    end

                    local getAccountResetGeneration = u5.getAccountResetGeneration
                    u53 = Signals.createEffect(function(a1)
                        -- Line: 78
                        -- upvalues: u35 (upval), FFlagDataHydrationAccountResetGeneration (upval)
                        -- upvalues: getAccountResetGeneration (val), u5 (val), u16 (upval), u83 (upval), u15 (upval)
                        -- upvalues: LoadingScreenTelemetry (upval), u30 (upval)
                        if u35 then
                            return
                        end

                        if FFlagDataHydrationAccountResetGeneration and getAccountResetGeneration then
                            getAccountResetGeneration(a1)
                        end

                        local v1 = u5.getAndFetchPlaceDetails(u16).data(a1)
                        local v2 = if not v1 or not v1.universeId then
                            nil
                        else
                            tonumber(v1.universeId)

                        if v2 and not u35 then
                            if v2 <= 0 then
                                return
                            end

                            u35 = true

                            if u83 then
                                u83:Disconnect()

                                u83 = nil
                            end

                            if u15 and v2 ~= u15 then
                                LoadingScreenTelemetry.countJoiningUniverseIdHintMismatch()
                            end

                            u30(v2)
                        end
                    end)
                end)
            end
        end)
    end

    if not u54 and not (v2 <= 0) and not u35 then
        u54 = true
        local u107 = tostring(v2)
        u123 = task.defer(function()
            -- Line: 73
            -- upvalues: u123 (ref), placeDetailsStore (val), PlaceDetails (upval), u53 (ref), Signals (upval)
            -- upvalues: u35 (ref), FFlagDataHydrationAccountResetGeneration (upval), u107 (val), u83 (ref), u15 (val)
            -- upvalues: LoadingScreenTelemetry (upval), u30 (val)
            u123 = nil
            local u5 = placeDetailsStore

            if not u5 then
                u5 = PlaceDetails.getPlaceDetailsStore(false)
            end

            local getAccountResetGeneration = u5.getAccountResetGeneration
            u53 = Signals.createEffect(function(a1)
                -- Line: 78
                -- upvalues: u35 (upval), FFlagDataHydrationAccountResetGeneration (upval)
                -- upvalues: getAccountResetGeneration (val), u5 (val), u107 (upval), u83 (upval), u15 (upval)
                -- upvalues: LoadingScreenTelemetry (upval), u30 (upval)
                if u35 then
                    return
                end

                if FFlagDataHydrationAccountResetGeneration and getAccountResetGeneration then
                    getAccountResetGeneration(a1)
                end

                local v1 = u5.getAndFetchPlaceDetails(u107).data(a1)
                local v2 = if not v1 or not v1.universeId then
                    nil
                else
                    tonumber(v1.universeId)

                if v2 and not u35 then
                    if v2 <= 0 then
                        return
                    end

                    u35 = true

                    if u83 then
                        u83:Disconnect()

                        u83 = nil
                    end

                    if u15 and v2 ~= u15 then
                        LoadingScreenTelemetry.countJoiningUniverseIdHintMismatch()
                    end

                    u30(v2)
                end
            end)
        end)
    end

    return {
        getUniverseId = v1,
        destroy = function() -- Line: 122; upvalues: u83 (ref), u97 (ref), u123 (ref), u53 (ref)
            if u83 then
                u83:Disconnect()

                u83 = nil
            end

            if u97 then
                u97:Disconnect()

                u97 = nil
            end

            if u123 then
                task.cancel(u123)

                u123 = nil
            end

            if u53 then
                u53()

                u53 = nil
            end
        end,
    }
end