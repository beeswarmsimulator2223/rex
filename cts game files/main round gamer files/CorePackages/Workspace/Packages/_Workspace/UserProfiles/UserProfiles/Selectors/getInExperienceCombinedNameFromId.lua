-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Selectors.getInExperienceCombinedNameFromId
-- Decompile time: 0.50 ms

local getUserProfileFromId = require(script.Parent.getUserProfileFromId)
return function(a1, a2) -- Line: 3; upvalues: getUserProfileFromId (val)
    local v1 = getUserProfileFromId(a1, a2)

    if v1.names then
        return v1.names.inExperienceCombinedName
    end

    return nil
end