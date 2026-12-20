-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Followings.createFollowingsStore
-- Decompile time: 8.32 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Signals = require(Parent.Signals)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local DiscoveryUtils = require(Parent.DiscoveryUtils)
require(Parent.LuauPolyfill)

local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local fetchFollowing = require(script.Parent.fetchFollowing)
local requestUpdateFollowing = require(script.Parent.requestUpdateFollowing)
local FollowingsStoreTypes = require(script.Parent.FollowingsStoreTypes)
local FollowingsUrlBuilder = require(script.Parent.FollowingsUrlBuilder)
local FFlagLuaAppDataHydrationUpdateItem = (require(Parent.SharedFlags)).FFlagLuaAppDataHydrationUpdateItem

return function()
    -- Line: 22
    -- upvalues: createDataCache (val), createDataResolver (val), logResponseError (val), FollowingsUrlBuilder (val)
    -- upvalues: fetchFollowing (val), FollowingsStoreTypes (val), DiscoveryEventErrorLogger (val), Signals (val)
    -- upvalues: requestUpdateFollowing (val), FFlagLuaAppDataHydrationUpdateItem (val)
    local u1 = createDataCache()
    local u2 = nil
    local u8 = createDataResolver({
        supportsMultiGet = false,
        cache = u1,
        logError = function(a1) -- Line: 30; upvalues: logResponseError (upval), FollowingsUrlBuilder (upval)
            logResponseError(FollowingsUrlBuilder.FOLLOWING_STATUS_URL, a1)
        end,
        onClear = function() -- Line: 34; upvalues: u2 (ref)
            u2 = nil
        end,
        fetchFn = function(a1, a2)
            -- Line: 38
            -- upvalues: fetchFollowing (upval), FollowingsStoreTypes (upval), DiscoveryEventErrorLogger (upval)
            -- upvalues: u2 (ref)
            -- types: a1: string
            return ((fetchFollowing(a1)):andThen(function(a1)
                -- Line: 43
                -- upvalues: FollowingsStoreTypes (upval), DiscoveryEventErrorLogger (upval), u2 (upval)
                local responseBody = a1.responseBody

                if not FollowingsStoreTypes.followingResponseValidator(responseBody) then
                    DiscoveryEventErrorLogger.reportError(
                        "createFollowingsStore",
                        "Invalid following response",
                        {
                            universeId = responseBody.UniverseId,
                            isFollowing = responseBody.IsFollowing,
                            userId = responseBody.UserId,
                            canFollow = responseBody.CanFollow,
                        }
                    )

                    error({StatusCode = a1.responseCode})
                end

                if responseBody.FollowingCountByType and responseBody.FollowingLimitByType then
                    u2 = {
                        followingCountByType = responseBody.FollowingCountByType,
                        followingLimitByType = responseBody.FollowingLimitByType,
                    }
                end

                return {
                    universeId = tostring(responseBody.UniverseId),
                    userId = tostring(responseBody.UserId),
                    canFollow = responseBody.CanFollow,
                    isFollowing = responseBody.IsFollowing,
                }
            end)):catch(function(a1_2) -- Line: 74; upvalues: DiscoveryEventErrorLogger (upval), a1 (val)
                local v1 = false

                if type(a1_2) == "table" then
                    v1 = a1_2.ClientError ~= nil
                end

                if not v1 then
                    error(a1_2)
                    return
                end

                local message = a1_2.message or a1_2.ClientError
                DiscoveryEventErrorLogger.reportError(
                    "createFollowingsStore",
                    "Client validation error fetching following",
                    {universeId = a1, clientError = message}
                )
            end)
        end,
    })

    return {
        fetchFollowing = u8.fetchItem,
        fetchFollowings = u8.fetchItems,
        getFollowing = u8.getCachedItem,
        getFollowings = u8.getCachedItems,
        getAndFetchFollowing = u8.getAndFetchItem,
        getAndFetchFollowings = u8.getAndFetchItems,
        updateFollowing = function(a1, a2)
            -- Line: 95
            -- upvalues: Signals (upval), u1 (val), u2 (ref), requestUpdateFollowing (upval)
            -- upvalues: DiscoveryEventErrorLogger (upval), logResponseError (upval), FollowingsUrlBuilder (upval)
            -- types: a1: string, a2: boolean
            local v1, u6 = Signals.createSignal(nil)
            local v2 = u1.getItem(a1)
            local v3 = v2 and v2.data(false)
            local isFollowing = if not v3 then nil else v3.isFollowing
            local u18 = u2

            if a2 and u18 and u18.followingLimitByType <= u18.followingCountByType then
                u6({type = "error", errorType = "LimitReached"})
                return v1
            end

            u1.updateItem(
                a1,
                {isFollowing = a2}
            )

            if u18 then
                u2 = {
                    followingCountByType = (u18 and u18.followingCountByType or 0) + (if not a2 then -1 else 1),
                    followingLimitByType = u18.followingLimitByType,
                }
            end

            ;((requestUpdateFollowing(a1, a2)):andThen(function() -- Line: 143; upvalues: u6 (val), a2 (val)
                u6({type = "success", isFollowing = a2})
            end)):catch(function(a1_2)
                -- Line: 149
                -- upvalues: u1 (upval), a1 (val), isFollowing (val), u18 (val), u2 (upval), u6 (val)
                -- upvalues: DiscoveryEventErrorLogger (upval), a2 (val), logResponseError (upval)
                -- upvalues: FollowingsUrlBuilder (upval)
                u1.updateItem(
                    a1,
                    {isFollowing = isFollowing}
                )

                if u18 then
                    u2 = u18
                end

                local v1 = false

                if type(a1_2) == "table" then
                    v1 = a1_2.ClientError ~= nil
                end

                local message = if not v1 then nil else a1_2.message or a1_2.ClientError
                local StatusCode = if type(a1_2) ~= "table" then
                    nil
                else
                    if not a1_2.StatusCode then nil else a1_2.StatusCode
                local StatusMessage = if type(a1_2) ~= "table" then
                    nil
                else
                    if not a1_2.StatusMessage then nil else a1_2.StatusMessage

                u6({
                    type = "error",
                    errorType = if not v1 then
                        if StatusCode ~= 400 then "NetworkError" else "LimitReached"
                    else
                        "ClientError",
                    statusCode = StatusCode,
                    statusMessage = message or StatusMessage,
                })

                if v1 then
                    DiscoveryEventErrorLogger.reportError(
                        "updateFollowing",
                        "Client validation error updating following",
                        {
                            universeId = a1,
                            method = if not a2 then "DELETE" else "POST",
                            clientError = message,
                        }
                    )
                    return
                end

                logResponseError(
                    FollowingsUrlBuilder.FOLLOWING_UPDATE_URL,
                    {StatusCode = StatusCode}
                )

                DiscoveryEventErrorLogger.reportError(
                    "updateFollowing",
                    "Error updating following",
                    {
                        universeId = a1,
                        statusCode = StatusCode,
                        method = if not a2 then "DELETE" else "POST",
                        statusMessage = StatusMessage,
                    }
                )
            end)

            return v1
        end,
        updateItem = if not FFlagLuaAppDataHydrationUpdateItem then nil else u1.updateItem,
        updateUserFollowingLimits = if not FFlagLuaAppDataHydrationUpdateItem then
            nil
        else
            function(a1) -- Line: 234; upvalues: u2 (ref)
                u2 = a1
            end,
        clear = function() -- Line: 212; upvalues: u2 (ref), u8 (val)
            u2 = nil
            u8.clear()
        end,
        dispose = function() -- Line: 217; upvalues: u8 (val)
            u8.dispose()
        end,
    }
end