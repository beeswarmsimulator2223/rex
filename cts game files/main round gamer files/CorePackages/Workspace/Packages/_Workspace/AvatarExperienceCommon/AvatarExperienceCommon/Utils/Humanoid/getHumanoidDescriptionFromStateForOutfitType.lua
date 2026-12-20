-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.getHumanoidDescriptionFromStateForOutfitType
-- Decompile time: 8.55 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local mutedError = require(Parent.Loggers).mutedError
local HUMANOID_DESCRIPTION_SCALE_TO_NAME = require(AvatarExperienceCommon.Constants).HUMANOID_DESCRIPTION_SCALE_TO_NAME
local setHumanoidDescriptionColorsFromBodyColor3s = require(script.Parent.setHumanoidDescriptionColorsFromBodyColor3s)
local setMakeupDescriptions = require(script.Parent.setMakeupDescriptions)
local createHumanoidDescriptionAccessoryInfo = require(script.Parent.createHumanoidDescriptionAccessoryInfo)
local isMakeupAssetType = require(AvatarExperienceCommon.Utils.isMakeupAssetType)
local isSpawnEffectAssetType = require(AvatarExperienceCommon.Utils.isSpawnEffectAssetType)
local isValidAssetTypeForOutfitType = require(AvatarExperienceCommon.Utils.isValidAssetTypeForOutfitType)
local Constants = require(AvatarExperienceCommon.Constants)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagHeadRefinementFacialAnimationToggle = AvatarExperienceFlags.FFlagHeadRefinementFacialAnimationToggle
local FFlagAXSpawnEffectSaveRoundTrip = AvatarExperienceFlags.FFlagAXSpawnEffectSaveRoundTrip

require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)

return function(a1, a2)
    -- Line: 22
    -- upvalues: isValidAssetTypeForOutfitType (val), Constants (val), createHumanoidDescriptionAccessoryInfo (val)
    -- upvalues: FFlagHeadRefinementFacialAnimationToggle (val), isMakeupAssetType (val)
    -- upvalues: FFlagAXSpawnEffectSaveRoundTrip (val), isSpawnEffectAssetType (val), mutedError (val)
    -- upvalues: setMakeupDescriptions (val), HUMANOID_DESCRIPTION_SCALE_TO_NAME (val)
    -- upvalues: setHumanoidDescriptionColorsFromBodyColor3s (val)
    local HumanoidDescription = Instance.new("HumanoidDescription")
    local EquippedAssets = a1.AvatarEditor.Character.EquippedAssets
    local AvatarScales = a1.AvatarEditor.Character.AvatarScales
    local staticFacialAnimation = nil

    if EquippedAssets then
        local BodyPartDescription, headShape, v1, v2, v3, v4, v5, v6, v7
        local v8 = {}
        local v9 = nil
        local v10 = nil

        for i, j in EquippedAssets, v9, v10 do
            if isValidAssetTypeForOutfitType(i, a2) then
                v1 = {}
                v2 = Constants.ASSET_TYPE_TO_ACCESSORY_TYPE[i]
                v3 = j
                v4 = nil

                for k, n in v3, v4 do
                    if not v2 then
                        table.insert(v1, k)
                    else
                        table.insert(v8, (createHumanoidDescriptionAccessoryInfo(i, k, n)))
                    end
                end

                if v2 == nil and #v1 > 0 then
                    v3 = Constants.ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP[i]
                    v4 = table.concat(v1, ",")

                    if not v3 then
                        if i ~= Constants.ASSET_TYPE_NAME_TO_ID_STRING.Gear
                            and not isMakeupAssetType(i) then
                            if not FFlagAXSpawnEffectSaveRoundTrip or not isSpawnEffectAssetType(i) then
                                mutedError(string.format("assetTypeId: %s not recognized as member of humanoidDescription", (tostring(i))))
                            end
                        end
                    elseif not Constants.BODY_PART_NAME_TO_ENUM[v3] then
                        HumanoidDescription[v3] = v4
                    else
                        BodyPartDescription = Instance.new("BodyPartDescription")
                        BodyPartDescription.AssetId = v1[1]
                        BodyPartDescription.Parent = HumanoidDescription
                        BodyPartDescription.BodyPart = Constants.BODY_PART_NAME_TO_ENUM[v3]

                        if i == Constants.ASSET_TYPE_NAME_TO_ID_STRING.DynamicHead then
                            headShape = nil
                            v5 = nil
                            v6 = nil

                            for m, i5 in v1, v5, v6 do
                                v7 = j[i5]

                                if FFlagHeadRefinementFacialAnimationToggle
                                    and v7
                                    and v7.staticFacialAnimation ~= nil then
                                    staticFacialAnimation = v7.staticFacialAnimation
                                end

                                if v7 and v7.headShape then
                                    if v7.headShape == "Default" then
                                        headShape = nil
                                        break
                                    end

                                    headShape = v7.headShape
                                    break
                                end
                            end

                            if headShape then
                                BodyPartDescription.HeadShape = headShape
                            end
                        end
                    end
                end
            end
        end

        HumanoidDescription:SetAccessories(v8, true)
        setMakeupDescriptions(HumanoidDescription, EquippedAssets)

        if FFlagHeadRefinementFacialAnimationToggle and staticFacialAnimation ~= nil then
            HumanoidDescription[Constants.STATIC_FACIAL_ANIMATION] = staticFacialAnimation
        end
    end

    if AvatarScales then
        for i6, i7 in AvatarScales do
            HumanoidDescription[HUMANOID_DESCRIPTION_SCALE_TO_NAME[i6]] = i7
        end
    end

    setHumanoidDescriptionColorsFromBodyColor3s(HumanoidDescription, a1.AvatarEditor.Character.BodyColor3s)

    return HumanoidDescription
end