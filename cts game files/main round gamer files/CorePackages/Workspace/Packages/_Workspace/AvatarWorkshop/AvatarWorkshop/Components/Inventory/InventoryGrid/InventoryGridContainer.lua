-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridContainer
-- Decompile time: 1.82 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)

require(AvatarWorkshop.Constants.InventoryPagesData)

local useNavigation = require(AvatarWorkshop.Hooks.useNavigation)
require(script.Parent.InventoryGridTypes)

local InventoryGridView = require(script.Parent.InventoryGridView)
local useInventoryGridViewModel = require(script.Parent.useInventoryGridViewModel)

return function(a1)
    -- Line: 18
    -- upvalues: useNavigation (val), useInventoryGridViewModel (val), React (val), InventoryGridView (val)
    return React.createElement(
        InventoryGridView,
        (useInventoryGridViewModel({pageData = useNavigation().getParam("pageData")}))
    )
end