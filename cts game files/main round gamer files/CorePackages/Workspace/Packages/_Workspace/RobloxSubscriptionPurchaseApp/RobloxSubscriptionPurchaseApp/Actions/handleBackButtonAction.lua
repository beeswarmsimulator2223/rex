-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Actions.handleBackButtonAction
-- Decompile time: 0.93 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local cleanupSubscriptionFlow = require(RobloxSubscriptionPurchaseApp.Actions.cleanupSubscriptionFlow)

return function() -- Line: 6; upvalues: RobloxSubscriptionStore (val), cleanupSubscriptionFlow (val)
    RobloxSubscriptionStore.get().triggerOnBackButtonActivated()
    cleanupSubscriptionFlow()
end