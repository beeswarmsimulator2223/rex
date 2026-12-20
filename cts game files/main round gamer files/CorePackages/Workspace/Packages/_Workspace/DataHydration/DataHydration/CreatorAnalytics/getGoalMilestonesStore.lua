-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAnalytics.getGoalMilestonesStore
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createGoalMilestonesStore = require(script.Parent.createGoalMilestonesStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createGoalMilestonesStore (val)
    return createGoalMilestonesStore()
end)