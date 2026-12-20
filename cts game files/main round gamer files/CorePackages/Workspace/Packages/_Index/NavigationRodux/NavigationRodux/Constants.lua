-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Constants
-- Decompile time: 0.52 ms

local Parent = (script:FindFirstAncestor("NavigationRodux")).Parent
return {
    TempRnSwitchNavigatorName = "RootSwitchNavigator",
    HomeContainerName = if not require(Parent.SharedFlags).FFlagAppIaHomeSubTab then nil else "HomeContainer",
}