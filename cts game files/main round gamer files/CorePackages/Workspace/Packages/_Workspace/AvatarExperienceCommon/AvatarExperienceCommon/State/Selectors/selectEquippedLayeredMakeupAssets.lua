-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectEquippedLayeredMakeupAssets
-- Decompile time: 2.02 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Constants = require(AvatarExperienceCommon.Constants)

return function(a1) -- Line: 5; upvalues: Constants (val)
    local EquippedAssets = a1.AvatarExperience.AvatarEditor.Character.EquippedAssets

    if EquippedAssets == nil then
        return {}
    end

    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE, v2, v3 do
        if EquippedAssets[i] then
            for k, n in EquippedAssets[i] do
                table.insert(v1, n)
            end
        end
    end

    return v1
end