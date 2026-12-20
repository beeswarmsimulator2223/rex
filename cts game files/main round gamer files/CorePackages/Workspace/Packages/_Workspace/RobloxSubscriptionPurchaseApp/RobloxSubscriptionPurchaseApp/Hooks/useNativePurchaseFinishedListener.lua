-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.useNativePurchaseFinishedListener
-- Decompile time: 22.30 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local completeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallback = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallback)
local FFlagLuaAppEnableNativePurchaseFinishedV2Signals = require(Parent.SharedFlags).FFlagLuaAppEnableNativePurchaseFinishedV2Signals

local function useNativePurchaseFinishedListenerLegacy(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: RobloxSubscriptionStore (val), React (val), PromptState (val)
    -- upvalues: completeRobloxSubscriptionUpsellFlow (val), FFlagLuaAppEnableNativePurchaseFinishedV2Signals (val)
    -- types: a1: function?, a2: function?, a3: function?, a4: function?
    local u10 = React.useRef((RobloxSubscriptionStore.get()))
    local v1 = {a1}
    local u16 = React.useMemo(
        function() -- Line: 25; upvalues: a1 (val)
            if a1 then
                return a1
            end

            return function() -- Line: 29
                return game:GetService("MarketplaceService").NativePurchaseFinishedWithLocalPlayer
            end
        end,
        v1
    )
    local v2 = {a2}
    local u22 = React.useMemo(
        function() -- Line: 35; upvalues: a2 (val)
            if a2 then
                return a2
            end

            return function() -- Line: 39
                return game:GetService("MarketplaceService").NativePurchaseFinished
            end
        end,
        v2
    )
    local v3 = {u16, u22, a3, a4}

    React.useEffect(
        function()
            -- Line: 46
            -- upvalues: u16 (val), u10 (val), PromptState (upval), completeRobloxSubscriptionUpsellFlow (upval)
            -- upvalues: u22 (val), FFlagLuaAppEnableNativePurchaseFinishedV2Signals (upval), a3 (val), a4 (val)
            local u5 = (u16()):Connect(function(a1, a2)
                -- Line: 48
                -- upvalues: u10 (upval), PromptState (upval), completeRobloxSubscriptionUpsellFlow (upval)
                local current = u10.current

                if current.getPromptState() == PromptState.SubscriptionPurchaseInProgress then
                    if a2 then
                        current.setDidTryPurchasing(true)
                        completeRobloxSubscriptionUpsellFlow()

                        return
                    end

                    current.setPromptState(PromptState.SubscriptionPurchaseUIReady)
                end
            end)
            local u11 = (u22()):Connect(function(a1, a2, a3)
                -- Line: 63
                -- upvalues: u10 (upval), PromptState (upval), completeRobloxSubscriptionUpsellFlow (upval)
                local current = u10.current

                if current.getPromptState() == PromptState.SubscriptionPurchaseInProgress then
                    if a3 then
                        current.setDidTryPurchasing(true)
                        completeRobloxSubscriptionUpsellFlow()

                        return
                    end

                    current.setPromptState(PromptState.SubscriptionPurchaseUIReady)
                end
            end)
            local u29 = nil
            local u44 = nil

            if FFlagLuaAppEnableNativePurchaseFinishedV2Signals then
                u29 = (if not a3 then game:GetService("MarketplaceService").NativePurchaseFinishedWithLocalPlayerV2 else a3()):Connect(function(a1, a2, a3)
                    -- Line: 85
                    -- upvalues: u10 (upval), PromptState (upval), completeRobloxSubscriptionUpsellFlow (upval)
                    local current = u10.current

                    if current.getPromptState() == PromptState.SubscriptionPurchaseInProgress then
                        if a2 then
                            current.setDidTryPurchasing(true)
                            completeRobloxSubscriptionUpsellFlow()

                            return
                        end

                        current.setPromptState(PromptState.SubscriptionPurchaseUIReady)
                    end
                end)
                u44 = (if not a4 then game:GetService("MarketplaceService").NativePurchaseFinishedV2 else a4()):Connect(function(a1, a2, a3, a4)
                    -- Line: 102
                    -- upvalues: u10 (upval), PromptState (upval), completeRobloxSubscriptionUpsellFlow (upval)
                    local current = u10.current

                    if current.getPromptState() == PromptState.SubscriptionPurchaseInProgress then
                        if a3 then
                            current.setDidTryPurchasing(true)
                            completeRobloxSubscriptionUpsellFlow()

                            return
                        end

                        current.setPromptState(PromptState.SubscriptionPurchaseUIReady)
                    end
                end)
            end

            return function() -- Line: 116; upvalues: u5 (val), u11 (val), u29 (ref), u44 (ref)
                if u5 then
                    u5:Disconnect()
                end

                if u11 then
                    u11:Disconnect()
                end

                if u29 then
                    u29:Disconnect()
                end

                if u44 then
                    u44:Disconnect()
                end
            end
        end,
        v3
    )
end

local function useNativePurchaseFinishedListenerWithCancelCallback(a1, a2, a3, a4, a5)
    -- Line: 141
    -- upvalues: RobloxSubscriptionStore (val), React (val), PromptState (val)
    -- upvalues: completeRobloxSubscriptionUpsellFlow (val), FFlagLuaAppEnableNativePurchaseFinishedV2Signals (val)
    -- types: a1: function?, a2: function?, a3: function?, a4: function?, a5: function?
    local u11 = React.useRef((RobloxSubscriptionStore.get()))
    local u15 = React.useRef(a3)
    u15.current = a3
    local v1 = {a1}
    local u21 = React.useMemo(
        function() -- Line: 153; upvalues: a1 (val)
            if a1 then
                return a1
            end

            return function() -- Line: 157
                return game:GetService("MarketplaceService").NativePurchaseFinishedWithLocalPlayer
            end
        end,
        v1
    )
    local v2 = {a2}
    local u27 = React.useMemo(
        function() -- Line: 163; upvalues: a2 (val)
            if a2 then
                return a2
            end

            return function() -- Line: 167
                return game:GetService("MarketplaceService").NativePurchaseFinished
            end
        end,
        v2
    )

    local function onNativePurchaseFinished(a1, a2)
        -- Line: 173
        -- upvalues: u11 (val), PromptState (upval), completeRobloxSubscriptionUpsellFlow (upval), u15 (val)
        -- types: a1: string, a2: boolean
        local current = u11.current

        if current.getPromptState() ~= PromptState.SubscriptionPurchaseInProgress then
            return
        end

        if a2 then
            current.setDidTryPurchasing(true)
            completeRobloxSubscriptionUpsellFlow()

            return
        end

        if u15.current then
            u15.current()
            return
        end

        current.setPromptState(PromptState.SubscriptionPurchaseUIReady)
    end

    local v3 = {u21, u27, a4, a5}

    React.useEffect(
        function()
            -- Line: 191
            -- upvalues: u21 (val), onNativePurchaseFinished (val), u27 (val)
            -- upvalues: FFlagLuaAppEnableNativePurchaseFinishedV2Signals (upval), a4 (val), a5 (val)
            local u5 = (u21()):Connect(function(a1, a2) -- Line: 193; upvalues: onNativePurchaseFinished (upval)
                onNativePurchaseFinished(a1, a2)
            end)
            local u11 = (u27()):Connect(function(a1, a2, a3) -- Line: 199; upvalues: onNativePurchaseFinished (upval)
                onNativePurchaseFinished(a2, a3)
            end)
            local u29 = nil
            local u44 = nil

            if FFlagLuaAppEnableNativePurchaseFinishedV2Signals then
                u29 = (if not a4 then game:GetService("MarketplaceService").NativePurchaseFinishedWithLocalPlayerV2 else a4()):Connect(function(a1, a2, a3)
                    -- Line: 212
                    -- upvalues: onNativePurchaseFinished (upval)
                    onNativePurchaseFinished(a1, a2)
                end)
                u44 = (if not a5 then game:GetService("MarketplaceService").NativePurchaseFinishedV2 else a5()):Connect(function(a1, a2, a3, a4)
                    -- Line: 221
                    -- upvalues: onNativePurchaseFinished (upval)
                    onNativePurchaseFinished(a2, a3)
                end)
            end

            return function() -- Line: 227; upvalues: u5 (val), u11 (val), u29 (ref), u44 (ref)
                if u5 then
                    u5:Disconnect()
                end

                if u11 then
                    u11:Disconnect()
                end

                if u29 then
                    u29:Disconnect()
                end

                if u44 then
                    u44:Disconnect()
                end
            end
        end,
        v3
    )
end

return function(a1, a2, a3, a4, a5)
    -- Line: 255
    -- upvalues: FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallback (val)
    -- upvalues: useNativePurchaseFinishedListenerWithCancelCallback (val)
    -- upvalues: useNativePurchaseFinishedListenerLegacy (val)
    -- types: a1: function?, a2: function?, a3: function?, a4: function?, a5: function?
    if FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallback then
        useNativePurchaseFinishedListenerWithCancelCallback(a1, a2, a3, a4, a5)
        return
    end

    useNativePurchaseFinishedListenerLegacy(a1, a2, a4, a5)
end