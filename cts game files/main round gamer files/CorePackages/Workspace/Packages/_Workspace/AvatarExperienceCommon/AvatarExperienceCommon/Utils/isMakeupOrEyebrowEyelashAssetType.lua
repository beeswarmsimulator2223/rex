-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.isMakeupOrEyebrowEyelashAssetType
-- Decompile time: 0.72 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Constants = require(AvatarExperienceCommon.Constants)
local u8 = {
    [Constants.ASSET_TYPE_NAME_TO_ID_STRING.EyebrowAccessory] = true,
    [Constants.ASSET_TYPE_NAME_TO_ID_STRING.EyelashAccessory] = true,
}

return function(a1) -- Line: 12; upvalues: Constants (val), u8 (val); types: a1: string
    local v1 = true

    if Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[a1] == nil then
        v1 = u8[a1] == true
    end

    return v1
end