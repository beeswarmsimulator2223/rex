-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Store.Actions.CancelSubscriptionFailed
-- Decompile time: 0.78 ms

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp.Parent
local Rodux = require(Parent.Rodux)

require(CancelSubscriptionApp.Enums.ErrorStateEnum)

return Rodux.makeActionCreator(
    "CancelSubscriptionFailed",
    function(a1, a2) -- Line: 15; types: a2: string
        return {errorState = a1, subscriptionId = a2}
    end
)