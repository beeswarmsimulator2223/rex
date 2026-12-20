-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Utils.foldProviders
-- Decompile time: 0.66 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Roact = require(FriendsLanding.dependencies).Roact

return function(a1, a2) -- Line: 6; upvalues: Roact (val)
    local v1 = a1

    for i, j in a2 do
        v1 = Roact.createElement(
            j[1],
            j[2],
            {v1}
        )
    end

    return v1
end