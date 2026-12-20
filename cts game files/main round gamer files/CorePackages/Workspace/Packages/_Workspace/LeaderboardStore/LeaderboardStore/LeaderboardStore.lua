-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LeaderboardStore.LeaderboardStore.LeaderboardStore
-- Decompile time: 35.32 ms

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local Parent = script.Parent.Parent
local Signals = require(Parent.Signals)
local CoreScriptsRoactCommon = require(Parent.CoreScriptsRoactCommon)
local createSignalMap = CoreScriptsRoactCommon.Utilities.createSignalMap
local sortTableByValue = CoreScriptsRoactCommon.Utilities.sortTableByValue
local createPlayerStore = require(script.Parent.createPlayerStore)
local createTeamStore = require(script.Parent.createTeamStore)

require(script.Parent.LeaderboardStoreTypes)

local u33 = {}
u33.__index = u33

function u33.new(a1, a2)
    -- Line: 46
    -- upvalues: u33 (val), Signals (val), createSignalMap (val), createTeamStore (val)
    -- types: a1: userdata, a2: userdata
    local v1 = setmetatable(
        {_leaderboardConnections = {}},
        u33
    )
    v1._teamStores = {}
    v1._playerStores = {}
    v1._teamsService = a1
    v1._playersService = a2
    local v2, v3 = Signals.createSignal({})
    v1._getServerAddOrder = v2
    v1._setServerAddOrder = v3
    v1._serverAddOrderConnection = {}
    v1._serverInstanceAddedConnection = nil
    v1._serverAddOrderEffectCleanup = nil
    v1._gameStatMetadata = {}
    v1._topGameStatsOrder = createSignalMap()
    v1._topGameStatsOrderSetter = {}
    v1._topGameStatSortOrder = {}
    v1._gameStatsUsage = {}
    v1._virtualTeamList = createSignalMap()
    v1._teamStores.Neutral = createTeamStore("Neutral", a1)
    local Neutral = v1._teamStores.Neutral

    v1._virtualTeamList.setData(
        "Neutral",
        {
            name = Neutral.getName,
            color = Neutral.getColor,
            order = Neutral.getOrder,
            stats = Neutral.getStats,
            players = Neutral.getPlayers,
        },
        false
    )

    v1:_connectPlayers()
    v1:_connectTeams()
    v1:_updateServerAddOrder()

    return v1
end

function u33.destroy(a1) -- Line: 97
    for k, v in pairs(a1._serverAddOrderConnection) do
        if v.Disconnect then
            v:Disconnect()
        end
    end

    a1._serverAddOrderConnection = {}

    if a1._serverAddOrderEffectCleanup then
        a1._serverAddOrderEffectCleanup()
    end

    if a1._serverInstanceAddedConnection then
        a1._serverInstanceAddedConnection:Disconnect()
    end

    a1._serverInstanceAddedConnection = nil

    for k2, i in pairs(a1._leaderboardConnections) do
        if i.Disconnect then
            i:Disconnect()
        end
    end

    a1._leaderboardConnections = {}

    for k3, j in pairs(a1._teamStores) do
        j.destroy()
    end

    a1._teamStores = {}

    for k4, k5 in pairs(a1._playerStores) do
        k5.destroy()
    end

    a1._playerStores = {}
end

function u33.getGameStatsList(a1) -- Line: 132
    return a1._topGameStatsOrder
end

function u33.getTeamList(a1) -- Line: 136
    return a1._virtualTeamList
end

function u33.getTeamPlayerList(a1, a2, a3) -- Line: 140; upvalues: createSignalMap (val)
    local v1 = a1._teamStores[a2]

    if not v1 then
        return createSignalMap()
    end

    return v1.getPlayers
end

function u33.getPlayerEntry(a1, a2, a3) -- Line: 151; types: a1: table, a2: userdata
    local v1 = a1._playerStores[a2]

    if not v1 then
        return nil
    end

    return v1.getPlayerEntry()
end

function u33:_updateTeamStats(a2, a3) -- Line: 162; types: self: table, a3: string
    local v1 = self._teamStores[a2]

    if v1 then
        v1.updateStat(
            a3,
            function(a1, a2, a3) -- Line: 165; upvalues: self (val)
                local v1 = self._playerStores[a1]

                if v1 then
                    return v1.getStatValue(a2, a3)
                end

                return nil
            end
        )
    end
