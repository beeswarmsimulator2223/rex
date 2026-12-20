-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.prefetchShopDataOnGameJoin
-- Decompile time: 15.13 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Signals = require(Parent.Signals)
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local FFlagEnableShopPrefetch = require(InExperienceShop.Flags.FFlagEnableShopPrefetch)
local FFlagShopPrefetchProductInfo = require(InExperienceShop.Flags.FFlagShopPrefetchProductInfo)
local FIntShopPrefetchMaxRetries = require(InExperienceShop.Flags.FIntShopPrefetchMaxRetries)
local FIntShopPrefetchRetryBackoffMs = require(InExperienceShop.Flags.FIntShopPrefetchRetryBackoffMs)
local FIntShopPrefetchDelayMs = require(InExperienceShop.Flags.FIntShopPrefetchDelayMs)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local whenJoinSettles = require(InExperienceShop.Internal.whenJoinSettles)
local schedulePrefetchDelay = require(InExperienceShop.Internal.schedulePrefetchDelay)
local scheduleRetry = require(InExperienceShop.Internal.scheduleRetry)
local logCounter = require(InExperienceShop.Internal.logCounter)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)
local PrefetchOnJoinFiredFallbackPathCounter = require(InExperienceShop.Events.PrefetchOnJoinFiredFallbackPathCounter)
local PrefetchOnJoinFiredPrimaryPathCounter = require(InExperienceShop.Events.PrefetchOnJoinFiredPrimaryPathCounter)
local PrefetchOnJoinRetriedCounter = require(InExperienceShop.Events.PrefetchOnJoinRetriedCounter)

local function hasNonSyntheticCategory(a1) -- Line: 30; upvalues: Constants (val); types: a1: table
    for i, j in a1 do
        if j.id ~= Constants.HOME_CATEGORY_ID then
            return true
        end
    end

    return false
end

local function awaitPrefetchOutcome(a1)
    -- Line: 45
    -- upvalues: getInExperienceShopStore (val), Signals (val)
    -- types: a1: function
    local u3 = getInExperienceShopStore(false)
    local u4 = false
    local u5 = nil
    u5 = (Signals.createEffect(function(a1_2) -- Line: 49; upvalues: u4 (ref), u3 (val), a1 (val), u5 (ref)
        if u4 or u3.getLoading(a1_2) then
            return
        end

        local u9 = u3.getCategories(a1_2)
        local u13 = u3.getError(a1_2)
        u4 = true

        task.spawn(function() -- Line: 60; upvalues: a1 (upval), u13 (val), u9 (val)
            a1(u13, u9)
        end)

        task.defer(function() -- Line: 63; upvalues: u5 (upval)
            if u5 then
                u5()
            end
        end)
    end))
end

