-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameInfo.createGameInfoStore
-- Decompile time: 15.36 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Dash = require(Parent.Dash)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchGameDetails = require(script.Parent.fetchGameDetails)
local GameInfoStoreTypes = require(script.Parent.GameInfoStoreTypes)
local trim = require(Parent.LuauPolyfill).String.trim
local FFlagLuaAppInExperienceDetailsPrompt = require(Parent.SharedFlags).FFlagLuaAppInExperienceDetailsPrompt
local GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds = (require(Parent.SharedFlags)).GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds
local FFlagLuaAppDataHydrationUpdateItem = require(Parent.SharedFlags).FFlagLuaAppDataHydrationUpdateItem
local FFlagSduiUniverseOnlyFetchFetchableFields = require(Parent.SharedFlags).FFlagSduiUniverseOnlyFetchFetchableFields
local u56 = if not FFlagLuaAppInExperienceDetailsPrompt then
    nil
else
    GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds()
local u68 = nil

if FFlagSduiUniverseOnlyFetchFetchableFields then
    local v1 = {
        name = true,
        rootPlaceId = true,
        universeId = true,
        playerCount = true,
        totalVisits = true,
    }

    if FFlagLuaAppInExperienceDetailsPrompt then
        v1.description = true
        v1.creator = true
        v1.isUnavailable = true
    end

    u68 = table.freeze(v1)
end

local function sanitizeGameInfo(a1) -- Line: 54; upvalues: trim (val)
    if a1.name then
        a1.name = trim(a1.name)
    end

    return a1
end

