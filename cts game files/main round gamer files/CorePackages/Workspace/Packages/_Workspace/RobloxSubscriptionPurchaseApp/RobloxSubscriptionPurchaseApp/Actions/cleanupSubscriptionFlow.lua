-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Actions.cleanupSubscriptionFlow
-- Decompile time: 0.79 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)

return function() -- Line: 5; upvalues: RobloxSubscriptionStore (val)
    RobloxSubscriptionStore.get().triggerUnmountUI()
    RobloxSubscriptionStore.cleanup()
end