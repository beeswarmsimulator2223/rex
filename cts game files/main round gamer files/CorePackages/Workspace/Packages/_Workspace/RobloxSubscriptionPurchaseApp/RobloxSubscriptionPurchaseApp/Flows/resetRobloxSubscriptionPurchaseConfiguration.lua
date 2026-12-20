-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flows.resetRobloxSubscriptionPurchaseConfiguration
-- Decompile time: 13.72 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)

return function() -- Line: 5; upvalues: RobloxSubscriptionStore (val)
    local v1 = RobloxSubscriptionStore.get()
    v1.setPurchaseUIOptions({})
    v1.setPurchaseFlowOptions({})
    v1.setOnFlowComplete(nil)
    v1.setOnBackButtonActivated(nil)
    v1.setOnCtaOverride(nil)
end