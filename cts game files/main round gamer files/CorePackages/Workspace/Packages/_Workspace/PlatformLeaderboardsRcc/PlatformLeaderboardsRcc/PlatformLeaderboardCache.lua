-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlatformLeaderboardsRcc.PlatformLeaderboardsRcc.PlatformLeaderboardCache
-- Decompile time: 15.14 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Signal = (require(Parent.AppCommonLib)).Signal

require(Parent_2.PlatformLeaderboardTypes)

local u15 = game:DefineFastInt("PlatformLeaderboardGlobalIntervalSeconds", 180)
local u21 = game:DefineFastInt("PlatformLeaderboardGlobalJitterSeconds", 30)
local u27 = game:DefineFastInt("PlatformLeaderboardFriendsIntervalSeconds", 180)
local u33 = game:DefineFastInt("PlatformLeaderboardFriendsJitterSeconds", 30)
local u34 = {}
u34.__index = u34
local _task = task

function u34.new(a1, a2, a3)
    -- Line: 63
    -- upvalues: _task (val), Signal (val), u34 (val)
    -- types: a1: table, a3: table?
    return (setmetatable(
        {
            _fetcher = a1,
            _config = a2,
            _globalEntriesByUserId = {},
            _friendsData = {},
            _userScoreEntries = {},
            _currentlyActiveGlobalLeaderboardViewersByUserId = {},
            _currentFriendsLeaderboardViewersById = {},
            _scheduler = a3 or _task,
            _globalUpdated = Signal.new(),
            _friendsUpdated = Signal.new(),
            _userScoreUpdated = Signal.new(),
        },
        u34
    ))
end

function u34.onGlobalUpdated(a1, a2) -- Line: 86; types: a2: function
    return a1._globalUpdated:connect(a2)
end

function u34.onFriendsUpdated(a1, a2) -- Line: 93; types: a2: function
    return a1._friendsUpdated:connect(a2)
end

function u34.onUserScoreUpdated(a1, a2) -- Line: 100; types: a2: function
    return a1._userScoreUpdated:connect(a2)
end

function u34.getGlobalData(a1) -- Line: 107
    return a1._globalData
end

function u34.getFriendsData(a1, a2) -- Line: 111; types: a2: number
    return a1._friendsData[a2]
end

function u34.getUserScore(a1, a2) -- Line: 118; types: a2: number
    return a1._userScoreEntries[a2]
end

function u34:_rebuildGlobalIndex() -- Line: 125
    table.clear(self._globalEntriesByUserId)

    if not self._globalData then
        return
    end

    for i, j in self._globalData.entries do
        self._globalEntriesByUserId[j.userId] = j
    end
end

function u34.resolveRankFromCache(a1, a2) -- Line: 135; types: a2: number
    local v1 = a1._globalEntriesByUserId[a2]

    if v1 then
        return v1.rank
    end

    return nil
end

function u34:_resolveEntryFromGlobalLeaderboard(a2) -- Line: 140; types: a2: number
    return self._globalEntriesByUserId[a2]
end

function u34:_fetchUserScoreForUser(a2) -- Line: 147; types: a2: number
    if self._userScoreEntries[a2] then
        self._userScoreUpdated:fire(a2, self._userScoreEntries[a2])
        return
    end

    local v1 = self:_resolveEntryFromGlobalLeaderboard(a2)

    if v1 then
        self._userScoreEntries[a2] = v1
        self._userScoreUpdated:fire(a2, v1)

        return
    end

    local success, err, v2 = pcall(self._fetcher.fetchUserScore, self._config.leaderboardId, a2)

    if success and err then
        self._userScoreEntries[a2] = v2
        self._userScoreUpdated:fire(a2, v2)
    end
end

function u34:_resolveUserScoresParallel() -- Line: 167
    table.clear(self._userScoreEntries)

    for i in self._currentlyActiveGlobalLeaderboardViewersByUserId do
        self._scheduler.spawn(function() -- Line: 170; upvalues: self (val), i (val)
            self:_fetchUserScoreForUser(i)
        end)
    end
end

function u34:_fetchFriendsLeaderboardForUser(a2) -- Line: 176; types: a2: number
    local success, err, v1 = pcall(self._fetcher.fetchFriendsLeaderboard, self._config.leaderboardId, a2)

    if success and err and v1 then
        local v2 = {entries = v1.entries, lastRefreshedAt = os.time()}
        self._friendsData[a2] = v2

        self._friendsUpdated:fire(a2, v2, v1.config)
    end
end

