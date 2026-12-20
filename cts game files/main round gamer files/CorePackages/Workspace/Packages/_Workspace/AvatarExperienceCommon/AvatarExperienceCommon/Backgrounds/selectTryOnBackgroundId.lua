-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.selectTryOnBackgroundId
-- Decompile time: 2.18 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local AvatarExperienceModel = require(AvatarExperienceCommon.Parent.AvatarExperienceModel)
local FFlagAXTryOnBackgroundRespectsSelection = require(AvatarExperienceCommon.Parent.AvatarExperienceFlags).FFlagAXTryOnBackgroundRespectsSelection
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local AvatarBackground = (require(AvatarExperienceCommon.Constants)).ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground

return function(a1)
    -- Line: 17
    -- upvalues: FFlagAXTryOnBackgroundRespectsSelection (val), ItemTypeEnum (val), AvatarBackground (val)
    local v1
    local AvatarExperience = a1 and a1.AvatarExperience or a1
    local AvatarScene = AvatarExperience and AvatarExperience.AvatarScene
    local OutfitTryOn = AvatarScene
        and AvatarScene.OutfitTryOn and AvatarScene.OutfitTryOn.TryOnItems

    if not OutfitTryOn then
        return nil
    end

    local v2 = nil
    local v3 = nil

    for i, j in OutfitTryOn, v2, v3 do
        if not j.isUnequipped then
            if FFlagAXTryOnBackgroundRespectsSelection
                and j.selectedInTryOnManager == false
                and j.lookId ~= nil then
                continue
            end

            if j.itemType == ItemTypeEnum.Asset and j.itemSubType == AvatarBackground then
                v1 = tonumber(j.itemId)

                if v1 then
                    return v1
                end
            end
        end
    end

    return nil
end