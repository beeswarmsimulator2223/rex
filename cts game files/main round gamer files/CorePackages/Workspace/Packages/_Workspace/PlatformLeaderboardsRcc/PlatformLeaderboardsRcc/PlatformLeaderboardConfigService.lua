-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlatformLeaderboardsRcc.PlatformLeaderboardsRcc.PlatformLeaderboardConfigService
-- Decompile time: 7.15 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local AppCommonLib = require(Parent.AppCommonLib)
local SharedFlags = require(Parent.SharedFlags)
local Signal = AppCommonLib.Signal

require(Parent_2.PlatformLeaderboardTypes)
require(Parent_2.PlatformLeaderboardFetcher)

local u21 = game:DefineFastInt("PlatformLeaderboardConfigPollIntervalSeconds", 300)
local u27 = game:DefineFastInt("PlatformLeaderboardConfigPollMaxJitterSeconds", 60)
local FFlagPlatformLeaderboardDebugLogging = SharedFlags.FFlagPlatformLeaderboardDebugLogging
local u29 = {}
u29.__index = u29

function u29.new(a1)
    -- Line: 50
    -- upvalues: Signal (val), u29 (val), u27 (val), u21 (val), FFlagPlatformLeaderboardDebugLogging (val)
    local v1 = {_fetcher = a1, _configChanged = Signal.new()}
    local u7 = setmetatable(v1, u29)
    local success, err, v2 = pcall(a1.fetchConfig)

    if success and err then
        u7._config = v2
    end

    local u13 = nil

    local function pollLoop() -- Line: 64; upvalues: u7 (val), u13 (ref), u27 (upval), u21 (upval)
        local err, success, v1, v2

        while u7._pollTimer == u13 do
            v1 = math.random() * u27
            task.wait(u21 + v1)

            success, err, v2 = pcall(u7._fetcher.fetchConfig)

            if success and err then
                u7:updateConfig(v2)
            end
        end
    end

    u13 = task.defer(function()
        -- Line: 75
        -- upvalues: pollLoop (val), u7 (val), u13 (ref), FFlagPlatformLeaderboardDebugLogging (upval)
        if not pcall(pollLoop) and u7._pollTimer == u13 then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] ConfigService poll loop terminated unexpectedly")
            end

            u7._pollTimer = nil
        end
    end)
    u7._pollTimer = u13

    return u7
end

local function configsEqual(a1, a2) -- Line: 89
    if a1 == a2 then
        return true
    end

    if a1 ~= nil and a2 ~= nil then
        local v1 = false

        if a1.leaderboardId == a2.leaderboardId then
            v1 = a1.unit == a2.unit
        end

        return v1
    end

    return false
end

function u29:updateConfig(a2) -- Line: 99
    local v1
    local _config_2 = self._config

    if _config_2 == a2 then
        v1 = true
    elseif _config_2 == nil then
        v1 = false
    elseif a2 ~= nil then
        v1 = false

        if _config_2.leaderboardId == a2.leaderboardId then
            v1 = _config_2.unit == a2.unit
        end
    else
        v1 = false
    end

    if v1 then
        return
    end

    local _config_3 = self._config
    self._config = a2

    self._configChanged:fire(_config_3, self._config)
end

function u29.getConfig(a1) -- Line: 108
    return a1._config
end

function u29.hasActiveConfig(a1) -- Line: 112
    return a1._config ~= nil
end

function u29.onConfigChanged(a1, a2) -- Line: 116; types: a1: table, a2: function
    return a1._configChanged:connect(a2)
end

function u29.teardown(a1) -- Line: 122; upvalues: FFlagPlatformLeaderboardDebugLogging (val)
    local _pollTimer = a1._pollTimer
    a1._pollTimer = nil

    if _pollTimer and not pcall(task.cancel, _pollTimer) and FFlagPlatformLeaderboardDebugLogging then
        warn("[PlatformLeaderboard] ConfigService teardown: failed to cancel poll timer")
    end
end

return u29