-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.getActiveRoute
-- Decompile time: 0.89 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
require(AvatarWorkshop.Navigation.NavigationTypes)

return function(a1) -- Line: 5
    return a1.state.routes[a1.state.index]
end