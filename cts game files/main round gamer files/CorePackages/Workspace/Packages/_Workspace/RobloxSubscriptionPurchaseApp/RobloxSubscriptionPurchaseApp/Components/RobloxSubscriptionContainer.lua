-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.RobloxSubscriptionContainer
-- Decompile time: 8.11 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local completeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local SignalsReact = require(Parent.SignalsReact)
local useNativePurchaseFinishedListener = require(RobloxSubscriptionPurchaseApp.Hooks.useNativePurchaseFinishedListener)
local useRobloxSubscriptionChangedListener = require(RobloxSubscriptionPurchaseApp.Hooks.useRobloxSubscriptionChangedListener)
local useSubscriptionPollingTimeoutGuard = require(RobloxSubscriptionPurchaseApp.Hooks.useSubscriptionPollingTimeoutGuard)
local useMembershipConfigChangePoller = require(RobloxSubscriptionPurchaseApp.Hooks.useMembershipConfigChangePoller)
local FFlagPlusMembershipConfigChangeCheck = require(Parent.SharedFlags).FFlagPlusMembershipConfigChangeCheck
local FFlagOnboardingSheetLayout = require(Parent.SharedFlags).FFlagOnboardingSheetLayout
local FFlagRobloxPlusSheetLayoutOptions = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)
local Sheet = Foundation.Sheet
local DialogSize = Foundation.Enums.DialogSize
local BlackbirdSheetContent = require(script.Parent.BlackbirdSheetContent)
local ErrorSheetContent = require(script.Parent.ErrorSheetContent)
local u68 = {[PromptState.Error] = true}
local u71 = {
    [PromptState.SubscriptionPurchaseUIReady] = true,
    [PromptState.SubscriptionPurchaseInProgress] = true,
    [PromptState.SubscriptionStatusPolling] = true,
    [PromptState.Error] = true,
}

return function()
    -- Line: 51
    -- upvalues: RobloxSubscriptionStore (val), SignalsReact (val), useNativePurchaseFinishedListener (val)
    -- upvalues: useRobloxSubscriptionChangedListener (val), useSubscriptionPollingTimeoutGuard (val)
    -- upvalues: FFlagPlusMembershipConfigChangeCheck (val), useMembershipConfigChangePoller (val)
    -- upvalues: FFlagRobloxPlusSheetLayoutOptions (val), BlackbirdSheetContent (val), ErrorSheetContent (val)
    -- upvalues: u68 (val), u71 (val), React (val), Sheet (val), completeRobloxSubscriptionUpsellFlow (val)
    -- upvalues: DialogSize (val), FFlagOnboardingSheetLayout (val)
    local v1
    local v2 = RobloxSubscriptionStore.get()
    local v3 = SignalsReact.useSignalState(v2.getPromptState)

    useNativePurchaseFinishedListener()
    useRobloxSubscriptionChangedListener()
    useSubscriptionPollingTimeoutGuard()

    if FFlagPlusMembershipConfigChangeCheck then
        useMembershipConfigChangePoller()
    end

    local v4 = if not FFlagRobloxPlusSheetLayoutOptions then
        nil
    else
        SignalsReact.useSignalState(v2.getPurchaseUIOptions)
    local v5 = BlackbirdSheetContent()
    local v6 = ErrorSheetContent()
    local v7 = if u68[v3] ~= true then v5 else v6

    if not (u71[v3] == true) then
        v1 = nil
    else
        local createElement = React.createElement
        local Root = Sheet.Root
        local v8 = {
            preferCenterSheet = true,
            onClose = function() -- Line: 77; upvalues: completeRobloxSubscriptionUpsellFlow (upval)
                completeRobloxSubscriptionUpsellFlow()
            end,
        }
        local sheetSize = if not FFlagRobloxPlusSheetLayoutOptions then
            DialogSize.Medium
        else
            if not v4 then
                DialogSize.Medium
            else
                if not v4.sheetSize then
                    DialogSize.Medium
                else
                    if u68[v3] then DialogSize.Medium else v4.sheetSize
        v8.size = sheetSize
        v1 = createElement(
            Root,
            v8,
            {
                Header = v7.Header,
                FullBleed = if not FFlagOnboardingSheetLayout then nil else v7.FullBleed,
                Content = v7.Content,
                Actions = v7.Actions,
            }
        )
            or nil
    end

    return v1
end