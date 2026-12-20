-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.useHeadlessSubscriptionErrorCompletion
-- Decompile time: 1.61 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local completeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)

return function()
    -- Line: 14
    -- upvalues: RobloxSubscriptionStore (val), SignalsReact (val), React (val), PromptState (val)
    -- upvalues: completeRobloxSubscriptionUpsellFlow (val)
    local u6 = SignalsReact.useSignalState((RobloxSubscriptionStore.get()).getPromptState)
    local v1 = {u6}

    React.useEffect(
        function() -- Line: 18; upvalues: u6 (val), PromptState (upval), completeRobloxSubscriptionUpsellFlow (upval)
            if u6 == PromptState.Error then
                completeRobloxSubscriptionUpsellFlow()
            end
        end,
        v1
    )
end