-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SwitchServer.SwitchServer.RecentServerHistory
-- Decompile time: 9.05 ms

local v1
local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local SwitchServer = script:FindFirstAncestor("SwitchServer")
local FFlagUseMultipleServerIdsForSwitchServer = require(SwitchServer.Flags.FFlagUseMultipleServerIdsForSwitchServer)
local FIntSwitchServerMaxRecentServers = require(SwitchServer.Flags.FIntSwitchServerMaxRecentServers)
local FIntSwitchServerRecentServerWindowSeconds = require(SwitchServer.Flags.FIntSwitchServerRecentServerWindowSeconds)
local u27 = {}
u27.__index = u27

local function isFresh(a1, a2)
    -- Line: 50
    -- upvalues: FIntSwitchServerRecentServerWindowSeconds (val)
    -- types: a1: table, a2: number
    return a2 - a1.joinedAt <= FIntSwitchServerRecentServerWindowSeconds
end

function u27.new(a1)
    -- Line: 54
    -- upvalues: u27 (val), MemStorageService (val), HttpService (val)
    -- types: a1: string?
    local u1 = {_connections = {}, _historyKey = "", _history = {}}

    if a1 ~= nil and a1 ~= "" then
        u1._historyKey = a1
        local u8 = setmetatable(u1, u27)

        local function initHistory()
            -- Line: 67
            -- upvalues: MemStorageService (upval), u1 (val), HttpService (upval), u8 (val)
            local Item = MemStorageService:GetItem(u1._historyKey)

            if Item and Item ~= "" then
                local v1 = HttpService:JSONDecode(Item)

                if typeof(v1) == "table" then
                    u1._history = v1
                end
            end

            u8:recordServer(tostring(game.PlaceId), (tostring(game.JobId)))
            u8:writeHistory()
        end

        if game:IsLoaded() then
            initHistory()
            return u8
        end

        table.insert(
            u1._connections,
            (game.Loaded:Connect(function() -- Line: 86; upvalues: initHistory (val)
                initHistory()
            end))
        )

        return u8
    end

    return (setmetatable(u1, u27))
end

function u27:recordServer(a2, a3)
    -- Line: 95
    -- upvalues: FIntSwitchServerMaxRecentServers (val), FIntSwitchServerRecentServerWindowSeconds (val)
    -- types: self: table, a2: string, a3: string
    local v1 = os.time()
    local v2 = {}
    local v3 = {serverId = a3, joinedAt = v1}

    if self._history.placeId ~= a2 then
        self._history = {placeId = a2, serverEntries = {v3}}
        return
    end

    table.insert(v2, v3)

    local v4 = nil
    local v5 = nil

    for i, j in self._history.serverEntries, v4, v5 do
        if FIntSwitchServerMaxRecentServers <= #v2 then
            break
        end

        if v1 - j.joinedAt <= FIntSwitchServerRecentServerWindowSeconds then
            table.insert(v2, j)
        end
    end

    v6._history.serverEntries = v2
end

function u27.getRecentServerIds(a1) -- Line: 120; upvalues: FIntSwitchServerRecentServerWindowSeconds (val)
    local v1 = os.time()
    local v2 = {}

    if a1._history.serverEntries then
        local v3 = nil
        local v4 = nil

        for i, j in a1._history.serverEntries, v3, v4 do
            if v1 - j.joinedAt <= FIntSwitchServerRecentServerWindowSeconds then
                table.insert(v2, j.serverId)
            end
        end
    end

    local v5 = tostring(game.JobId)

    if v5 ~= "" and table.find(v2, v5) == nil then
        table.insert(v2, 1, v5)
    end

    return v2
end

function u27:writeHistory() -- Line: 140; upvalues: MemStorageService (val), HttpService (val)
    if self._historyKey == "" then
        return
    end

    MemStorageService:SetItem(self._historyKey, (HttpService:JSONEncode(self._history)))
end

function u27.disconnect(a1) -- Line: 147
    for i, j in a1._connections do
        j:Disconnect()
    end

    a1._connections = {}
end

if FFlagUseMultipleServerIdsForSwitchServer then
    u27.default = u27.new("RecentServerHistory")
    return u27
end

u27.default = u27.new("")

return u27