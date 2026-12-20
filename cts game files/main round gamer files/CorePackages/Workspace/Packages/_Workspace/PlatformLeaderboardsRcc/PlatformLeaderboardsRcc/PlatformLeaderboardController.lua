-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlatformLeaderboardsRcc.PlatformLeaderboardsRcc.PlatformLeaderboardController
-- Decompile time: 16.36 ms

local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local PlatformLeaderboardTypes = require(Parent.PlatformLeaderboardTypes)
local PlatformLeaderboardCache = require(Parent.PlatformLeaderboardCache)

require(Parent.PlatformLeaderboardConfigService)

local SharedFlags = require(Parent_2.SharedFlags)
local EventType = PlatformLeaderboardTypes.EventType
local LeaderboardType = PlatformLeaderboardTypes.LeaderboardType
local RemoteEventName = PlatformLeaderboardTypes.RemoteEventName
local u33 = game:DefineFastInt("PlatformLeaderboardTabEventRateLimit", 20)
local u39 = game:DefineFastInt("PlatformLeaderboardTabEventRateWindowSeconds", 10)
local FFlagPlatformLeaderboardDebugLogging = SharedFlags.FFlagPlatformLeaderboardDebugLogging
local u41 = {}
u41.__index = u41

function u41.new(a1, a2) -- Line: 51; upvalues: u41 (val)
    return (setmetatable(
        {
            _configService = a1,
            _fetcher = a2,
            _conns = {},
            _playerTabs = {},
            _rateLimits = {},
        },
        u41
    ))
end

function u41:_onConfigChanged(a2, a3) -- Line: 66; upvalues: EventType (val)
    self:_pushToAll({type = EventType.ConfigUpdate, config = a3})

    if not a3 then
        if self._cache then
            self._cache:teardown()

            self._cache = nil
        end

        table.clear(self._playerTabs)

        return
    end

    if not self._cache then
        self:_initializeCache(a3)
        return
    end

    if a2 then
        self._cache:forceRefresh(a3, not (a2.leaderboardId == a3.leaderboardId))
    end
end

function u41:_initializeCache(a2)
    -- Line: 86
    -- upvalues: PlatformLeaderboardCache (val), EventType (val), Players (val)
    self._cache = PlatformLeaderboardCache.new(self._fetcher, a2)
    local _cache = self._cache

    table.insert(
        self._conns,
        (_cache:onGlobalUpdated(function(a1, a2) -- Line: 92; upvalues: self (val), EventType (upval)
            self:_pushToGlobalViewers({type = EventType.GlobalLeaderboardData, data = a1})

            if a2 then
                self._configService:updateConfig(a2)
            end
        end))
    )

    table.insert(
        self._conns,
        (_cache:onFriendsUpdated(function(a1, a2, a3)
            -- Line: 102
            -- upvalues: Players (upval), self (val), EventType (upval)
            -- types: a1: number
            local PlayerByUserId = Players:GetPlayerByUserId(a1)

            if PlayerByUserId then
                self:_pushToPlayer(
                    PlayerByUserId,
                    {type = EventType.FriendsLeaderboardData, userId = a1, data = a2}
                )
            end

            if a3 then
                self._configService:updateConfig(a3)
            end
        end))
    )

    table.insert(
        self._conns,
        (_cache:onUserScoreUpdated(function(a1, a2)
            -- Line: 118
            -- upvalues: Players (upval), self (val), EventType (upval)
            -- types: a1: number
            local PlayerByUserId = Players:GetPlayerByUserId(a1)

            if PlayerByUserId then
                self:_pushToPlayer(
                    PlayerByUserId,
                    {type = EventType.UserScore, userId = a1, entry = a2}
                )
            end
        end))
    )
end

function u41.initialize(a1)
    -- Line: 127
    -- upvalues: RemoteEventName (val), RobloxReplicatedStorage (val), EventType (val), Players (val)
    a1._pushEvent = Instance.new("RemoteEvent")
    a1._pushEvent.Name = RemoteEventName.Push
    a1._pushEvent.Parent = RobloxReplicatedStorage
    local RemoteEvent = Instance.new("RemoteEvent")
    RemoteEvent.Name = RemoteEventName.TabOpened
    RemoteEvent.Parent = RobloxReplicatedStorage
    local RemoteEvent_2 = Instance.new("RemoteEvent")
    RemoteEvent_2.Name = RemoteEventName.TabClosed
    RemoteEvent_2.Parent = RobloxReplicatedStorage

    a1._pushEvent.OnServerEvent:Connect(function() -- Line: 143
    end)

    local v1 = a1._configService:getConfig()

    if v1 then
        a1:_initializeCache(v1)
    end

    table.insert(
        a1._conns,
        (a1._configService:onConfigChanged(function(a1_2, a2) -- Line: 155; upvalues: a1 (val)
            a1:_onConfigChanged(a1_2, a2)
        end))
    )

    a1:_pushToAll({type = EventType.ConfigUpdate, config = a1._configService:getConfig()})

    table.insert(
        a1._conns,
        (RemoteEvent.OnServerEvent:Connect(function(a1_2, a2) -- Line: 167; upvalues: a1 (val)
            if a1:_isRateLimited(a1_2.UserId) then
                return
            end

            local v1 = a1:_validateTabPayload(a1_2, a2)

            if v1 then
                a1:_onTabOpened(a1_2, v1)
            end
        end))
    )

    table.insert(
        a1._conns,
        (RemoteEvent_2.OnServerEvent:Connect(function(a1_2, a2) -- Line: 179; upvalues: a1 (val)
            if a1:_isRateLimited(a1_2.UserId) then
                return
            end

            local v1 = a1:_validateTabPayload(a1_2, a2)

            if v1 then
                a1:_onTabClosed(a1_2, v1)
            end
        end))
    )

    table.insert(
        a1._conns,
        (Players.PlayerAdded:Connect(function(a1_2) -- Line: 192; upvalues: a1 (val), EventType (upval)
            task.defer(function() -- Line: 193; upvalues: a1 (upval), a1_2 (val), EventType (upval)
                a1:_pushToPlayer(
                    a1_2,
                    {
                        type = EventType.ConfigUpdate,
                        config = a1._configService:getConfig(),
                    }
                )
            end)
        end))
    )

    table.insert(
        a1._conns,
        (Players.PlayerRemoving:Connect(function(a1_2) -- Line: 204; upvalues: a1 (val)
            a1:_removePlayerFromAllTabs(a1_2.UserId)
        end))
    )