function u34:startGlobalRefresh(a2) -- Line: 187; upvalues: u21 (val), u15 (val); types: a2: number
    local v1 = self._currentlyActiveGlobalLeaderboardViewersByUserId[a2]
    self._currentlyActiveGlobalLeaderboardViewersByUserId[a2] = true

    if self._globalTimer then
        if not v1 then
            self:_fetchUserScoreForUser(a2)
        end

        return
    end

    local u11 = nil

    local function loop() -- Line: 198; upvalues: self (val), u21 (upval), u15 (upval), u11 (ref)
        local err, success, v1, v2

        repeat
            success, err, v1 = pcall(self._fetcher.fetchGlobalLeaderboard, self._config.leaderboardId)

            if success and err and v1 then
                v2 = {entries = v1.entries, lastRefreshedAt = os.time()}
                self._globalData = v2

                self:_rebuildGlobalIndex()
                self._globalUpdated:fire(v2, v1.config)
            end

            self:_resolveUserScoresParallel()

            v2 = math.random(-u21, u21)
            self._scheduler.wait((math.max(1, u15 + v2)))
        until self._globalTimer ~= u11
    end

    u11 = self._scheduler.defer(function() -- Line: 216; upvalues: loop (val), self (val), u11 (ref)
        if not pcall(loop) and self._globalTimer == u11 then
            self._globalTimer = nil
        end
    end)
    self._globalTimer = u11
end

function u34:stopGlobalRefresh(a2) -- Line: 225; types: a2: number
    self._currentlyActiveGlobalLeaderboardViewersByUserId[a2] = nil
    self._userScoreEntries[a2] = nil

    if next(self._currentlyActiveGlobalLeaderboardViewersByUserId) then
        return
    end

    if self._globalTimer then
        pcall(self._scheduler.cancel, self._globalTimer)

        self._globalTimer = nil
    end

    self._globalData = nil
    table.clear(self._globalEntriesByUserId)
end

function u34:startFriendsRefresh(a2) -- Line: 240; upvalues: u33 (val), u27 (val); types: a2: number
    self._currentFriendsLeaderboardViewersById[a2] = true

    if self._friendsTimer then
        if not self._friendsData[a2] then
            self:_fetchFriendsLeaderboardForUser(a2)
        end

        return
    end

    local u11 = nil
    local u12 = true

    local function loop() -- Line: 253; upvalues: self (val), u12 (ref), u33 (upval), u27 (upval), u11 (ref)
        local v1, v2, v3

        repeat
            table.clear(self._friendsData)

            v1 = nil
            v2 = nil

            for i in self._currentFriendsLeaderboardViewersById, v1, v2 do
                if not u12 then
                    u31 = math.random(0, u33)
                else
                    local u31 = 0
                end

                self._scheduler.spawn(function() -- Line: 258; upvalues: self (upval), u31 (val), i (val)
                    self._scheduler.wait(u31)

                    if self._currentFriendsLeaderboardViewersById[i] then
                        self:_fetchFriendsLeaderboardForUser(i)
                    end
                end)
            end

            u12 = false
            v3 = u27

            self._scheduler.wait((math.max(1, v3)))
        until self._friendsTimer ~= u11
    end

    u11 = self._scheduler.defer(function() -- Line: 271; upvalues: loop (val), self (val), u11 (ref)
        if not pcall(loop) and self._friendsTimer == u11 then
            self._friendsTimer = nil
        end
    end)
    self._friendsTimer = u11
end

function u34:stopFriendsRefresh(a2) -- Line: 280; types: a2: number
    self._currentFriendsLeaderboardViewersById[a2] = nil

    if next(self._currentFriendsLeaderboardViewersById) then
        return
    end

    if self._friendsTimer then
        pcall(self._scheduler.cancel, self._friendsTimer)

        self._friendsTimer = nil
    end
end

function u34.forceRefresh(a1, a2, a3) -- Line: 292; types: a3: boolean
    a1._config = a2

    if a3 then
        a1._globalData = nil
        table.clear(a1._globalEntriesByUserId)
        table.clear(a1._friendsData)
        table.clear(a1._userScoreEntries)
    end

    local v1 = next(a1._currentlyActiveGlobalLeaderboardViewersByUserId)

    if a1._globalTimer and v1 then
        pcall(a1._scheduler.cancel, a1._globalTimer)

        a1._globalTimer = nil
        a1:startGlobalRefresh(v1)
    end

    if a1._friendsTimer then
        pcall(a1._scheduler.cancel, a1._friendsTimer)

        a1._friendsTimer = nil
        local v2 = {}

        for i in a1._currentFriendsLeaderboardViewersById do
            table.insert(v2, i)
        end

        table.clear(a1._currentFriendsLeaderboardViewersById)

        for j, k in v2 do
            a1:startFriendsRefresh(k)
        end
    end
end

function u34.cleanupForUserId(a1, a2) -- Line: 329; types: a2: number
    a1:stopGlobalRefresh(a2)
    a1:stopFriendsRefresh(a2)
end

function u34:teardown() -- Line: 334
    if self._globalTimer then
        pcall(self._scheduler.cancel, self._globalTimer)
    end

    self._globalTimer = nil
    self._globalData = nil

    table.clear(self._globalEntriesByUserId)
    table.clear(self._currentlyActiveGlobalLeaderboardViewersByUserId)

    if self._friendsTimer then
        pcall(self._scheduler.cancel, self._friendsTimer)
    end

    self._friendsTimer = nil
    table.clear(self._currentFriendsLeaderboardViewersById)
    table.clear(self._friendsData)
    table.clear(self._userScoreEntries)
end

function u34.destroy(a1) -- Line: 351
    a1:teardown()
end

return u34