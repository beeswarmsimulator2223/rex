-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.setAvatarEffectDescriptions
-- Decompile time: 1.38 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local SPAWN_EFFECT_ASSET_TYPE_ID_STRING = require(AvatarExperienceCommon.Constants).SPAWN_EFFECT_ASSET_TYPE_ID_STRING

return function(a1, a2)
    -- Line: 11
    -- upvalues: SPAWN_EFFECT_ASSET_TYPE_ID_STRING (val)
    -- types: a1: userdata, a2: table
    local AvatarEffectDescription

    for i, j in a1:GetChildren() do
        if j:IsA("AvatarEffectDescription") then
            j:Destroy()
        end
    end

    for k in a2[SPAWN_EFFECT_ASSET_TYPE_ID_STRING] or {} do
        AvatarEffectDescription = Instance.new("AvatarEffectDescription")
        AvatarEffectDescription.AssetId = tonumber(k)
        AvatarEffectDescription.EffectType = Enum.AvatarEffectType.Spawn
        AvatarEffectDescription.Parent = a1
    end
end