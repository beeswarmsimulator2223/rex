-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlatformLeaderboardsRcc.PlatformLeaderboardsRcc.PlatformLeaderboardFetcher
-- Decompile time: 13.82 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent
local HttpRequest = require(Parent.HttpRequest)
local SharedFlags = require(Parent.SharedFlags)
local Url = (require(Parent.CoreScriptsCommon)).Url
local PlatformLeaderboardTypes = require(script.Parent.PlatformLeaderboardTypes)
local u33 = ("%*/v1/rcc/universes/%*/leaderboard"):format(Url.APIS_URL .. "platform-leaderboards-api", game.GameId)
local LeaderboardType = PlatformLeaderboardTypes.LeaderboardType
local v1 = game:DefineFastInt("PlatformLeaderboardFetcherHttpRetryCount", 0)
local u46 = game:DefineFastInt("PlatformLeaderboardFetcherDefaultCount", 100)
local u52 = game:DefineFastFlag("PlatformLeaderboardDisplayNameEnabled", false)
local u58 = game:DefineFastFlag("PlatformLeaderboardBadgeMetadataEnabled", false)
local FFlagPlatformLeaderboardDebugLogging = SharedFlags.FFlagPlatformLeaderboardDebugLogging
local u64 = HttpRequest.config({requestFunction = HttpRequest.requestFunctions.HttpRbxApi, maxRetryCount = v1})

local function get(a1)
    -- Line: 32
    -- upvalues: u64 (val), FFlagPlatformLeaderboardDebugLogging (val), HttpService (val)
    -- types: a1: string
    local success, err, v1 = pcall(function() -- Line: 33; upvalues: u64 (upval), a1 (val)
        return u64(a1, "GET"):await()
    end)

    if success and err then
        if typeof(v1) ~= "table" then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] Fetcher received malformed response")
            end

            return false, nil
        end

        local Body = v1.Body or v1.responseBody

        if typeof(Body) ~= "string" then
            return true, Body
        end

        local success_2, err_2 = pcall(HttpService.JSONDecode, HttpService, Body)

        if success_2 then
            return true, err_2
        end

        if FFlagPlatformLeaderboardDebugLogging then
            warn("[PlatformLeaderboard] Fetcher: JSON decode failed:", (tostring(err_2)))
        end

        return false, nil
    end

    if FFlagPlatformLeaderboardDebugLogging then
        warn("[PlatformLeaderboard] Fetcher request failed")
    end

    return false, nil
end

local function formatEntry(a1) -- Line: 63; upvalues: u52 (val), u58 (val)
    if typeof(a1) ~= "table" then
        return nil
    end

    local userId = a1.userId
    local score = a1.score

    if userId ~= nil and score ~= nil then
        local v1 = tonumber(userId)
        local v2 = tonumber(score)

        if v1 ~= nil and v2 ~= nil then
            local rank = a1.rank
            local v3 = if rank ~= nil then tonumber(rank) else nil
            local displayName_2 = nil

            if u52 then
                displayName_2 = if typeof(a1.displayName) ~= "string" then nil else a1.displayName
            end

            local isVerified_2 = nil
            local hasRobloxSubscription_2 = nil

            if u58 then
                isVerified_2 = if typeof(a1.isVerified) ~= "boolean" then nil else a1.isVerified
                hasRobloxSubscription_2 = if typeof(a1.hasRobloxSubscription) ~= "boolean" then
                    nil
                else
                    a1.hasRobloxSubscription
            end

            return {
                userId = v1,
                score = v2,
                rank = v3,
                displayName = displayName_2,
                isVerified = isVerified_2,
                hasRobloxSubscription = hasRobloxSubscription_2,
            }
        end

        return nil
    end

    return nil
end

local function formatEntries(a1) -- Line: 104; upvalues: formatEntry (val); types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = formatEntry(j)

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    return v2
end

local function formatConfig(a1) -- Line: 115; types: a1: table?
    if a1 ~= nil and a1.leaderboardId ~= nil then
        local leaderboardId = a1.leaderboardId

        if typeof(leaderboardId) ~= "string" then
            return nil
        end

        local unit = a1.unit

        return {
            leaderboardId = leaderboardId,
            unit = if typeof(unit) ~= "string" then "" else unit,
        }
    end

    return nil
end

