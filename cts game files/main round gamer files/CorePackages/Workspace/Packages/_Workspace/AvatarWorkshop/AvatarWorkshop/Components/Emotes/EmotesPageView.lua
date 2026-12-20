-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Emotes.EmotesPageView
-- Decompile time: 1.26 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local InventoryGridView = require(AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridView)
local ItemSlotsLayout = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayout)
local Screens = require(AvatarWorkshop.Navigation.Screens)

require(script.Parent.EmotesPageTypes)

return function(a1) -- Line: 16; upvalues: React (val), ItemSlotsLayout (val), Screens (val), InventoryGridView (val)
    return React.createElement(
        ItemSlotsLayout,
        {
            slots = a1.slots,
            activeSlotIds = a1.activeSlotIds,
            onSlotActivated = a1.onSlotActivated,
            testId = ("--avatar-workshop-slots-%*"):format(Screens.Inventory.Emotes),
        },
        {Grid = React.createElement(InventoryGridView, a1.grid)}
    )
end