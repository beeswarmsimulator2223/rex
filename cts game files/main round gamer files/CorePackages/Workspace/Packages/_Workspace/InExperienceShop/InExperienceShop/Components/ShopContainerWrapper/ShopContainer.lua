-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopContainerWrapper.ShopContainer
-- Decompile time: 3.76 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagEnableShopPrefetch = require(InExperienceShop.Flags.FFlagEnableShopPrefetch)
local FFlagEnableFreeTrialBlueDot = require(InExperienceShop.Flags.FFlagEnableFreeTrialBlueDot)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local logCounter = require(InExperienceShop.Internal.logCounter)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)
local FirstOpenCounter = require(InExperienceShop.Events.FirstOpenCounter)
local FirstOpenPrefetchHitCounter = require(InExperienceShop.Events.FirstOpenPrefetchHitCounter)
local OpenCounter = require(InExperienceShop.Events.OpenCounter)
local ShopView = require(script.Parent.ShopView)
local useShopViewModel = require(script.Parent.useShopViewModel)
local u54 = false

return function(a1)
    -- Line: 26
    -- upvalues: SignalsReact (val), getInExperienceShopStore (val), React (val), FFlagEnableShopPrefetch (val)
    -- upvalues: u54 (ref), ShopDebugLogger (val), logCounter (val), OpenCounter (val), FirstOpenCounter (val)
    -- upvalues: FirstOpenPrefetchHitCounter (val), FFlagEnableFreeTrialBlueDot (val), InExperienceShop (val)
    -- upvalues: Parent (val), useShopViewModel (val), ShopView (val)
    local u4 = SignalsReact.useSignalState(getInExperienceShopStore)
    local useEffect = React.useEffect
    local v1 = {u4.onShopOpened, u4.getCategories}

    useEffect(
        function()
            -- Line: 44
            -- upvalues: FFlagEnableShopPrefetch (upval), u54 (upval), ShopDebugLogger (upval), logCounter (upval)
            -- upvalues: OpenCounter (upval), FirstOpenCounter (upval), u4 (val), FirstOpenPrefetchHitCounter (upval)
            -- upvalues: FFlagEnableFreeTrialBlueDot (upval), InExperienceShop (upval), Parent (upval)
            local u2 = FFlagEnableShopPrefetch

            if u2 then
                u2 = not u54
            end

            ShopDebugLogger.logLazy(function() -- Line: 52; upvalues: u2 (val)
                return "ShopContainer: mount isFirstOpen=" .. tostring(u2)
            end)

            logCounter(OpenCounter)

            if u2 then
                u54 = true
                logCounter(FirstOpenCounter)

                local u22 = #u4.getCategories(false) > 0
                ShopDebugLogger.logLazy(function() -- Line: 62; upvalues: u22 (val)
                    return "ShopContainer: prefetch cache hit=" .. tostring(u22)
                end)

                if u22 then
                    logCounter(FirstOpenPrefetchHitCounter)
                end
            end

            if FFlagEnableFreeTrialBlueDot then
                require(InExperienceShop.submitFreeTrialBlueDot).dismiss()
            end

            local NotificationsOrchestrator = require(Parent.NotificationsOrchestrator)
            NotificationsOrchestrator.setInExperienceShopOpen(true)

            task.spawn(function() -- Line: 77; upvalues: ShopDebugLogger (upval), u4 (upval)
                ShopDebugLogger.log("ShopContainer: calling onShopOpened")
                u4.onShopOpened()
            end)

            return function() -- Line: 81; upvalues: NotificationsOrchestrator (val)
                NotificationsOrchestrator.setInExperienceShopOpen(false)
            end
        end,
        v1
    )

    return React.createElement(ShopView, (useShopViewModel(a1)))
end