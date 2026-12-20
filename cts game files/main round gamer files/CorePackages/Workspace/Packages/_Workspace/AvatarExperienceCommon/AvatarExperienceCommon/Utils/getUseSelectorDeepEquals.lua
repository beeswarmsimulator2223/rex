-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getUseSelectorDeepEquals
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local tutils = require(Parent.tutils)

return function() -- Line: 6; upvalues: tutils (val)
    return tutils.deepEqual
end