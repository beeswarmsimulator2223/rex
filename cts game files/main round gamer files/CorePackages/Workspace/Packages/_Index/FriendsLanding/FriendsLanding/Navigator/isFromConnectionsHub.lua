-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Navigator.isFromConnectionsHub
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("FriendsLanding")).Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

return function(a1) -- Line: 6; upvalues: AppPage (val)
    local v1 = a1._dangerouslyGetParent()

    if v1 then
        local v2 = v1._dangerouslyGetParent()

        if v2 then
            return v2.state.routeName == AppPage.CoHubMyConnections
        end
    end

    return false
end