local function triggerPrefetch(a1, a2)
    -- Line: 71
    -- upvalues: ShopDebugLogger (val), logCounter (val), PrefetchOnJoinFiredPrimaryPathCounter (val)
    -- upvalues: PrefetchOnJoinFiredFallbackPathCounter (val), getInExperienceShopStore (val)
    -- upvalues: FFlagShopPrefetchProductInfo (val), FIntShopPrefetchMaxRetries (val)
    -- upvalues: FIntShopPrefetchRetryBackoffMs (val), Constants (val), PrefetchOnJoinRetriedCounter (val)
    -- upvalues: scheduleRetry (val), Signals (val)
    -- types: a2: function?
    ShopDebugLogger.logLazy(function() -- Line: 72; upvalues: a1 (val)
        return "prefetchShopDataOnGameJoin: triggerPrefetch path=" .. a1
    end)

    if a1 ~= "primary" then
        logCounter(PrefetchOnJoinFiredFallbackPathCounter)
    else
        logCounter(PrefetchOnJoinFiredPrimaryPathCounter)
    end

    local u14 = getInExperienceShopStore(false)
    local u17 = ShopDebugLogger.startTimer()

    local function v1()
        -- Line: 84
        -- upvalues: FFlagShopPrefetchProductInfo (upval), ShopDebugLogger (upval), u14 (val)
        if not FFlagShopPrefetchProductInfo then
            ShopDebugLogger.log("prefetchShopDataOnGameJoin: starting prefetchWidgetsOnly")
            u14.prefetchWidgetsOnly()

            return
        end

        ShopDebugLogger.log("prefetchShopDataOnGameJoin: starting fetchAllShopData")
        u14.fetchAllShopData()
    end

    if a2 then
        local tryFetch
        local u33 = FIntShopPrefetchMaxRetries
        local u35 = FIntShopPrefetchRetryBackoffMs / 1000
        local u36 = u33

        function tryFetch()
            -- Line: 107
            -- upvalues: ShopDebugLogger (upval), u33 (val), u36 (ref), FFlagShopPrefetchProductInfo (upval), u14 (val)
            -- upvalues: Constants (upval), u35 (val), logCounter (upval), PrefetchOnJoinRetriedCounter (upval)
            -- upvalues: scheduleRetry (upval), tryFetch (val), u17 (val), a2 (val), getInExperienceShopStore (upval)
            -- upvalues: Signals (upval)
            ShopDebugLogger.logLazy(function() -- Line: 108; upvalues: u33 (upval), u36 (upval)
                return "prefetchShopDataOnGameJoin: attempt=" .. u33 - u36 + 1 .. " of " .. u33 + 1
            end)

            if FFlagShopPrefetchProductInfo then
                ShopDebugLogger.log("prefetchShopDataOnGameJoin: starting fetchAllShopData")
                u14.fetchAllShopData()
            else
                ShopDebugLogger.log("prefetchShopDataOnGameJoin: starting prefetchWidgetsOnly")
                u14.prefetchWidgetsOnly()
            end

            local function u19(a1, a2_2)
                -- Line: 116
                -- upvalues: Constants (upval), u36 (upval), ShopDebugLogger (upval), u35 (upval), logCounter (upval)
                -- upvalues: PrefetchOnJoinRetriedCounter (upval), scheduleRetry (upval), tryFetch (upval), u17 (upval)
                -- upvalues: a2 (upval)
                -- types: a2_2: table
                local u13 = false

                if a1 == nil then
                    for i, j in a2_2 do
                        if j.id ~= Constants.HOME_CATEGORY_ID then
                            u13 = true

                            if a1 ~= nil and u36 > 0 then
                                u36 = u36 - 1
                                ShopDebugLogger.logLazy(function() -- Line: 123; upvalues: u36 (upval), u35 (upval)
                                    return "prefetchShopDataOnGameJoin: error, retrying attemptsRemaining="
                                        .. u36 .. " backoffSeconds=" .. u35
                                end)

                                logCounter(PrefetchOnJoinRetriedCounter)
                                scheduleRetry(u35, tryFetch)

                                return
                            end

                            ShopDebugLogger.logElapsedLazy(
                                function() -- Line: 134; upvalues: u13 (val)
                                    return "prefetchShopDataOnGameJoin: settled hasItems=" .. tostring(u13)
                                end,
                                u17
                            )

                            a2(u13)

                            return
                        end
                    end

                    u13 = false
                end

                if a1 ~= nil and u36 > 0 then
                    u36 = u36 - 1
                    ShopDebugLogger.logLazy(function() -- Line: 123; upvalues: u36 (upval), u35 (upval)
                        return "prefetchShopDataOnGameJoin: error, retrying attemptsRemaining="
                            .. u36 .. " backoffSeconds=" .. u35
                    end)

                    logCounter(PrefetchOnJoinRetriedCounter)
                    scheduleRetry(u35, tryFetch)

                    return
                end

                ShopDebugLogger.logElapsedLazy(
                    function() -- Line: 134; upvalues: u13 (val)
                        return "prefetchShopDataOnGameJoin: settled hasItems=" .. tostring(u13)
                    end,
                    u17
                )

                a2(u13)
            end

            local u22 = getInExperienceShopStore(false)
            local u23 = false
            local u24 = nil
            u24 = (Signals.createEffect(function(a1) -- Line: 49; upvalues: u23 (ref), u22 (val), u19 (val), u24 (ref)
                if u23 or u22.getLoading(a1) then
                    return
                end

                local u9 = u22.getCategories(a1)
                local u13 = u22.getError(a1)
                u23 = true

                task.spawn(function() -- Line: 60; upvalues: u19 (upval), u13 (val), u9 (val)
                    u19(u13, u9)
                end)

                task.defer(function() -- Line: 63; upvalues: u24 (upval)
                    if u24 then
                        u24()
                    end
                end)
            end))
        end

        tryFetch()

        return
    end

    if not FFlagShopPrefetchProductInfo then
        ShopDebugLogger.log("prefetchShopDataOnGameJoin: starting prefetchWidgetsOnly")
        u14.prefetchWidgetsOnly()

        return
    end

    ShopDebugLogger.log("prefetchShopDataOnGameJoin: starting fetchAllShopData")
    u14.fetchAllShopData()
end

return function(a1)
    -- Line: 159
    -- upvalues: FFlagEnableShopPrefetch (val), ShopDebugLogger (val), whenJoinSettles (val)
    -- upvalues: FIntShopPrefetchDelayMs (val), triggerPrefetch (val), schedulePrefetchDelay (val)
    -- types: a1: function?
    if not FFlagEnableShopPrefetch then
        return
    end

    ShopDebugLogger.log("prefetchShopDataOnGameJoin: waiting for join to settle")

    whenJoinSettles(function(a1_2)
        -- Line: 164
        -- upvalues: ShopDebugLogger (upval), FIntShopPrefetchDelayMs (upval), triggerPrefetch (upval), a1 (val)
        -- upvalues: schedulePrefetchDelay (upval)
        ShopDebugLogger.logLazy(function() -- Line: 165; upvalues: a1_2 (val)
            return "prefetchShopDataOnGameJoin: join settled path=" .. a1_2
        end)

        local v1 = FIntShopPrefetchDelayMs

        if v1 <= 0 then
            triggerPrefetch(a1_2, a1)
            return
        end

        schedulePrefetchDelay(
            v1 / 1000,
            function() -- Line: 173; upvalues: triggerPrefetch (upval), a1_2 (val), a1 (upval)
                triggerPrefetch(a1_2, a1)
            end
        )
    end)
end