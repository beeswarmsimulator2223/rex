-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Store.Actions.CancelSubscriptionSucceeded
-- Decompile time: 0.51 ms

return require((script:FindFirstAncestor("CancelSubscriptionApp")).Parent.Rodux).makeActionCreator(
    "CancelSubscriptionSucceeded",
    function(a1) -- Line: 10; types: a1: string
        return {subscriptionId = a1}
    end
)