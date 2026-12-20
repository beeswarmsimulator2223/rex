-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceItemFavorite.createMarketplaceItemFavoriteStore
-- Decompile time: 11.20 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DiscoveryUtils = require(Parent.DiscoveryUtils)

require(Parent.LuauPolyfill)

local logResponseError = DiscoveryUtils.logResponseError
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.MarketplaceItemFavoriteStoreTypes)

local MarketplaceItemFavoriteUrlBuilder = require(script.Parent.MarketplaceItemFavoriteUrlBuilder)
local fetchMarketplaceItemFavorite = require(script.Parent.fetchMarketplaceItemFavorite)
local requestMarketplaceItemFavoriteUpdate = require(script.Parent.requestMarketplaceItemFavoriteUpdate)

local function getStatusCode(a1) -- Line: 37
    if type(a1) == "table" then
        return a1.StatusCode
    end

    return nil
end

return function(a1)
    -- Line: 41
    -- upvalues: MarketplaceItemFavoriteUrlBuilder (val), createDataCache (val), createDataResolver (val)
    -- upvalues: logResponseError (val), fetchMarketplaceItemFavorite (val), requestMarketplaceItemFavoriteUpdate (val)
    local itemType = a1.itemType
    local u5 = MarketplaceItemFavoriteUrlBuilder.getEndpointName(itemType)
    local u6 = {}
    local u7 = {}
    local u9 = createDataCache()
    local u15 = createDataResolver({
        supportsMultiGet = false,
        supportsMutations = true,
        cache = u9,
        logError = function(a1) -- Line: 54; upvalues: logResponseError (upval), u5 (val)
            logResponseError(u5, a1)
        end,
        onClear = function() -- Line: 57; upvalues: u6 (val)
            table.clear(u6)
        end,
        fetchFn = function(a1, a2)
            -- Line: 60
            -- upvalues: u7 (val), fetchMarketplaceItemFavorite (upval), itemType (val), u9 (val)
            -- types: a1: string
            local u3 = u7[a1]
            return (fetchMarketplaceItemFavorite(itemType, a1)):andThen(function(a1_2)
                -- Line: 65
                -- upvalues: u7 (upval), a1 (val), u3 (val), u9 (upval)
                if u7[a1] ~= u3 then
                    return u9.getItem(a1).data(false)
                end

                return {isFavorited = a1_2.responseBody ~= nil}
            end)
        end,
    })

    local function getServerFavorited(a1) -- Line: 77; upvalues: u9 (val); types: a1: string
        local v1 = u9.getItem(a1).data(false)

        if v1 then
            return v1.isFavorited
        end

        return nil
    end

    local function showFavoriteCount(a1_2, a2, a3)
        -- Line: 82
        -- upvalues: a1 (val)
        -- types: a1_2: string, a2: table, a3: boolean
        local baselineCount = a2.baselineCount

        if baselineCount ~= nil and a1.setFavoriteCount ~= nil then
            a1.setFavoriteCount(a1_2, (math.max(0, baselineCount + (if a3 ~= a2.baselineFavorited then if not a3 then -1 else 1 else 0))))
        end
    end

    local function finishToggle(a1_2, a2, a3)
        -- Line: 93
        -- upvalues: u6 (val), u15 (val), u9 (val), a1 (val)
        -- types: a1_2: string, a2: table, a3: string
        local isFavorited
        u6[a1_2] = nil

        u15.clearMutation(a1_2)

        local v1 = u9.getItem(a1_2).data(false)

        if (if not v1 then nil else v1.isFavorited) == nil then
            return
        end

        local baselineCount = a2.baselineCount

        if baselineCount ~= nil and a1.setFavoriteCount ~= nil then
            a1.setFavoriteCount(a1_2, (math.max(0, baselineCount + (if isFavorited ~= a2.baselineFavorited then if not isFavorited then -1 else 1 else 0))))
        end

        local callbacks = a2.callbacks and a2.callbacks.onSettled

        if a2.hasWritten and callbacks then
            callbacks({type = a3, isFavorited = isFavorited})
        end
    end

    local writeDesired = nil

    local function continueToggle(a1, a2, a3)
        -- Line: 109
        -- upvalues: u9 (val), finishToggle (val), writeDesired (ref)
        -- types: a1: string, a2: table, a3: string
        local desired = a2.desired
        local v1 = u9.getItem(a1).data(false)

        if desired == (if not v1 then nil else v1.isFavorited) then
            finishToggle(a1, a2, a3)
            return
        end

        writeDesired(a1, a2)
    end

    function writeDesired(a1, a2)
        -- Line: 117
        -- upvalues: requestMarketplaceItemFavoriteUpdate (upval), itemType (val), u6 (val), u7 (val), u9 (val)
        -- upvalues: finishToggle (val), writeDesired (ref), logResponseError (upval), u5 (val)
        -- types: a1: string, a2: table
        local desired = a2.desired
        a2.isWriting = true
        a2.hasWritten = true
        local callbacks = a2.callbacks and a2.callbacks.onWriteStart

        if callbacks then
            callbacks(desired)
        end

        ;((requestMarketplaceItemFavoriteUpdate(itemType, a1, desired)):andThen(function()
            -- Line: 127
            -- upvalues: u6 (upval), a1 (val), a2 (val), u7 (upval), u9 (upval), desired (val), finishToggle (upval)
            -- upvalues: writeDesired (upval)
            if u6[a1] ~= a2 then
                return
            end

            a2.isWriting = false
            u7[a1] = (u7[a1] or 0) + 1

            u9.updateItem(
                a1,
                {isFavorited = desired}
            )

            local v1 = a1
            local v2 = a2
            local desired_2 = v2.desired
            local v3 = u9.getItem(v1).data(false)

            if desired_2 == (if not v3 then nil else v3.isFavorited) then
                finishToggle(v1, v2, "success")
                return
            end

            writeDesired(v1, v2)
        end)):catch(function(a1_2)
            -- Line: 136
            -- upvalues: u6 (upval), a1 (val), a2 (val), logResponseError (upval), u5 (upval), desired (val)
            -- upvalues: finishToggle (upval), u9 (upval), writeDesired (upval)
            if u6[a1] ~= a2 then
                return
            end

            a2.isWriting = false
            local v1 = logResponseError
            local v2 = {StatusCode = if type(a1_2) ~= "table" then nil else a1_2.StatusCode}

            v1(u5, v2)

            if a2.desired == desired then
                finishToggle(a1, a2, "error")
                return
            end

            v1 = a1
            local v3 = a2
            local desired_2 = v3.desired
            local v4 = u9.getItem(v1).data(false)

            if desired_2 == (if not v4 then nil else v4.isFavorited) then
                finishToggle(v1, v3, "success")
                return
            end

            writeDesired(v1, v3)
        end)
    end

    return {
        getFavorite = function(a1) -- Line: 184; upvalues: u15 (val); types: a1: string
            return u15.getOptimisticCachedItem(a1)
        end,
        getAndFetchFavorite = function(a1) -- Line: 188; upvalues: u15 (val); types: a1: string
            return u15.getOptimisticAndFetchItem(a1)
        end,
        toggleFavorite = function(a1_2, a2)
            -- Line: 151
            -- upvalues: u15 (val), u6 (val), a1 (val), u9 (val), finishToggle (val), writeDesired (ref)
            -- types: a1_2: string
            local v1 = u15.getOptimisticCachedItem(a1_2).data(false)

            if v1 == nil then
                return false
            end

            local v2 = not v1.isFavorited
            local v3 = u6[a1_2]

            if v3 ~= nil then
                v3.desired = v2

                if a2 then
                    v3.callbacks = a2
                end
            else
                u6[a1_2] = {
                    isWriting = false,
                    hasWritten = false,
                    desired = v2,
                    baselineFavorited = v1.isFavorited,
                    baselineCount = if not a1.getFavoriteCount then nil else a1.getFavoriteCount(a1_2),
                    callbacks = a2,
                }
            end

            u15.setMutation(
                a1_2,
                {isFavorited = v2}
            )

            local baselineCount = v3.baselineCount

            if baselineCount ~= nil and a1.setFavoriteCount ~= nil then
                a1.setFavoriteCount(a1_2, (math.max(0, baselineCount + (if v2 ~= v3.baselineFavorited then if not v2 then -1 else 1 else 0))))
            end

            if not v3.isWriting then
                local desired = v3.desired
                local v4 = u9.getItem(a1_2).data(false)

                if desired ~= (if not v4 then nil else v4.isFavorited) then
                    writeDesired(a1_2, v3)
                else
                    finishToggle(a1_2, v3, "success")
                end
            end

            return true
        end,
        updateItems = u9.updateItems,
        clear = u15.clear,
        dispose = u15.dispose,
    }
end