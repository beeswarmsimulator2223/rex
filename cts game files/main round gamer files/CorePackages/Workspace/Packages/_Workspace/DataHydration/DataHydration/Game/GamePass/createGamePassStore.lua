-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GamePass.createGamePassStore
-- Decompile time: 7.19 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local Signals = require(Parent.Signals)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.GamePassStoreTypes)

local GamePassUrlBuilder = require(script.Parent.GamePassUrlBuilder)
local fetchGamePasses = require(script.Parent.fetchGamePasses)
local requestRevokeGamePassOwnership = require(script.Parent.requestRevokeGamePassOwnership)

return function()
    -- Line: 29
    -- upvalues: createDataCache (val), createDataResolver (val), logResponseError (val)
    -- upvalues: DiscoveryEventErrorLogger (val), fetchGamePasses (val), Signals (val)
    -- upvalues: requestRevokeGamePassOwnership (val), GamePassUrlBuilder (val)
    local u1 = createDataCache()
    local u3 = createDataCache()
    local u8 = createDataResolver({
        supportsMultiGet = false,
        cache = u3,
        logError = function(a1) -- Line: 39; upvalues: logResponseError (upval), DiscoveryEventErrorLogger (upval)
            local StatusCode = if type(a1) ~= "table" then
                nil
            else
                if not a1.StatusCode then nil else a1.StatusCode
            logResponseError(
                "game-passes/v1/universes/.../game-passes",
                {StatusCode = StatusCode}
            )

            DiscoveryEventErrorLogger.reportError(
                "GamePassStore",
                "Failed to fetch game passes",
                {err = tostring(a1)}
            )
        end,
        fetchFn = function(a1, a2) -- Line: 46; upvalues: fetchGamePasses (upval), u1 (val); types: a1: string
            return (fetchGamePasses(a1)):andThen(function(a1) -- Line: 47; upvalues: u1 (upval)
                local v1
                local v2 = {}

                for i, j in a1.gamePasses do
                    v1 = tostring(j.id)
                    table.insert(v2, v1)
                    u1.updateItems({[v1] = j})
                end

                return v2
            end)
        end,
    })

    return {
        getPassesForUniverse = u8.getCachedItem,
        getAndFetchPassesForUniverse = u8.getAndFetchItem,
        fetchPassesForUniverse = u8.fetchItem,
        getGamePassInfo = u1.getItem,
        updateGamePassInfo = u1.updateItem,
        updateGamePassInfos = u1.updateItems,
        updateUniversePasses = u3.updateItems,
        revokeOwnership = function(a1)
            -- Line: 61
            -- upvalues: Signals (upval), u1 (val), requestRevokeGamePassOwnership (upval), logResponseError (upval)
            -- upvalues: GamePassUrlBuilder (upval), DiscoveryEventErrorLogger (upval)
            -- types: a1: string
            local v1, u5 = Signals.createSignal(nil)

            local function readInfo() -- Line: 64; upvalues: u1 (upval), a1 (val)
                return u1.getItem(a1).data(false)
            end

            local u29 = nil
            local v2 = u1.getItem(a1).data(false)

            if v2 and v2.isOwned == true then
                u1.updateItem(
                    a1,
                    {isOwned = false, id = v2.id}
                )

                u29 = u1.getItem(a1).data(false)
            end

            local function markRevoked() -- Line: 78; upvalues: u1 (upval), a1 (val), u5 (val)
                local v1 = u1.getItem(a1).data(false)

                if v1 and v1.isOwned == true then
                    u1.updateItem(
                        a1,
                        {isOwned = false, id = v1.id}
                    )
                end

                u5({type = "success"})
            end

            ;(requestRevokeGamePassOwnership(a1)):andThen(
                function() -- Line: 87; upvalues: markRevoked (val)
                    markRevoked()
                end,
                function(a1_2)
                    -- Line: 89
                    -- upvalues: markRevoked (val), u29 (ref), u1 (upval), a1 (val), logResponseError (upval)
                    -- upvalues: GamePassUrlBuilder (upval), DiscoveryEventErrorLogger (upval), u5 (val)
                    local StatusCode

                    if (if type(a1_2) ~= "table" then
                        nil
                    else
                        if not a1_2.StatusCode then nil else a1_2.StatusCode)
                        == 409 then
                        markRevoked()
                        return
                    end

                    if u29 ~= nil and (u1.getItem(a1).data(false)) == u29 then
                        u1.updateItem(
                            a1,
                            {isOwned = true, id = u29.id}
                        )
                    end

                    local StatusMessage = if type(a1_2) ~= "table" then
                        if type(a1_2) ~= "string" then nil else a1_2
                    else
                        if not a1_2.StatusMessage then
                            if type(a1_2) ~= "string" then nil else a1_2
                        else
                            a1_2.StatusMessage
                    logResponseError(
                        GamePassUrlBuilder.REVOKE_OWNERSHIP_ENDPOINT,
                        {StatusCode = StatusCode}
                    )

                    local reportError = DiscoveryEventErrorLogger.reportError
                    local v1 = {passId = a1, statusCode = StatusCode, statusMessage = StatusMessage}
                    v1.httpError = if type(a1_2) ~= "table" or not a1_2.HttpError then
                        nil
                    else
                        tostring(a1_2.HttpError)

                    reportError("GamePassStore", "Failed to revoke game pass ownership", v1)

                    u5({
                        type = "error",
                        errorType = "NetworkError",
                        statusCode = StatusCode,
                        statusMessage = StatusMessage,
                    })
                end
            )

            return v1
        end,
        clear = function() -- Line: 125; upvalues: u3 (val), u8 (val), u1 (val)
            u3.clear()
            u8.clear()
            u1.clear()
        end,
        dispose = function() -- Line: 131; upvalues: u8 (val), u1 (val)
            u8.dispose()
            u1.dispose()
        end,
    }
end