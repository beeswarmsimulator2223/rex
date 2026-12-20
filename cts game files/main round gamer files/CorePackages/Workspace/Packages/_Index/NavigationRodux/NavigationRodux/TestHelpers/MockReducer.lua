-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.TestHelpers.MockReducer
-- Decompile time: 1.02 ms

local Parent = (script:FindFirstAncestor("NavigationRodux")).Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 8; upvalues: Cryo (val)
    local v1 = a1 or {Navigation = {}}

    if a2.type ~= "ApplySetNavigationLocked"
        or v1.Navigation.lockNavigationActions == a2.locked then
        return v1
    end

    return {
        Navigation = Cryo.Dictionary.join(
            v1.Navigation,
            {lockNavigationActions = a2.locked or false}
        ),
    }
end