end

function u33:_removeTeamStats(a2, a3) -- Line: 175; types: self: table, a3: string
    local v1 = self._teamStores[a2]

    if v1 then
        v1.removeStat(a3)
    end
end

function u33:_updateAllTeamStats(a2) -- Line: 182; types: self: table, a2: string
    for k, v in pairs(self._teamStores) do
        self:_updateTeamStats(k, a2)
    end
end

function u33._removeAllTeamStats(a1, a2) -- Line: 189; types: a1: table, a2: string
    for k, v in pairs(a1._teamStores) do
        a1:_removeTeamStats(k, a2)
    end
end

function u33:_shouldSortPlayers(a2, a3) -- Line: 196; types: self: table, a3: string?
    if not a3 then
        return true
    end

    if a3 == self._topGameStatSortOrder[1]
        and self._gameStatMetadata[a3]
        and self._gameStatMetadata[a3].isNumber then
        return true
    end

    if self._gameStatMetadata[a3] and self._gameStatMetadata[a3].priority == (1 / 0) then
        return true
    end

    if not self._topGameStatSortOrder[1]
        and self._gameStatMetadata[a3]
        and self._gameStatMetadata[a3].isNumber then
        return true
    end

    return false
end

function u33:_sortPlayers(a2, a3) -- Line: 225; upvalues: sortTableByValue (val); types: self: table, a3: string?
    local v1

    if not self:_shouldSortPlayers(a2, a3) then
        return
    end

    local v2 = self._teamStores[a2]

    if not v2 then
        return
    end

    for i, v in ipairs((sortTableByValue(v2.getPlayers.getAllData(false), self:_compareStatsValue(self._topGameStatSortOrder)))) do
        v1 = self._playerStores[v.key]

        if v1 then
            v1.setOrder(i)
        end
    end
end

function u33._compareStatsValue(a1, a2) -- Line: 258; types: a1: table, a2: table
    return function(a1_2, a2_2) -- Line: 259; upvalues: a2 (val), a1 (val)
        local v1 = a2[1]

        if v1 then
            local v2 = a1._playerStores[a1_2.key]
            local v3 = a1._playerStores[a2_2.key]

            if not v2 then
                return false
            end

            if not v3 then
                return true
            end

            local v4 = v2.getPlayerEntry().stats.getData(v1, false)

            if v4 == nil then
                return false
            end

            local v5 = v3.getPlayerEntry().stats.getData(v1, false)

            if v5 == nil then
                return true
            end

            local v6 = v4(false)
            local v7 = v5(false)

            if (typeof(v6)) == typeof(v7) and v6 ~= v7 then
                return a1:_compareRawStatsValue(v6, v7)
            end
        end

        return (a1_2.key.DisplayName:lower()) < a2_2.key.DisplayName:lower()
    end
end

function u33._compareRawStatsValue(a1, a2, a3) -- Line: 294
    if a2 ~= nil and a3 ~= nil then
        return a3 < a2
    end

    return a3 ~= nil
end

local function isGameStatValidNumber(a1) -- Line: 303
    return a1:IsA("NumberValue")
        or a1:IsA("IntValue") or a1:IsA("DoubleConstrainedValue") or a1:IsA("IntConstrainedValue")
end

local function compareGameStats(a1, a2) -- Line: 310
    if a1.value.priority == nil and a2.value.priority == nil then
        return true
    end

    if a1.value.priority == nil then
        return a2.value.priority < 0
    end

    if a2.value.priority == nil then
        return 0 < a1.value.priority
    end

    return a2.value.priority < a1.value.priority
end

function u33:_updateGameStatsToShow()
    -- Line: 323
    -- upvalues: sortTableByValue (val), compareGameStats (val), Signals (val)
    local key, v1, v2
    local v3 = {}
    local v4 = sortTableByValue(self._gameStatMetadata, compareGameStats)
    self._topGameStatSortOrder = {}
    local v5 = 0
    local v6 = self

    for i, v in ipairs(v4) do
        if v5 >= 4 then
            break
        end

        if v6._gameStatMetadata[v.key].isUsed then
            key = v.key
            v3[key] = i

            if v6._topGameStatsOrder.getData(key, false) ~= nil then
                v6._topGameStatsOrderSetter[key](i)
            else
                v1, v2 = Signals.createSignal(i)
                v6._topGameStatsOrder.setData(
                    key,
                    {order = v1},
                    false
                )

                v6._topGameStatsOrderSetter[key] = v2
            end

            table.insert(v6._topGameStatSortOrder, key)

            v5 = v5 + 1
        end
    end

    for k, i2 in pairs(v6._topGameStatsOrder.getAllData(false)) do
        if not v3[k] then
            v6._topGameStatsOrder.removeData(k, false)

            v6._topGameStatsOrderSetter[k] = nil
        end
    end
