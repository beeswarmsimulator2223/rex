-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Actions.resetPerFlowState
-- Decompile time: 0.78 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)

return function() -- Line: 10; upvalues: RobloxSubscriptionStore (val)
    RobloxSubscriptionStore.get().setMembershipConfigSnapshot(nil)
end