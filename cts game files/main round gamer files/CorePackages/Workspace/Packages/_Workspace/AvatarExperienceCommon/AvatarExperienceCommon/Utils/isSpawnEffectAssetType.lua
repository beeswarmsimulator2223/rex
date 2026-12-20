-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.isSpawnEffectAssetType
-- Decompile time: 0.67 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Constants = require(AvatarExperienceCommon.Constants)

return function(a1) -- Line: 4; upvalues: Constants (val); types: a1: string
    return a1 == Constants.SPAWN_EFFECT_ASSET_TYPE_ID_STRING
end