end

function u33:_updateGameStatOrder(a2, a3) -- Line: 370; types: self: table, a3: number?
    local v1 = self._gameStatMetadata[a2.Name]
    local v2 = a3 or 0

    if v1 then
        local v3

        if a3 ~= nil then
            v3 = self._gameStatMetadata[a2.Name]
            v3.hasPriority = true
        else
            v3 = self._gameStatMetadata[a2.Name]
            v3.hasPriority = false
        end
    end

    if v1.priority ~= v2 then
        self._gameStatMetadata[a2.Name].priority = v2
        self:_updateGameStatsToShow()
    end
end

function u33:_updateServerAddOrder() -- Line: 387; upvalues: RobloxReplicatedStorage (val), Signals (val)
    local u9 = RobloxReplicatedStorage:GetAttribute("LeaderstatsOrder") or {}
    ;(RobloxReplicatedStorage:GetAttributeChangedSignal("LeaderstatsOrder")):Connect(function()
        -- Line: 393
        -- upvalues: u9 (ref), RobloxReplicatedStorage (upval), self (val)
        u9 = RobloxReplicatedStorage:GetAttribute("LeaderstatsOrder") or {}
        self._setServerAddOrder(u9)
    end)

    local HttpService = game:GetService("HttpService")

    local function decodeJSON(a1) -- Line: 402; upvalues: HttpService (val); types: a1: string
        return HttpService:JSONDecode(a1)
    end

    local function decodeAddOrder(a1) -- Line: 406; upvalues: decodeJSON (val); types: a1: string
        local success, err = pcall(decodeJSON, a1)
        return success and err or {}
    end

    self._serverInstanceAddedConnection = nil

    local function childAdded(a1) -- Line: 413; upvalues: self (val), u9 (ref), decodeJSON (val)
        if a1.Name ~= "LeaderstatsOrder" then
            return
        end

        if self._serverInstanceAddedConnection then
            self._serverInstanceAddedConnection:Disconnect()
        end

        local success, err = pcall(decodeJSON, a1.Value)
        u9 = success and err or {}
        self._serverAddOrderConnection[a1] = (a1.Changed:Connect(function(a1)
            -- Line: 421
            -- upvalues: u9 (upval), decodeJSON (upval), self (upval)
            local success, err = pcall(decodeJSON, a1)
            u9 = success and err or {}

            self._setServerAddOrder(u9)
        end))
    end

    self._serverInstanceAddedConnection = RobloxReplicatedStorage.ChildAdded:Connect(childAdded)

    for i, v in ipairs(RobloxReplicatedStorage:GetChildren()) do
        childAdded(v)
    end

    self._serverAddOrderEffectCleanup = Signals.createEffect(function(a1) -- Line: 434; upvalues: self (val)
        local v1
        local v2 = false

        for k, v in pairs((self._getServerAddOrder(a1))) do
            if self._gameStatMetadata[k] and self._gameStatMetadata[k].hasPriority ~= true then
                v1 = self._gameStatMetadata[k]
                v1.priority = v * -1
                v2 = true
            end
        end

        if v2 then
            self:_updateGameStatsToShow()
        end
    end)
end

function u33:_updateGameStatPriority(a2) -- Line: 451
    local Value = nil
    local Priority = a2:FindFirstChild("Priority")

    if Priority then
        if Priority:IsA("IntValue") or Priority:IsA("NumberValue") then
            Value = Priority.Value
        end
    end

    local IsPrimary = a2:FindFirstChild("IsPrimary")

    if IsPrimary then
        if not IsPrimary:IsA("BoolValue") or IsPrimary.Value then
            Value = (1 / 0)
        end
    end

    self:_updateGameStatOrder(a2, Value)
end

