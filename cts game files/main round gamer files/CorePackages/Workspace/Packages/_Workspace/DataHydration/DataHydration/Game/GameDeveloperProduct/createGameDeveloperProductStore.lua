-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameDeveloperProduct.createGameDeveloperProductStore
-- Decompile time: 3.97 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.GameDeveloperProductStoreTypes)

local fetchGameDeveloperProductStatuses = require(script.Parent.fetchGameDeveloperProductStatuses)

local function buildStatusesKey(a1, a2) -- Line: 24; types: a1: string, a2: string
    return a1 .. "|" .. a2
end

return function()
    -- Line: 28
    -- upvalues: createDataCache (val), createDataResolver (val), logResponseError (val)
    -- upvalues: DiscoveryEventErrorLogger (val), Promise (val), fetchGameDeveloperProductStatuses (val)
    local u1 = createDataCache()
    local u3 = createDataCache()
    local u8 = createDataResolver({
        supportsMultiGet = false,
        cache = u3,
        logError = function(a1) -- Line: 35; upvalues: logResponseError (upval), DiscoveryEventErrorLogger (upval)
            local StatusCode = if type(a1) ~= "table" then
                nil
            else
                if not a1.StatusCode then nil else a1.StatusCode
            logResponseError(
                "game-transactions/v1/receipts",
                {StatusCode = StatusCode}
            )

            DiscoveryEventErrorLogger.reportError(
                "GameDeveloperProductStore",
                "Failed to fetch developer product statuses",
                {err = tostring(a1)}
            )
        end,
        fetchFn = function(a1, a2)
            -- Line: 44
            -- upvalues: Promise (upval), fetchGameDeveloperProductStatuses (upval), u1 (val)
            -- types: a1: string
            local v1, v2 = string.match(a1, "^(.-)|(.+)$")

            if v1 ~= nil and v2 ~= nil then
                return (fetchGameDeveloperProductStatuses.fetch(v1, v2)):andThen(function(a1)
                    -- Line: 51
                    -- upvalues: a2 (val), u1 (upval)
                    local v1 = {}

                    for i, j in a1.counts do
                        v1[i] = {pendingReceiptCount = j}
                    end

                    local v2 = a2 and a2.data(false)

                    if v2 and v2.counts then
                        for k in v2.counts do
                            if a1.counts[k] == nil then
                                v1[k] = {pendingReceiptCount = 0}
                            end
                        end
                    end

                    if next(v1) ~= nil then
                        u1.updateItems(v1)
                    end

                    return a1
                end)
            end

            return Promise.reject("Invalid developer product statuses key: " .. tostring(a1))
        end,
    })

    return {
        getGameDeveloperProductInfo = u1.getItem,
        updateGameDeveloperProductInfos = u1.updateItems,
        fetchStatuses = function(a1, a2) -- Line: 89; upvalues: u8 (val); types: a1: string, a2: string
            u8.fetchItem(a1 .. "|" .. a2)
        end,
        clear = function() -- Line: 75; upvalues: u3 (val), u8 (val), u1 (val)
            u3.clear()
            u8.clear()
            u1.clear()
        end,
        dispose = function() -- Line: 81; upvalues: u8 (val), u1 (val)
            u8.dispose()
            u1.dispose()
        end,
    }
end