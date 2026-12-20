-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Badges.createBadgeInfoStore
-- Decompile time: 5.37 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Signals = require(Parent.Signals)
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.BadgesTypes)

local requestRemoveBadge = require(script.Parent.requestRemoveBadge)
local BadgesUrlBuilder = require(script.Parent.BadgesUrlBuilder)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger

return function()
    -- Line: 26
    -- upvalues: createDataCache (val), createDataResolver (val), Promise (val), Signals (val), requestRemoveBadge (val)
    -- upvalues: logResponseError (val), BadgesUrlBuilder (val), DiscoveryEventErrorLogger (val)
    local u1 = createDataCache()
    local v1 = createDataResolver({
        cache = u1,
        fetchFn = function(a1) -- Line: 30; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })

    return {
        getBadgeInfo = v1.getCachedItem,
        getBadgeInfos = v1.getCachedItems,
        updateBadges = u1.updateItems,
        removeBadge = function(a1)
            -- Line: 37
            -- upvalues: Signals (upval), u1 (val), requestRemoveBadge (upval), logResponseError (upval)
            -- upvalues: BadgesUrlBuilder (upval), DiscoveryEventErrorLogger (upval)
            -- types: a1: string
            local v1, u5 = Signals.createSignal(nil)
            local u12 = u1.getItem(a1).data(false)
            local isEarnedByUser = if not u12 then nil else u12.isEarnedByUser

            if isEarnedByUser == true then
                u1.updateItem(
                    a1,
                    {isEarnedByUser = false}
                )
            end

            ;((requestRemoveBadge(a1)):andThen(function() -- Line: 56; upvalues: u5 (val)
                u5({type = "success"})
            end)):catch(function(a1_2)
                -- Line: 61
                -- upvalues: u12 (val), u1 (upval), a1 (val), isEarnedByUser (val), u5 (val), logResponseError (upval)
                -- upvalues: BadgesUrlBuilder (upval), DiscoveryEventErrorLogger (upval)
                local StatusCode, StatusMessage

                if u12 then
                    u1.updateItem(
                        a1,
                        {isEarnedByUser = isEarnedByUser}
                    )
                end

                u5({
                    type = "error",
                    errorType = "NetworkError",
                    statusCode = if type(a1_2) ~= "table" then
                        nil
                    else
                        if not a1_2.StatusCode then nil else a1_2.StatusCode,
                    statusMessage = if type(a1_2) ~= "table" then
                        if type(a1_2) ~= "string" then nil else a1_2
                    else
                        if not a1_2.StatusMessage then
                            if type(a1_2) ~= "string" then nil else a1_2
                        else
                            a1_2.StatusMessage,
                })

                logResponseError(
                    BadgesUrlBuilder.BADGE_REMOVE_URL,
                    {StatusCode = StatusCode}
                )

                DiscoveryEventErrorLogger.reportError(
                    "removeBadge",
                    "Error removing badge",
                    {
                        method = "DELETE",
                        badgeId = a1,
                        statusCode = StatusCode,
                        statusMessage = StatusMessage,
                    }
                )
            end)

            return v1
        end,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end