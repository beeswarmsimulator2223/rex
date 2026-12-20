-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.isMakeupAssetType
-- Decompile time: 0.61 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Constants = require(AvatarExperienceCommon.Constants)

return function(a1) -- Line: 7; upvalues: Constants (val); types: a1: string
    return Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[a1] ~= nil
end