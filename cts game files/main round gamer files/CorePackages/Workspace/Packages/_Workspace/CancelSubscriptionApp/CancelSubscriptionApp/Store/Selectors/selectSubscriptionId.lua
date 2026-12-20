-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Store.Selectors.selectSubscriptionId
-- Decompile time: 0.59 ms

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
require(CancelSubscriptionApp.Store.Types)

return function(a1) -- Line: 7
    return a1.subscriptionId
end