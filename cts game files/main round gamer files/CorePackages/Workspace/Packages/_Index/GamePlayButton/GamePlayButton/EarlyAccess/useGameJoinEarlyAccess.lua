-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.EarlyAccess.useGameJoinEarlyAccess
-- Decompile time: 5.39 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local initiateRobloxSubscriptionPurchase = RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase
local RobloxSubscriptionSignals = RobloxSubscriptionPurchaseApp.RobloxSubscriptionSignals
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy

require(Parent.PlayabilityRodux)

local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum
local FIntEarlyAccessPollIntervalSeconds = require(script.Parent.FIntEarlyAccessPollIntervalSeconds)
local FIntEarlyAccessMaxPollAttempts = require(script.Parent.FIntEarlyAccessMaxPollAttempts)
local u45 = game:DefineFastString("R20UniverseAccessTime", "")

local function resolveUnlockTimestamp(a1, a2) -- Line: 24; types: a1: string, a2: number
    local v1 = tonumber(if not (string.sub(a1, 1, 1) == "+") then a1 else string.sub(a1, 2))

    if v1 ~= nil and v1 ~= 0 then
        local v2

        if v2 then
            return a2 + v1
        end

        return v1
    end

    return nil
end

return function(a1, a2)
    -- Line: 42
    -- upvalues: useAppPolicy (val), PlayabilityStatusEnum (val), RobloxSubscriptionSignals (val), SignalsReact (val)
    -- upvalues: React (val), u45 (val), FIntEarlyAccessMaxPollAttempts (val), FIntEarlyAccessPollIntervalSeconds (val)
    -- upvalues: initiateRobloxSubscriptionPurchase (val), SurfaceName (val), SurfaceContext (val)
    local u54, u59, v1, v2
    local v3 = useAppPolicy(function(a1) -- Line: 47
        return not a1.getDisableBlackbirdEntrypoints()
    end)
    local v4 = false

    if a2 ~= nil then
        v4 = a2.playabilityStatus == PlayabilityStatusEnum.PlusSubscriptionRequired
    end

    local v5 = SignalsReact.useSignalState((RobloxSubscriptionSignals.get()).getGainedRobloxSubscriptionThisSession)
    local v6 = React.useRef(nil)

    if v6.current == nil then
        v6.current = DateTime.now().UnixTimestamp
    end

    if not v4 then
        u54 = nil
    else
        v2 = u45
        local current = v6.current
        local v7 = tonumber(if not (string.sub(v2, 1, 1) == "+") then v2 else string.sub(v2, 2))
        u54 = if v7 == nil then
            nil
        else
            if v7 ~= 0 then if not v1 then v7 else current + v7 else nil
    end

    v2, u59 = React.useState(0)
    local v8 = {u54}

    React.useEffect(
        function()
            -- Line: 69
            -- upvalues: u59 (val), u54 (val), FIntEarlyAccessMaxPollAttempts (upval)
            -- upvalues: FIntEarlyAccessPollIntervalSeconds (upval)
            local poll
            u59(0)

            if u54 == nil then
                return
            end

            local u4 = false
            local u5 = nil
            local u6 = 0

            function poll()
                -- Line: 79
                -- upvalues: u4 (ref), u6 (ref), u59 (upval), FIntEarlyAccessMaxPollAttempts (upval), u5 (ref)
                -- upvalues: FIntEarlyAccessPollIntervalSeconds (upval), poll (val)
                if u4 then
                    return
                end

                u6 = u6 + 1
                u59(u6)

                if u6 < FIntEarlyAccessMaxPollAttempts then
                    u5 = task.delay(FIntEarlyAccessPollIntervalSeconds, poll)
                    return
                end

                u5 = nil
            end

            u5 = task.delay(math.max(u54 - DateTime.now().UnixTimestamp, 0), poll)

            return function() -- Line: 95; upvalues: u4 (ref), u5 (ref)
                u4 = true

                if u5 ~= nil then
                    task.cancel(u5)

                    u5 = nil
                end
            end
        end,
        v8
    )

    v8 = {a1}
    v1 = React.useCallback(
        function()
            -- Line: 104
            -- upvalues: initiateRobloxSubscriptionPurchase (upval), a1 (val), SurfaceName (upval)
            -- upvalues: SurfaceContext (upval)
            initiateRobloxSubscriptionPurchase(nil, nil, if not a1 then nil else tonumber(a1), SurfaceName.GameJoinEarlyAccessUpsell, SurfaceContext.InApp)
        end,
        v8
    )

    return {
        isPendingUnlock = v4 and v2 > 0,
        unlockRefetchTick = v2,
        unlockTimestamp = u54,
        showPlusUpsell = v4 and v3,
        openUpsell = v1,
        gainedSubscription = v4 and v5,
    }
end