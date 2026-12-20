-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Getters.getWornOutfitStore
-- Decompile time: 1.02 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Signals = require(Parent.Signals)
local createWornOutfitStore = require(AvatarWorkshop.Stores.Creators.createWornOutfitStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createWornOutfitStore (val)
    return createWornOutfitStore()
end)