-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.DeveloperSubscription.getDeveloperSubscriptionStore
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createDeveloperSubscriptionStore = require(script.Parent.createDeveloperSubscriptionStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createDeveloperSubscriptionStore (val)
    return createDeveloperSubscriptionStore()
end)