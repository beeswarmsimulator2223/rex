-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.BuildContentRating.getBuildContentRatingStore
-- Decompile time: 0.78 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Signals = require(DataHydration.Parent.Signals)
local createBuildContentRatingStore = require(script.Parent.createBuildContentRatingStore)

return Signals.createComputed(function() -- Line: 6; upvalues: createBuildContentRatingStore (val)
    return createBuildContentRatingStore()
end)