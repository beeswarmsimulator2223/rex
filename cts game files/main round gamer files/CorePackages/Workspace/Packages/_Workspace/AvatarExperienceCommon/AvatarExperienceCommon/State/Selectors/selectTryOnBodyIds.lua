-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectTryOnBodyIds
-- Decompile time: 1.44 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ItemTypeEnum = require(AvatarExperienceCommon.Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local Constants = require(AvatarExperienceCommon.Constants)

local function getBodiesInTryOns(a1) -- Line: 7; upvalues: ItemTypeEnum (val), Constants (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j.itemType == ItemTypeEnum.Bundle
            and j.itemSubType == Constants.BODY_BUNDLE_TYPE_ID then
            table.insert(v1, j.itemId)
        end
    end

    return v1
end

return function(a1) -- Line: 20; upvalues: getBodiesInTryOns (val)
    local OutfitTryOn = a1.AvatarExperience.AvatarScene.OutfitTryOn

    if OutfitTryOn and OutfitTryOn.TryOnItems then
        return (getBodiesInTryOns(OutfitTryOn.TryOnItems))
    end

    return {}
end