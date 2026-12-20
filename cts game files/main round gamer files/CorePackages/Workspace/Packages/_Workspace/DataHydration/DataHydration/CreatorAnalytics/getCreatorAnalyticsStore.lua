-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAnalytics.getCreatorAnalyticsStore
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createCreatorAnalyticsStore = require(script.Parent.createCreatorAnalyticsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createCreatorAnalyticsStore (val)
    return createCreatorAnalyticsStore()
end)