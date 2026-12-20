-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Traversal.LocalTraversalHistory
-- Decompile time: 8.70 ms

local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local EngineFeature = game:GetEngineFeature("UseTeleportedPlacesBackHistory2")
local Parent = script:FindFirstAncestor("CoreScriptsRoactCommon").Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local Flags = require(script.Parent.Flags)
local FFlagUseLocalTraversalHistory = Flags.FFlagUseLocalTraversalHistory
local FFlagUseTeleportTraversalHistory = Flags.FFlagUseTeleportTraversalHistory
local u44 = {}
u44.__index = u44

function u44.new(a1)
    -- Line: 51
    -- upvalues: Signals (val), u44 (val), MemStorageService (val), HttpService (val)
    -- types: a1: string?
    local u1 = {_connections = {}, _historyKey = "", _history = {}}
    local v1, v2 = Signals.createSignal({})
    u1._historySignal = v1
    u1._setHistorySignal = v2

    if a1 ~= nil and a1 ~= "" then
        local function initLocalHistory()
            -- Line: 62
            -- upvalues: u1 (val), a1 (val), MemStorageService (upval), HttpService (upval)
            u1._historyKey = "TraversalHistory" .. a1
            local Item = MemStorageService:GetItem(u1._historyKey)

            if Item and Item ~= "" then
                local v1 = HttpService:JSONDecode(Item)

                if typeof(v1) == "table" then
                    u1._history = v1
                end
            end

            table.insert(
                u1._history,
                1,
                {
                    universeId = tostring(game.GameId),
                    placeId = tostring(game.PlaceId),
                }
            )

            MemStorageService:SetItem(u1._historyKey, (HttpService:JSONEncode(u1._history)))
            u1._setHistorySignal(u1._history)
        end

        table.insert(
            u1._connections,
            (game.Loaded:Connect(function() -- Line: 82; upvalues: initLocalHistory (val)
                initLocalHistory()
            end))
        )

        return (setmetatable(u1, u44))
    end

    return (setmetatable(u1, u44))
end

function u44.addHistoryEntry(a1, a2) -- Line: 90; types: a1: table, a2: table
    table.insert(a1._history, 1, a2)
    a1._setHistorySignal(a1._history)
end

function u44.addHistoryEntries(a1, a2) -- Line: 95; upvalues: Cryo (val); types: a1: table, a2: table
    a1._history = Cryo.List.join(a2, a1._history)
    a1._setHistorySignal(a1._history)
end

local function getNMostRecent(a1, a2) -- Line: 101; types: a1: table, a2: number?
    if a2 == nil then
        return a1
    end

    local v1 = {}

    for i = 1, a2 do
        table.insert(v1, a1[i])
    end

    return v1
end

function u44.getHistory(a1, a2) -- Line: 112; types: a1: table, a2: number?
    local _history = a1._history

    if a2 == nil then
        return _history
    end

    local v1 = {}

    for i = 1, a2 do
        table.insert(v1, _history[i])
    end

    return v1
end

function u44.getUniverseHistorySignal(a1, a2) -- Line: 115; upvalues: Signals (val); types: a1: table, a2: number?
    return Signals.createComputed(function(a1_2) -- Line: 116; upvalues: a1 (val), a2 (val)
        local v1
        local v2 = a1._historySignal(a1_2)

        if a2 ~= nil then
            local v3 = {}

            for i = 1, a2 do
                table.insert(v3, v2[i])
            end

            v1 = v3
        else
            v1 = v2
        end

        local v4 = {}

        for j, k in v1 do
            table.insert(v4, k.universeId)
        end

        return v4
    end)
end

function u44.getUniverseHistory(a1, a2)
    -- Line: 127
    -- upvalues: FFlagUseTeleportTraversalHistory (val), EngineFeature (val), TeleportService (val), Cryo (val)
    -- types: a1: table, a2: number?
    local v1, v2
    local v3 = {}

    if FFlagUseTeleportTraversalHistory and EngineFeature then
        v1 = Cryo.List.map(TeleportService:TeleportedUniversesBackHistory(), tostring)

        if a2 == nil then
            return v1
        end

        v2 = {}

        for i = 1, a2 do
            table.insert(v2, v1[i])
        end

        return v2
    end

    local _history = a1._history

    if a2 ~= nil then
        v2 = {}

        for j = 1, a2 do
            table.insert(v2, _history[j])
        end

        v1 = v2
    else
        v1 = _history
    end

    for k, n in v1 do
        table.insert(v3, n.universeId)
    end

    return v3
end

function u44.writeHistory(a1) -- Line: 143; upvalues: MemStorageService (val), HttpService (val)
    MemStorageService:SetItem(a1._historyKey, (HttpService:JSONEncode(a1._history)))
end

function u44.disconnect(a1) -- Line: 147
    for i, j in a1._connections do
        j:Disconnect()
    end

    a1._connections = {}
end

local function getDefaultId() -- Line: 154; upvalues: Players (val)
    local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil

    if UserId ~= nil and not (UserId <= 0) then
        return (tostring(UserId))
    end

    return "Local"
end

if not FFlagUseLocalTraversalHistory and not FFlagUseTeleportTraversalHistory then
    u44.default = u44.new("")
    return u44
end

local new = u44.new
local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil
u44.default = new(if UserId == nil then "Local" else if not (UserId <= 0) then tostring(UserId) else "Local")

return u44