function u33:_addGameStat(a2) -- Line: 471
    if self._gameStatMetadata[a2.Name] == nil then
        self._gameStatMetadata[a2.Name] = {}
    end

    local v1 = self._gameStatMetadata[a2.Name]
    local v2 = a2:IsA("NumberValue")
        or a2:IsA("IntValue") or a2:IsA("DoubleConstrainedValue") or a2:IsA("IntConstrainedValue")
    v1.isNumber = v2

    self:_updateGameStatPriority(a2)

    if not self._gameStatMetadata[a2.Name].isUsed then
        v1 = self._gameStatMetadata[a2.Name]
        v1.isUsed = true

        self:_updateGameStatsToShow()
    end

    local _gameStatsUsage = self._gameStatsUsage
    local Name = a2.Name
    _gameStatsUsage[Name] = if not self._gameStatsUsage[a2.Name] then
        1
    else
        self._gameStatsUsage[a2.Name] + 1

    self:_updateAllTeamStats(a2.Name)
end

function u33:_removeGameStat(a2) -- Line: 490
    local _gameStatsUsage = self._gameStatsUsage
    local Name = a2.Name
    _gameStatsUsage[Name] = if not self._gameStatsUsage[a2.Name] then
        0
    else
        self._gameStatsUsage[a2.Name] - 1

    if not (self._gameStatsUsage[a2.Name] <= 0) then
        self:_updateGameStatPriority(a2)
        return
    end

    self._gameStatsUsage[a2.Name] = nil
    self._topGameStatsOrder.removeData(a2.Name, false)

    self._topGameStatsOrderSetter[a2.Name] = nil
    self._gameStatMetadata[a2.Name] = nil

    self:_updateGameStatsToShow()
    self:_updateAllTeamStats(a2.Name)
end

function u33:_checkGameStatsExist() -- Line: 510
    local leaderstats
    local v1 = {}

    for i, j in self._gameStatMetadata do
        v1[i] = false
    end

    local v2 = nil
    local v3 = nil
    local v4 = self

    for k, n in self._playerStores, v2, v3 do
        leaderstats = k:FindFirstChild("leaderstats")

        if leaderstats then
            for m, i5 in v1 do
                if leaderstats:FindFirstChild(m) then
                    v1[m] = true
                end
            end
        end
    end

    for i6, i7 in v1 do
        if not i7 then
            v4._gameStatsUsage[i6] = nil
            v4._topGameStatsOrder.removeData(i6, false)

            v4._topGameStatsOrderSetter[i6] = nil
            v4._gameStatMetadata[i6] = nil

            v4:_updateGameStatsToShow()
            v4:_updateAllTeamStats(i6)
        end
    end
end

function u33._createPlayerStore(a1, a2)
    -- Line: 539
    -- upvalues: createPlayerStore (val)
    -- types: a1: table, a2: userdata
    return createPlayerStore(
        a2,
        function(a1_2) -- Line: 540; upvalues: a1 (val)
            a1:_addGameStat(a1_2)
        end,
        function(a1_2) -- Line: 542; upvalues: a1 (val)
            a1:_removeGameStat(a1_2)
        end,
        function(a1_2, a2) -- Line: 544; upvalues: a1 (val)
            a1:_updateTeamStats(a1_2, a2)
        end,
        function(a1_2, a2) -- Line: 546; upvalues: a1 (val)
            a1:_sortPlayers(a1_2, a2)
        end,
        function() -- Line: 548; upvalues: a1 (val)
            a1:_checkGameStatsExist()
        end
    )
end

function u33:_createTeamStore(a2) -- Line: 553; upvalues: createTeamStore (val)
    return createTeamStore(a2, self._teamsService)
end

function u33:_getOrCreateTeamStore(a2) -- Line: 557
    local v1 = self._teamStores[a2]

    if not v1 then
        v1 = self:_createTeamStore(a2)
        self._teamStores[a2] = v1

        if a2 ~= "Neutral" then
            self._virtualTeamList.setData(
                a2,
                {
                    name = v1.getName,
                    color = v1.getColor,
                    order = v1.getOrder,
                    stats = v1.getStats,
                    players = v1.getPlayers,
                },
                false
            )
        end
    end

    return v1
end

