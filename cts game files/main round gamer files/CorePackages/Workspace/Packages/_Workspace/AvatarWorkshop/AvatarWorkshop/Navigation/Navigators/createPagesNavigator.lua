-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.Navigators.createPagesNavigator
-- Decompile time: 1.17 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
require(Parent.React)

local RoactNavigation = require(Parent.RoactNavigation)

return function(a1, a2, a3) -- Line: 23; upvalues: RoactNavigation (val); types: a2: table, a3: table?
    return RoactNavigation.createNavigator(
        a1,
        RoactNavigation.SwitchRouter(
            a2,
            {initialRouteName = if not a3 then nil else a3.initialRouteName}
        ),
        {}
    )
end