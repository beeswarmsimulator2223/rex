-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PinnedOutfit.getPinnedOutfitStore
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createPinnedOutfitStore = require(script.Parent.createPinnedOutfitStore)

return Signals.createComputed(function() -- Line: 9; upvalues: createPinnedOutfitStore (val)
    return createPinnedOutfitStore()
end)