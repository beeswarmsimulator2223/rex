-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildModelSelectionStore
-- Decompile time: 0.90 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Signals = require(Parent.Signals)
local DataHydrationUtils = require(Parent.DataHydration).DataHydrationUtils
local createBuildModelSelectionStore = require(script.createBuildModelSelectionStore)

return Signals.createComputed(function()
    -- Line: 8
    -- upvalues: createBuildModelSelectionStore (val), DataHydrationUtils (val)
    return createBuildModelSelectionStore(if not (0 < game.GameId) then nil else DataHydrationUtils.getLocalPlayerUserId())
end)