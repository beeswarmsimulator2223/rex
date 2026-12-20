-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Hooks.useNavigation
-- Decompile time: 0.88 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)

require(AvatarWorkshop.Navigation.NavigationTypes)

return function() -- Line: 11; upvalues: React (val), RoactNavigation (val)
    return React.useContext(RoactNavigation.Context)
end