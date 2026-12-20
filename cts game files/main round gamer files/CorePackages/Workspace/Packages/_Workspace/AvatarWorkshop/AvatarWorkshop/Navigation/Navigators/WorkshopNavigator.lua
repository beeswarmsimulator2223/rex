-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.Navigators.WorkshopNavigator
-- Decompile time: 3.65 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Screens = require(AvatarWorkshop.Navigation.Screens)
local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
local WorkshopNavigatorView = require(AvatarWorkshop.Navigation.NavigatorViews.WorkshopNavigatorView)
local InventoryGridContainer = require(AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridContainer)
local CustomizeActionBar = require(AvatarWorkshop.Components.ActionBars.CustomizeActionBar)
local YourAvatarsActionBar = require(AvatarWorkshop.Components.ActionBars.YourAvatarsActionBar)
local createPagesNavigator = require(script.Parent.createPagesNavigator)
local InventoryNavigator = require(script.Parent.InventoryNavigator)
local v1 = {}
local v2 = {}
v2[Screens.Workshop.YourAvatars] = {
    screen = InventoryGridContainer,
    params = {pageData = InventoryPagesData[Screens.Inventory.Avatars]},
    navigationOptions = {actionBar = YourAvatarsActionBar},
}
local v3 = {
    [Screens.Workshop.Customize] = {screen = InventoryNavigator, navigationOptions = {actionBar = CustomizeActionBar}},
}
v1[1] = v2
v1[2] = v3

return createPagesNavigator(WorkshopNavigatorView, v1)