-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.BuildGameCards.getBuildGameCardsStore
-- Decompile time: 0.66 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Signals = require(DataHydration.Parent.Signals)
local createBuildGameCardsStore = require(script.Parent.createBuildGameCardsStore)

return Signals.createComputed(function() -- Line: 7; upvalues: createBuildGameCardsStore (val)
    return createBuildGameCardsStore()
end)