function u33:_addPlayerStore(a2) -- Line: 577; types: self: table, a2: userdata
    local Team

    if self._playerStores[a2] then
        return
    end

    self:_getOrCreateTeamStore(if not a2.Team then "Neutral" else a2.Team).addPlayer(a2)

    local v1 = self:_createPlayerStore(a2)
    self._playerStores[a2] = v1

    self:_connectPlayerTeamChange(a2)
    self:_sortPlayers(Team)
end

function u33:_removePlayerStore(a2) -- Line: 598; types: self: table, a2: userdata
    local v1 = self._playerStores[a2]

    if not v1 then
        return
    end

    local v2 = v1.getTeam()
    local v3 = self._teamStores[v2]

    if v3 then
        v3.removePlayer(a2)
    end

    local v4 = "PlayerTeamChanged_" .. a2.Name
    local v5 = self._leaderboardConnections[v4]

    if v5 and v5.Disconnect then
        v5:Disconnect()

        self._leaderboardConnections[v4] = nil
    end

    v1.destroy()

    self._playerStores[a2] = nil
    self:_sortPlayers(v2)
end

function u33:_connectPlayerTeamChange(a2) -- Line: 627; types: self: table, a2: userdata
    local v1 = a2.Changed:Connect(function(a1) -- Line: 628; upvalues: self (val), a2 (val); types: a1: string
        if a1 == "Team" then
            local v1 = self._playerStores[a2]

            if not v1 then
                return
            end

            local v2 = v1.getTeam()
            local Team = if not a2.Team then "Neutral" else a2.Team
            local v3 = self._teamStores[v2]

            if v3 then
                v3.removePlayer(a2)
            end

            self:_getOrCreateTeamStore(Team).addPlayer(a2)
            v1.setTeam(Team)
            self:_sortPlayers(v2)
            self:_sortPlayers(Team)
        end
    end)
    self._leaderboardConnections["PlayerTeamChanged_" .. a2.Name] = v1
end

function u33:_addTeamStore(a2) -- Line: 660; types: self: table, a2: userdata
    if self._teamStores[a2] then
        return
    end

    local v1 = self:_createTeamStore(a2)
    self._teamStores[a2] = v1

    self._virtualTeamList.setData(
        a2,
        {
            name = v1.getName,
            color = v1.getColor,
            order = v1.getOrder,
            stats = v1.getStats,
            players = v1.getPlayers,
        },
        false
    )
end

function u33:_removeTeamStore(a2) -- Line: 678; types: self: table, a2: userdata
    local v1
    local v2 = self._teamStores[a2]

    if not v2 then
        return
    end

    local v3 = self:_getOrCreateTeamStore("Neutral")

    for k, v in pairs((v2.getPlayers.getAllData(false))) do
        v2.removePlayer(k)
        v3.addPlayer(k)

        v1 = self._playerStores[k]

        if v1 then
            v1.setTeam("Neutral")
        end
    end

    v2.destroy()

    self._teamStores[a2] = nil
    self._virtualTeamList.removeData(a2, false)
end

function u33:_connectTeams() -- Line: 710
    local v1 = self._teamsService.ChildAdded:Connect(function(a1)
        -- Line: 711
        -- upvalues: self (val)
        -- types: a1: userdata
        if a1:IsA("Team") then
            self:_addTeamStore(a1)
        end
    end)
    self._leaderboardConnections.TeamAdded = v1
    local v2 = self._teamsService.ChildRemoved:Connect(function(a1)
        -- Line: 718
        -- upvalues: self (val)
        -- types: a1: userdata
        if a1:IsA("Team") then
            self:_removeTeamStore(a1)
        end
    end)
    self._leaderboardConnections.TeamRemoved = v2

    for k, v in pairs(self._teamsService:GetTeams()) do
        self:_addTeamStore(v)
    end
end

function u33:_connectPlayers() -- Line: 733
    local v1 = self._playersService.PlayerAdded:Connect(function(a1)
        -- Line: 734
        -- upvalues: self (val)
        -- types: a1: userdata
        self:_addPlayerStore(a1)
    end)
    self._leaderboardConnections.PlayerAdded = v1
    local v2 = self._playersService.PlayerRemoving:Connect(function(a1)
        -- Line: 739
        -- upvalues: self (val)
        -- types: a1: userdata
        self:_removePlayerStore(a1)
    end)
    self._leaderboardConnections.PlayerRemoving = v2

    for k, v in pairs(self._playersService:GetPlayers()) do
        self:_addPlayerStore(v)
    end
end

return u33