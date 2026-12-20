-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.useNavigation
-- Decompile time: 0.49 ms

local Parent = script:FindFirstAncestor("Navigation").Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)

return function() -- Line: 11; upvalues: React (val), RoactNavigation (val)
    return React.useContext(RoactNavigation.Context)
end