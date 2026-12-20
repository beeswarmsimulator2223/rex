-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Selectors.getPlatformProfileIdFromId
-- Decompile time: 0.41 ms

local getUserProfileFromId = require(script.Parent.getUserProfileFromId)
return function(a1, a2) -- Line: 3; upvalues: getUserProfileFromId (val)
    return getUserProfileFromId(a1, a2).platformProfileId
end