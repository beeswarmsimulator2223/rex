-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Getters.getSaveAvatarFlowStore
-- Decompile time: 1.12 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Signals = require(Parent.Signals)
local createSaveAvatarFlowStore = require(AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore)
local getWornOutfitStore = require(AvatarWorkshop.Stores.Getters.getWornOutfitStore)
local getOutfitSaverStore = require(AvatarWorkshop.Stores.Getters.getOutfitSaverStore)

return Signals.createComputed(function()
    -- Line: 10
    -- upvalues: createSaveAvatarFlowStore (val), getOutfitSaverStore (val), getWornOutfitStore (val)
    return createSaveAvatarFlowStore({outfitSaverStore = getOutfitSaverStore(false), wornOutfitStore = getWornOutfitStore(false)})
end)