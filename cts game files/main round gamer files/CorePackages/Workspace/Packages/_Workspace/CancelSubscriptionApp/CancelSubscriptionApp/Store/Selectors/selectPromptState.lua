-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Store.Selectors.selectPromptState
-- Decompile time: 1.01 ms

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
require(CancelSubscriptionApp.Store.Types)
require(CancelSubscriptionApp.Enums.CancelUserSubscriptionAsyncPromptStateEnum)

return function(a1) -- Line: 8
    return a1.promptState
end