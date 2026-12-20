-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.isLayeredClothingAssetType
-- Decompile time: 0.52 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Constants = require(AvatarExperienceCommon.Constants)

return function(a1) -- Line: 7; upvalues: Constants (val); types: a1: string
    return Constants.LAYERED_ASSET_TYPES[a1] ~= nil
end