local v2 = {
    fetchConfig = function()
        -- Line: 132
        -- upvalues: u33 (val), get (val), FFlagPlatformLeaderboardDebugLogging (val), formatConfig (val)
        local v1, v2 = get((("%*/config"):format(u33)))

        if not v1 then
            return false, nil
        end

        if typeof(v2) ~= "table" then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] Fetcher received malformed config response body")
            end

            return false, nil
        end

        local config = v2.config

        if config ~= nil and typeof(config) ~= "table" then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] Fetcher received malformed config payload")
            end

            return false, nil
        end

        return true, (formatConfig(config))
    end,
}

local function fetchLeaderboard(a1, a2, a3, a4)
    -- Line: 155
    -- upvalues: u46 (val), LeaderboardType (val), u33 (val), FFlagPlatformLeaderboardDebugLogging (val), get (val)
    -- upvalues: formatConfig (val), formatEntries (val)
    -- types: a1: string, a3: number?, a4: number?
    local config, scores, v1, v2
    local v3 = a4 or u46

    if a2 == LeaderboardType.Global then
        v1, v2 = get((("%*/global?count=%*"):format(u33, v3)))

        if not v1 then
            return false, nil
        end

        if typeof(v2) ~= "table" then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] Fetcher received malformed leaderboard response body")
            end

            return false, nil
        end

        config = v2.config

        if config ~= nil and typeof(config) ~= "table" then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] Fetcher received malformed leaderboard config payload")
            end

            return false, nil
        end

        scores = v2.scores

        if scores ~= nil and typeof(scores) ~= "table" then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] Fetcher received malformed leaderboard scores payload")
            end

            return false, nil
        end

        return true, {
            config = formatConfig(config),
            entries = formatEntries(
                scores or {}
            ),
        }
    end

    if a2 == LeaderboardType.Friends and a3 ~= nil then
        v1, v2 = get((("%*/friends?userid=%*&count=%*"):format(u33, a3, v3)))

        if not v1 then
            return false, nil
        end

        if typeof(v2) ~= "table" then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] Fetcher received malformed leaderboard response body")
            end

            return false, nil
        end

        config = v2.config

        if config ~= nil and typeof(config) ~= "table" then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] Fetcher received malformed leaderboard config payload")
            end

            return false, nil
        end

        scores = v2.scores

        if scores ~= nil and typeof(scores) ~= "table" then
            if FFlagPlatformLeaderboardDebugLogging then
                warn("[PlatformLeaderboard] Fetcher received malformed leaderboard scores payload")
            end

            return false, nil
        end

        return true, {
            config = formatConfig(config),
            entries = formatEntries(
                scores or {}
            ),
        }
    end

    if FFlagPlatformLeaderboardDebugLogging then
        warn("[PlatformLeaderboard] Fetcher missing userId for friends leaderboard")
    end

    return false, nil
end

function v2.fetchGlobalLeaderboard(a1, a2)
    -- Line: 204
    -- upvalues: fetchLeaderboard (val), LeaderboardType (val)
    -- types: a1: string, a2: number?
    return fetchLeaderboard(a1, LeaderboardType.Global, nil, a2)
end

function v2.fetchFriendsLeaderboard(a1, a2, a3)
    -- Line: 211
    -- upvalues: fetchLeaderboard (val), LeaderboardType (val)
    -- types: a1: string, a2: number, a3: number?
    return fetchLeaderboard(a1, LeaderboardType.Friends, a2, a3)
end

function v2.fetchUserScore(a1, a2)
    -- Line: 219
    -- upvalues: u33 (val), get (val), FFlagPlatformLeaderboardDebugLogging (val), formatEntry (val)
    -- types: a1: string, a2: number
    local v1, v2 = get((("%*/%*/score"):format(u33, a2)))

    if not v1 then
        return false, nil
    end

    if typeof(v2) ~= "table" then
        if FFlagPlatformLeaderboardDebugLogging then
            warn("[PlatformLeaderboard] Fetcher received malformed user score response body")
        end

        return false, nil
    end

    local userScore = v2.userScore

    if userScore ~= nil and typeof(userScore) ~= "table" then
        if FFlagPlatformLeaderboardDebugLogging then
            warn("[PlatformLeaderboard] Fetcher received malformed user score payload")
        end

        return false, nil
    end

    if not userScore then
        return true, nil
    end

    return true, (formatEntry(userScore))
end

return v2