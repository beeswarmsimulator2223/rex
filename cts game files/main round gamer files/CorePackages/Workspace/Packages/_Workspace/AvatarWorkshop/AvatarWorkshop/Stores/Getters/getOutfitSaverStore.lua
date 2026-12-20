-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Getters.getOutfitSaverStore
-- Decompile time: 2.34 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Signals = require(Parent.Signals)
local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
local Screens = require(AvatarWorkshop.Navigation.Screens)
local createOutfitSaverStore = require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)
local getInventoryPageStore = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)

return Signals.createComputed(function()
    -- Line: 11
    -- upvalues: createOutfitSaverStore (val), getInventoryPageStore (val), InventoryPagesData (val), Screens (val)
    return createOutfitSaverStore({
        onOutfitCreated = function() -- Line: 14; upvalues: getInventoryPageStore (upval), InventoryPagesData (upval), Screens (upval)
            getInventoryPageStore(InventoryPagesData[Screens.Inventory.Avatars]).refresh()
        end,
    })
end)