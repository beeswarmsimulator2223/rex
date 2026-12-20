-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Selectors.getUsernameFromId
-- Decompile time: 4.36 ms

local getUserProfileFromId = require(script.Parent.getUserProfileFromId)
return function(a1, a2) -- Line: 3; upvalues: getUserProfileFromId (val)
    local v1 = getUserProfileFromId(a1, a2)

    if v1.names then
        return v1.names.username
    end

    return nil
end