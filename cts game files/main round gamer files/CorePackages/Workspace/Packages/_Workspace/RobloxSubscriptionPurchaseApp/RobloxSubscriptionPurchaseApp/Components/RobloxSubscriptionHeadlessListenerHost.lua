-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.RobloxSubscriptionHeadlessListenerHost
-- Decompile time: 3.02 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local completeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local useNativePurchaseFinishedListener = require(RobloxSubscriptionPurchaseApp.Hooks.useNativePurchaseFinishedListener)
local FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallback = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallback)
local useRobloxSubscriptionChangedListener = require(RobloxSubscriptionPurchaseApp.Hooks.useRobloxSubscriptionChangedListener)
local useSubscriptionPollingTimeoutGuard = require(RobloxSubscriptionPurchaseApp.Hooks.useSubscriptionPollingTimeoutGuard)
local useMembershipConfigChangePoller = require(RobloxSubscriptionPurchaseApp.Hooks.useMembershipConfigChangePoller)
local FFlagPlusMembershipConfigChangeCheck = require(Parent.SharedFlags).FFlagPlusMembershipConfigChangeCheck
local useHeadlessSubscriptionErrorCompletion = require(RobloxSubscriptionPurchaseApp.Hooks.useHeadlessSubscriptionErrorCompletion)

return function()
    -- Line: 18
    -- upvalues: FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallback (val)
    -- upvalues: useNativePurchaseFinishedListener (val), completeRobloxSubscriptionUpsellFlow (val)
    -- upvalues: useRobloxSubscriptionChangedListener (val), useSubscriptionPollingTimeoutGuard (val)
    -- upvalues: FFlagPlusMembershipConfigChangeCheck (val), useMembershipConfigChangePoller (val)
    -- upvalues: useHeadlessSubscriptionErrorCompletion (val)
    if not FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallback then
        useNativePurchaseFinishedListener()
    else
        useNativePurchaseFinishedListener(
            nil,
            nil,
            function() -- Line: 20; upvalues: completeRobloxSubscriptionUpsellFlow (upval)
                completeRobloxSubscriptionUpsellFlow()
            end
        )
    end

    useRobloxSubscriptionChangedListener()
    useSubscriptionPollingTimeoutGuard()

    if FFlagPlusMembershipConfigChangeCheck then
        useMembershipConfigChangePoller()
    end

    useHeadlessSubscriptionErrorCompletion()

    return nil
end