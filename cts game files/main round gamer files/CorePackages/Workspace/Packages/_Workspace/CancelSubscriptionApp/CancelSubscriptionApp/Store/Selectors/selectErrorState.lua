-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Store.Selectors.selectErrorState
-- Decompile time: 0.85 ms

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
require(CancelSubscriptionApp.Store.Types)
require(CancelSubscriptionApp.Enums.ErrorStateEnum)

return function(a1) -- Line: 8
    return a1.errorState
end