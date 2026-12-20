-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Selectors.getCombinedNameFromId
-- Decompile time: 1.29 ms

local getUserProfileFromId = require(script.Parent.getUserProfileFromId)
return function(a1, a2) -- Line: 3; upvalues: getUserProfileFromId (val)
    local v1 = getUserProfileFromId(a1, a2)

    if v1.names then
        return v1.names.combinedName
    end

    return nil
end