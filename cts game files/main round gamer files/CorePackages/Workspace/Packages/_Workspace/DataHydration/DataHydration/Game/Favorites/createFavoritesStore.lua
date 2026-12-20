-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Favorites.createFavoritesStore
-- Decompile time: 6.29 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local FavoritesStoreTypes = require(script.Parent.FavoritesStoreTypes)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local fetchFavorite = require(script.Parent.fetchFavorite)
local requestFavoriteUpdate = require(script.Parent.requestFavoriteUpdate)
local Signals = require(Parent.Signals)
local FavoritesUrlBuilder = require(script.Parent.FavoritesUrlBuilder)

require(Parent.LuauPolyfill)

local FFlagLuaAppDataHydrationUpdateItem = (require(Parent.SharedFlags)).FFlagLuaAppDataHydrationUpdateItem

return function()
    -- Line: 22
    -- upvalues: createDataCache (val), createDataResolver (val), logResponseError (val), FavoritesUrlBuilder (val)
    -- upvalues: fetchFavorite (val), FavoritesStoreTypes (val), DiscoveryEventErrorLogger (val), Signals (val)
    -- upvalues: requestFavoriteUpdate (val), FFlagLuaAppDataHydrationUpdateItem (val)
    local u1 = createDataCache()
    local u6 = createDataResolver({
        supportsMultiGet = false,
        cache = u1,
        logError = function(a1) -- Line: 27; upvalues: logResponseError (upval), FavoritesUrlBuilder (upval)
            logResponseError(FavoritesUrlBuilder.FAVORITE_URL, a1)
        end,
        fetchFn = function(a1, a2)
            -- Line: 30
            -- upvalues: fetchFavorite (upval), FavoritesStoreTypes (upval), DiscoveryEventErrorLogger (upval)
            -- types: a1: string
            return (fetchFavorite(a1)):andThen(function(a1_2)
                -- Line: 34
                -- upvalues: FavoritesStoreTypes (upval), DiscoveryEventErrorLogger (upval), a1 (val)
                local responseBody = a1_2.responseBody

                if not FavoritesStoreTypes.favoriteResponseValidator(responseBody) then
                    DiscoveryEventErrorLogger.reportError(
                        "createFavoritesStore",
                        "Invalid favorite response",
                        {universeId = a1, responseBody = responseBody}
                    )

                    error({StatusCode = a1_2.responseCode})
                end

                return {isFavorited = responseBody.isFavorited}
            end)
        end,
    })

    return {
        fetchFavorite = u6.fetchItem,
        fetchFavorites = u6.fetchItems,
        getFavorite = u6.getCachedItem,
        getFavorites = u6.getCachedItems,
        getAndFetchFavorite = u6.getAndFetchItem,
        getAndFetchFavorites = u6.getAndFetchItems,
        updateFavorite = function(a1, a2)
            -- Line: 49
            -- upvalues: Signals (upval), u1 (val), requestFavoriteUpdate (upval), DiscoveryEventErrorLogger (upval)
            -- upvalues: logResponseError (upval), FavoritesUrlBuilder (upval)
            -- types: a1: string, a2: boolean
            local v1, u6 = Signals.createSignal(nil)
            local u13 = u1.getItem(a1).data(false)

            u1.updateItem(
                a1,
                {isFavorited = a2}
            )

            ;((requestFavoriteUpdate(a1, a2)):andThen(function(a1) -- Line: 62; upvalues: u6 (val), a2 (val)
                u6({type = "success", isFavorited = a2})
            end)):catch(function(a1_2)
                -- Line: 68
                -- upvalues: u1 (upval), a1 (val), u13 (val), DiscoveryEventErrorLogger (upval)
                -- upvalues: logResponseError (upval), FavoritesUrlBuilder (upval), u6 (val)
                u1.updateItem(a1, u13)

                local StatusCode = if type(a1_2) ~= "table" then
                    nil
                else
                    if not a1_2.StatusCode then nil else a1_2.StatusCode
                local StatusMessage = if type(a1_2) ~= "table" then
                    nil
                else
                    if not a1_2.StatusMessage then nil else a1_2.StatusMessage

                DiscoveryEventErrorLogger.reportError(
                    "updateFavorite",
                    "Error updating favorite",
                    {universeId = a1, statusCode = StatusCode, statusMessage = StatusMessage}
                )

                logResponseError(
                    FavoritesUrlBuilder.FAVORITE_UPDATE_URL,
                    {StatusCode = StatusCode}
                )

                u6({type = "error", error = tostring(a1_2)})
            end)

            return v1
        end,
        updateItem = if not FFlagLuaAppDataHydrationUpdateItem then nil else u1.updateItem,
        updateItems = u1.updateItems,
        clear = function() -- Line: 91; upvalues: u1 (val), u6 (val)
            u1.clear()
            u6.clear()
        end,
        dispose = function() -- Line: 96; upvalues: u6 (val)
            u6.dispose()
        end,
    }
end