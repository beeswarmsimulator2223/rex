-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Service.LocalStore
-- Decompile time: 9.95 ms

local deepCopy
local ChromeShared = script:FindFirstAncestor("ChromeShared")
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Constants = require(ChromeShared.Unibar.Constants)
local EngineFeature = game:GetEngineFeature("InGameMenuStateStorageKey")
local u29 = nil
local u30 = false
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local u49 = "player_" .. tostring(if not LocalPlayer then 0 else LocalPlayer.UserId)

local function initStore() -- Line: 25; upvalues: u29 (ref), u49 (val)
    if u29.LocalPlayer == nil then
        u29.LocalPlayer = {}
    end

    if u29.LocalPlayer[u49] == nil then
        u29.LocalPlayer[u49] = {}
    end

    if u29.AnyPlayer == nil then
        u29.AnyPlayer = {}
    end
end

local function localPlayerSelector(a1) -- Line: 37; upvalues: u49 (val)
    if a1 and a1.LocalPlayer and a1.LocalPlayer[u49] then
        return a1.LocalPlayer[u49]
    end

    return a1
end

local function anyPlayerSelector(a1) -- Line: 44
    if a1 and a1.AnyPlayer then
        return a1.AnyPlayer
    end

    return a1
end

local function loadStore()
    -- Line: 51
    -- upvalues: EngineFeature (val), AppStorageService (val), u30 (ref), HttpService (val), u29 (ref), initStore (val)
    if not EngineFeature then
        return
    end

    local success, err = pcall(function() -- Line: 55; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("InGameMenuState")
    end)

    if success then
        u30 = true

        if not (#err > 0) then
            u29 = {}
        else
            local success_2, err_2 = pcall(function() -- Line: 61; upvalues: HttpService (upval), err (val)
                return HttpService:JSONDecode(err)
            end)
            u29 = if not success_2 then {} else err_2
        end

        initStore()
    end
end

local function saveStore()
    -- Line: 76
    -- upvalues: EngineFeature (val), u30 (ref), HttpService (val), u29 (ref), AppStorageService (val)
    if not EngineFeature then
        return
    end

    if u30 then
        local success, err = pcall(function() -- Line: 81; upvalues: HttpService (upval), u29 (upval)
            return HttpService:JSONEncode(u29)
        end)

        if not success then
            error("Failed to encode JSON", 0)
        else
            local success_2, err_2 = pcall(function() -- Line: 85; upvalues: AppStorageService (upval), err (val)
                AppStorageService:SetItem("InGameMenuState", err)
                AppStorageService:Flush()
            end)

            if not success_2 then
                print(err_2)
                error("Failed to write JSON to AppStorageService", 0)
            end
        end
    end
end

function deepCopy(a1) -- Line: 99; upvalues: deepCopy (val)
    if type(a1) ~= "table" then
        return a1
    end

    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = (deepCopy(v))
    end

    return v1
end

local function store(a1, a2, a3)
    -- Line: 111
    -- upvalues: u30 (ref), loadStore (val), u29 (ref), deepCopy (val), saveStore (val)
    -- types: a1: string
    if not u30 then
        loadStore()
    end

    if u30 then
        local v1 = a3 and a3(u29) or u29
        local v2 = v1[a1]
        v1[a1] = (deepCopy(a2))

        if v2 ~= v1[a1] then
            saveStore()
        end
    end
end

local function load(a1, a2)
    -- Line: 125
    -- upvalues: u30 (ref), loadStore (val), u29 (ref), deepCopy (val)
    -- types: a1: string
    if not u30 then
        loadStore()
    end

    if u30 then
        local v1 = a2 and a2(u29) or u29

        if v1 then
            return (deepCopy(v1[a1]))
        end
    end

    return nil
end

return {
    isEnabled = function() -- Line: 166; upvalues: EngineFeature (val)
        return EngineFeature
    end,
    storeForLocalPlayer = function(a1, a2)
        -- Line: 169
        -- upvalues: localPlayerSelector (val), u30 (ref), loadStore (val), u29 (ref), u49 (val), deepCopy (val)
        -- upvalues: saveStore (val)
        if not u30 then
            loadStore()
        end

        if u30 then
            local v1, v2

            if not localPlayerSelector then
                v1 = u29
            else
                v2 = u29
                v1 = (if not v2 then
                    v2
                else
                    if not v2.LocalPlayer then
                        v2
                    else
                        if not v2.LocalPlayer[u49] then v2 else v2.LocalPlayer[u49])
                    or u29
            end

            v2 = v1[a1]
            v1[a1] = (deepCopy(a2))

            if v2 ~= v1[a1] then
                saveStore()
            end
        end
    end,
    loadForLocalPlayer = function(a1)
        -- Line: 172
        -- upvalues: localPlayerSelector (val), u30 (ref), loadStore (val), u29 (ref), u49 (val), deepCopy (val)
        if not u30 then
            loadStore()
        end

        if u30 then
            local v1

            if not localPlayerSelector then
                v1 = u29
            else
                local v2 = u29
                v1 = (if not v2 then
                    v2
                else
                    if not v2.LocalPlayer then
                        v2
                    else
                        if not v2.LocalPlayer[u49] then v2 else v2.LocalPlayer[u49])
                    or u29
            end

            if v1 then
                return (deepCopy(v1[a1]))
            end
        end

        return nil
    end,
    storeForAnyPlayer = function(a1, a2)
        -- Line: 176
        -- upvalues: anyPlayerSelector (val), u30 (ref), loadStore (val), u29 (ref), deepCopy (val), saveStore (val)
        if not u30 then
            loadStore()
        end

        if u30 then
            local AnyPlayer, v1

            if not anyPlayerSelector then
                AnyPlayer = u29
            else
                v1 = u29
                AnyPlayer = (if not v1 then
                    v1
                else
                    if not v1.AnyPlayer then v1 else v1.AnyPlayer)
                    or u29
            end

            v1 = AnyPlayer[a1]
            AnyPlayer[a1] = (deepCopy(a2))

            if v1 ~= AnyPlayer[a1] then
                saveStore()
            end
        end
    end,
    loadForAnyPlayer = function(a1)
        -- Line: 179
        -- upvalues: anyPlayerSelector (val), u30 (ref), loadStore (val), u29 (ref), deepCopy (val)
        if not u30 then
            loadStore()
        end

        if u30 then
            local AnyPlayer

            if not anyPlayerSelector then
                AnyPlayer = u29
            else
                local v1 = u29
                AnyPlayer = (if not v1 then
                    v1
                else
                    if not v1.AnyPlayer then v1 else v1.AnyPlayer)
                    or u29
            end

            if AnyPlayer then
                return (deepCopy(AnyPlayer[a1]))
            end
        end

        return nil
    end,
    clearCache = function() -- Line: 183; upvalues: u30 (ref), u29 (ref)
        u30 = false
        u29 = nil
    end,
    getValue = function(a1)
        -- Line: 138
        -- upvalues: localPlayerSelector (val), u30 (ref), loadStore (val), u29 (ref), u49 (val), deepCopy (val)
        -- types: a1: string
        if not u30 then
            loadStore()
        end

        if u30 then
            local v1

            if not localPlayerSelector then
                v1 = u29
            else
                local v2 = u29
                v1 = (if not v2 then
                    v2
                else
                    if not v2.LocalPlayer then
                        v2
                    else
                        if not v2.LocalPlayer[u49] then v2 else v2.LocalPlayer[u49])
                    or u29
            end

            if v1 then
                return (deepCopy(v1[a1]))
            end
        end

        return nil
    end,
    getUniversesExposedTo = function(a1)
        -- Line: 143
        -- upvalues: localPlayerSelector (val), u30 (ref), loadStore (val), u29 (ref), u49 (val), deepCopy (val)
        -- types: a1: string
        local v1

        if not u30 then
            loadStore()
        end

        if not u30 then
            v1 = nil
        else
            local v2

            if not localPlayerSelector then
                v2 = u29
            else
                local v3 = u29
                v2 = (if not v3 then
                    v3
                else
                    if not v3.LocalPlayer then
                        v3
                    else
                        if not v3.LocalPlayer[u49] then v3 else v3.LocalPlayer[u49])
                    or u29
            end

            v1 = if not v2 then nil else deepCopy(v2[a1])
        end

        if not v1 then
            return {}
        end

        return v1
    end,
    getNumUniversesExposedTo = function(a1)
        -- Line: 160
        -- upvalues: localPlayerSelector (val), u30 (ref), loadStore (val), u29 (ref), u49 (val), deepCopy (val)
        local v1

        if not u30 then
            loadStore()
        end

        if not u30 then
            v1 = nil
        else
            local v2

            if not localPlayerSelector then
                v2 = u29
            else
                local v3 = u29
                v2 = (if not v3 then
                    v3
                else
                    if not v3.LocalPlayer then
                        v3
                    else
                        if not v3.LocalPlayer[u49] then v3 else v3.LocalPlayer[u49])
                    or u29
            end

            v1 = if not v2 then nil else deepCopy(v2[a1])
        end

        return #(if v1 then v1 else {})
    end,
    addUniverseToExposureList = function(a1, a2)
        -- Line: 151
        -- upvalues: localPlayerSelector (val), u30 (ref), loadStore (val), u29 (ref), u49 (val), deepCopy (val)
        -- upvalues: Constants (val), saveStore (val)
        -- types: a1: string, a2: number
        local v1, v2

        if not u30 then
            loadStore()
        end

        if not u30 then
            v1 = nil
        else
            if not localPlayerSelector then
                v2 = u29
            else
                local v3 = u29
                v2 = (if not v3 then
                    v3
                else
                    if not v3.LocalPlayer then
                        v3
                    else
                        if not v3.LocalPlayer[u49] then v3 else v3.LocalPlayer[u49])
                    or u29
            end

            v1 = if not v2 then nil else deepCopy(v2[a1])
        end

        local v4 = if v1 then v1 else {}

        if not table.find(v4, a2) and #v4 < Constants.MAX_NUM_UNIVERSES_SHOWN then
            table.insert(v4, a2)

            if not u30 then
                loadStore()
            end

            if u30 then
                local v5

                if not localPlayerSelector then
                    v5 = u29
                else
                    v2 = u29
                    v5 = (if not v2 then
                        v2
                    else
                        if not v2.LocalPlayer then
                            v2
                        else
                            if not v2.LocalPlayer[u49] then v2 else v2.LocalPlayer[u49])
                        or u29
                end

                v2 = v5[a1]
                v5[a1] = (deepCopy(v4))

                if v2 ~= v5[a1] then
                    saveStore()
                end
            end
        end
    end,
}