-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Selectors.getUserProfileFromId
-- Decompile time: 1.34 ms

local Parent = (script:FindFirstAncestor("UserProfiles")).Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 5; upvalues: Cryo (val)
    return a1.userProfiles[(Cryo.List.findWhere(
        a1.userProfiles,
        function(a1, a2_2) -- Line: 6; upvalues: a2 (val)
            return a1.id == tostring(a2)
        end
    ))]
        or {}
end