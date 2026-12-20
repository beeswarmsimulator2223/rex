-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Store.Actions.CancelSubscriptionStarted
-- Decompile time: 0.49 ms

return require((script:FindFirstAncestor("CancelSubscriptionApp")).Parent.Rodux).makeActionCreator(
    "CancelSubscriptionStarted",
    function(a1, a2) -- Line: 11; types: a1: string, a2: string
        return {subscriptionId = a1, expirationDate = a2}
    end
)