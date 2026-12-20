-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Navigator.getActiveChildNavigationOptionsSafely
-- Decompile time: 1.93 ms

local Parent = (script:FindFirstAncestor("FriendsLanding")).Parent
local RoactNavigation = require(Parent.RoactNavigation)

local function getUpdatedNavigation(a1) -- Line: 16
    local v1 = a1._dangerouslyGetParent()
    return v1
        and a1.state
            and a1.state.key and v1.getChildNavigation(a1.state.key)
        or a1
end

return function(a1) -- Line: 31; upvalues: RoactNavigation (val)
    local v1 = a1._dangerouslyGetParent()
    return RoactNavigation.getActiveChildNavigationOptions(v1 and a1.state and a1.state.key and v1.getChildNavigation(a1.state.key) or a1)
end