end

function u41:_isRateLimited(a2) -- Line: 215; upvalues: u39 (val), u33 (val); types: self: table, a2: number
    local v1 = os.clock()
    local v2 = self._rateLimits[a2]

    if v2 ~= nil and not (u39 <= v1 - v2.windowStart) then
        if u33 <= v2.count then
            return true
        end

        v2.count = v2.count + 1

        return false
    end

    self._rateLimits[a2] = {count = 1, windowStart = v1}

    return false
end

function u41._validateTabPayload(a1, a2, a3) -- Line: 232; types: a1: table, a2: userdata
    if typeof(a3) ~= "table" then
        return nil
    end

    local tabType = a3.tabType

    if typeof(tabType) ~= "string" then
        return nil
    end

    local userId = a3.userId

    if userId ~= nil and userId ~= a2.UserId then
        return nil
    end

    return {tabType = tabType}
end

function u41:_removePlayerFromAllTabs(a2) -- Line: 247; types: self: table, a2: number
    if self._cache then
        self._cache:cleanupForUserId(a2)
    end

    self._playerTabs[a2] = nil
    self._rateLimits[a2] = nil
end

function u41:_onTabOpened(a2, a3)
    -- Line: 255
    -- upvalues: LeaderboardType (val), EventType (val), FFlagPlatformLeaderboardDebugLogging (val)
    -- types: self: table, a2: userdata, a3: table
    local v1
    local _cache = self._cache

    if not _cache then
        return
    end

    local v2 = self._playerTabs[a2.UserId] or {}
    self._playerTabs[a2.UserId] = v2

    if a3.tabType == LeaderboardType.Global then
        if not v2.global then
            v2.global = true
            _cache:startGlobalRefresh(a2.UserId)

            v1 = _cache:getGlobalData()

            if v1 then
                self:_pushToPlayer(
                    a2,
                    {type = EventType.GlobalLeaderboardData, data = v1}
                )
            end

            local v3 = _cache:getUserScore(a2.UserId)

            if v3 then
                self:_pushToPlayer(
                    a2,
                    {type = EventType.UserScore, userId = a2.UserId, entry = v3}
                )
                return
            end
        end

        return
    end

    if a3.tabType ~= LeaderboardType.Friends then
        if FFlagPlatformLeaderboardDebugLogging then
            warn("[PlatformLeaderboard] Unknown tabType:", a3.tabType)
        end

        return
    end

    if not v2.friends then
        v2.friends = true
        _cache:startFriendsRefresh(a2.UserId)

        v1 = _cache:getFriendsData(a2.UserId)

        if v1 then
            self:_pushToPlayer(
                a2,
                {type = EventType.FriendsLeaderboardData, userId = a2.UserId, data = v1}
            )
        end
    end
end

function u41:_onTabClosed(a2, a3)
    -- Line: 294
    -- upvalues: LeaderboardType (val)
    -- types: self: table, a2: userdata, a3: table
    if not self._cache then
        return
    end

    local _cache = self._cache
    local v1 = self._playerTabs[a2.UserId]

    if a3.tabType == LeaderboardType.Global and v1 and v1.global then
        v1.global = nil
        _cache:stopGlobalRefresh(a2.UserId)

        return
    end

    if a3.tabType == LeaderboardType.Friends and v1 and v1.friends then
        v1.friends = nil
        _cache:stopFriendsRefresh(a2.UserId)
    end
end

function u41:_pushToAll(a2) -- Line: 310
    if self._pushEvent then
        self._pushEvent:FireAllClients(a2)
    end
end

function u41:_pushToGlobalViewers(a2) -- Line: 316; upvalues: Players (val)
    local v1

    if not self._pushEvent then
        return
    end

    for i, j in Players:GetPlayers() do
        v1 = self._playerTabs[j.UserId]

        if v1 and v1.global then
            self._pushEvent:FireClient(j, a2)
        end
    end
end

function u41:_pushToPlayer(a2, a3) -- Line: 328; types: self: table, a2: userdata
    if self._pushEvent then
        self._pushEvent:FireClient(a2, a3)
    end
end

function u41:destroy() -- Line: 334
    local v1 = nil
    local v2 = nil
    local v3 = self

    for i, j in self._conns, v1, v2 do
        if typeof(j) ~= "table" then
            if typeof(j) == "RBXScriptConnection" then
                j:Disconnect()
            end
        elseif j.disconnect then
            j:disconnect()
        elseif typeof(j) == "RBXScriptConnection" then
            j:Disconnect()
        end
    end

    table.clear(v3._conns)
    v3._configService:teardown()

    if v3._cache then
        v3._cache:destroy()
    end

    if v3._pushEvent then
        v3._pushEvent:Destroy()
    end
end

return u41