return function()
    -- Line: 61
    -- upvalues: FFlagLuaAppInExperienceDetailsPrompt (val), createDataCache (val), u56 (val), sanitizeGameInfo (val)
    -- upvalues: createDataResolver (val), logResponseError (val), DiscoveryEventErrorLogger (val), Dash (val)
    -- upvalues: fetchGameDetails (val), GameInfoStoreTypes (val), FFlagLuaAppDataHydrationUpdateItem (val), u68 (ref)
    local u0 = {}

    local function indexPlaceId(a1, a2) -- Line: 67; upvalues: u0 (val); types: a1: string
        if a2 and a2.rootPlaceId then
            local rootPlaceId = a2.rootPlaceId
            u0[tostring(rootPlaceId)] = a1
        end
    end

    local u14 = if not FFlagLuaAppInExperienceDetailsPrompt then
        createDataCache(
            nil,
            nil,
            {sanitizeItem = sanitizeGameInfo}
        )
    else
        createDataCache(
            u56,
            nil,
            {sanitizeItem = sanitizeGameInfo}
        )
    local u27 = createDataResolver({
        cache = u14,
        logError = if not FFlagLuaAppInExperienceDetailsPrompt then
            nil
        else
            function(a1) -- Line: 79; upvalues: logResponseError (upval), DiscoveryEventErrorLogger (upval)
                if type(a1) ~= "table" then
                    DiscoveryEventErrorLogger.reportError("FetchGameDetailsError", (tostring(a1)))
                    return
                end

                if a1.responseCode then
                    logResponseError(
                        "v1/games/universeIds",
                        {StatusCode = tonumber(a1.responseCode)}
                    )
                end

                if a1.errorType and a1.errorMessage then
                    DiscoveryEventErrorLogger.reportError(a1.errorType, a1.errorMessage, a1.customFields)
                end
            end,
        fetchFn = function(a1)
            -- Line: 97
            -- upvalues: Dash (upval), fetchGameDetails (upval), FFlagLuaAppInExperienceDetailsPrompt (upval)
            -- upvalues: GameInfoStoreTypes (upval), u0 (val)
            -- types: a1: table
            local u4 = Dash.keys(a1)
            return ((fetchGameDetails(u4)):andThen(function(a1)
                -- Line: 102
                -- upvalues: FFlagLuaAppInExperienceDetailsPrompt (upval), u4 (val), GameInfoStoreTypes (upval)
                -- upvalues: Dash (upval), u0 (upval)
                local rootPlaceId_2, v1

                if not FFlagLuaAppInExperienceDetailsPrompt then
                    if not a1 then
                        error("No response")
                    end

                    if not a1.responseBody or not a1.responseBody.data then
                        error((("Response Code: %*"):format(a1.reponseCode)))
                    end
                elseif not a1 or not a1.responseBody then
                    error({
                        errorType = "FetchGameDetailsResponseError",
                        responseCode = a1 and a1.responseCode,
                        errorMessage = if not a1 then "No response" else "Missing response body",
                        customFields = {universeIds = u4},
                    })
                end

                if FFlagLuaAppInExperienceDetailsPrompt then
                    local v2, v3 = GameInfoStoreTypes.gameInfoResponseValidator(a1.responseBody)

                    if not v2 then
                        error({
                            errorType = "FetchGameDetailsResponseInvalidInterface",
                            responseCode = a1.responseCode,
                            errorMessage = v3,
                            customFields = {universeIds = u4},
                        })
                    end
                end

                local u112 = {}
                local data = a1.responseBody.data

                if not FFlagLuaAppInExperienceDetailsPrompt then
                    Dash.forEach(
                        data,
                        function(a1) -- Line: 164; upvalues: u112 (val)
                            local v1 = tostring(a1.id)
                            u112[v1] = {
                                name = a1.name,
                                rootPlaceId = tostring(a1.rootPlaceId),
                                universeId = tostring(a1.id),
                                playerCount = a1.playing,
                                totalVisits = a1.visits,
                            }
                        end
                    )
                else
                    local v4 = nil
                    local v5 = nil

                    for i, j in data, v4, v5 do
                        if j then
                            v1 = tostring(j.id)
                            u112[v1] = {
                                name = j.name,
                                rootPlaceId = tostring(j.rootPlaceId),
                                universeId = tostring(j.id),
                                description = j.description,
                                creator = if not j.creator then
                                    nil
                                else
                                    {
                                        id = tostring(j.creator.id),
                                        name = j.creator.name,
                                        hasVerifiedBadge = j.creator.hasVerifiedBadge,
                                    },
                                playerCount = j.playing,
                                totalVisits = j.visits,
                            }
                        end
                    end

                    for k, n in u4 do
                        if not u112[tostring(n)] then
                            u112[(tostring(n))] = {isUnavailable = true}
                        end
                    end
                end

                for m, i5 in u112 do
                    if i5 and i5.rootPlaceId then
                        v1 = u0
                        rootPlaceId_2 = i5.rootPlaceId
                        v1[tostring(rootPlaceId_2)] = m
                    end
                end

                return u112
            end)):catch(function(a1) -- Line: 180
                error(a1)
            end)
        end,
    })

    return {
        fetchGameInfo = u27.fetchItem,
        fetchGameInfos = u27.fetchItems,
        getGameInfo = u27.getCachedItem,
        getGameInfos = u27.getCachedItems,
        getAndFetchGameInfo = u27.getAndFetchItem,
        getAndFetchGameInfos = u27.getAndFetchItems,
        updateGameInfo = if not FFlagLuaAppDataHydrationUpdateItem then
            nil
        else
            function(a1, a2, a3) -- Line: 211; upvalues: u0 (val), u14 (val); types: a1: string, a3: boolean?
                if a2 and a2.rootPlaceId then
                    local rootPlaceId = a2.rootPlaceId
                    u0[tostring(rootPlaceId)] = a1
                end

                u14.updateItem(a1, a2, a3)
            end,
        updateGameInfos = function(a1, a2) -- Line: 216; upvalues: u0 (val), u14 (val); types: a1: table, a2: boolean?
            local rootPlaceId

            for i, j in a1 do
                if j and j.rootPlaceId then
                    rootPlaceId = j.rootPlaceId
                    u0[tostring(rootPlaceId)] = i
                end
            end

            u14.updateItems(a1, a2)
        end,
        getUniverseIdForPlaceId = function(a1) -- Line: 223; upvalues: u0 (val)
            return u0[tostring(a1)]
        end,
        fetchableFields = u68,
        applyVoteChange = function(a1, a2, a3)
            -- Line: 186
            -- upvalues: u27 (val), u14 (val)
            -- types: a1: string, a2: boolean?, a3: boolean?
            local v1 = u27.getCachedItem(a1)
            local v2 = v1 and v1.data(false)

            if v2 and v2.totalUpVotes ~= nil then
                local v3 = tonumber(v2.totalDownVotes) or 0
                local v4 = {totalUpVotes = v2.totalUpVotes, totalDownVotes = v2.totalDownVotes}
                local v5 = (if a3 ~= true then 0 else 1) - (if a2 ~= true then 0 else 1)
                local v6 = (if a3 ~= false then 0 else 1) - (if a2 ~= false then 0 else 1)

                u14.updateItem(
                    a1,
                    {
                        totalUpVotes = tostring((math.max(0, (tonumber(v2.totalUpVotes) or 0) + v5))),
                        totalDownVotes = tostring((math.max(0, v3 + v6))),
                    },
                    false
                )

                return v4
            end

            return nil
        end,
        clear = if not FFlagLuaAppInExperienceDetailsPrompt then
            function() -- Line: 227; upvalues: FFlagLuaAppInExperienceDetailsPrompt (upval), u14 (val), u27 (val)
                if not FFlagLuaAppInExperienceDetailsPrompt then
                    u14.clear()
                    u27.clear()
                end
            end
        else
            u27.clear,
        dispose = if not FFlagLuaAppInExperienceDetailsPrompt then
            function() -- Line: 234; upvalues: FFlagLuaAppInExperienceDetailsPrompt (upval), u14 (val), u27 (val)
                if not FFlagLuaAppInExperienceDetailsPrompt then
                    u14.dispose()
                    u27.dispose()
                end
            end
        else
            u27.dispose,
    }
end