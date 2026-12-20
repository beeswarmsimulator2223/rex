-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectDefaultTryOnBodyColors
-- Decompile time: 2.24 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Constants = require(AvatarExperienceCommon.Constants)

return function(a1) -- Line: 4; upvalues: Constants (val)
    local v1, v2
    local OutfitTryOn = a1.AvatarExperience.AvatarScene.OutfitTryOn
    local OutfitInfos = a1.AvatarExperience.AvatarEditor.OutfitInfos
    local OutfitIdMap = OutfitTryOn.OutfitIdMap

    for i, j in OutfitTryOn.TryOnItems do
        if OutfitIdMap
            and j.itemType == "Bundle"
            and j.itemSubType == Constants.BODY_BUNDLE_TYPE_ID
            and j.receivedBundleInfo then
            v2 = OutfitIdMap[j.itemId]
            v1 = if not v2 then nil else OutfitInfos[v2]

            if v1 then
                return v1.bodyColor3s
            end

            return nil
        end
    end

    return nil
end