-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.createHumanoidDescriptionAccessoryInfo
-- Decompile time: 0.94 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Constants = require(AvatarExperienceCommon.Constants)

require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)
require(AvatarExperienceCommon.Types.CommonTypes)

return function(a1, a2, a3) -- Line: 27; upvalues: Constants (val); types: a3: table
    local v1 = tonumber(a2)
    assert(v1 ~= nil, "assetIdAsNumber is not nil. Silence type checker.")

    local v2 = a3 or {}
    local v3 = {AssetId = v1, Order = v2.order}
    local type = v2.type or Constants.ASSET_TYPE_TO_ACCESSORY_TYPE[a1]
    v3.AccessoryType = type
    v3.IsLayered = v2.isLayered
    v3.Position = v2.position
    v3.Rotation = v2.rotation
    v3.Scale = v2.scale

    return v3
end