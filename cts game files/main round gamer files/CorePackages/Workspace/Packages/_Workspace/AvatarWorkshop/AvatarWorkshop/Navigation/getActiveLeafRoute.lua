-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.getActiveLeafRoute
-- Decompile time: 1.74 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
require(AvatarWorkshop.Navigation.NavigationTypes)

return function(a1) -- Line: 6
    local v1 = a1.routes[a1.index]

    while v1.routes do
        if not v1.index then
            break
        end

        v1 = v1.routes[v1.index]
    end

    return v1
end