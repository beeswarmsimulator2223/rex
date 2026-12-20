-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getUploadCategory
-- Decompile time: 4.10 ms

local Parent = script.Parent.Parent
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local Constants = require(Parent.Constants)
local ConstantsInterface = require(Parent.ConstantsInterface)
local getFStringUGCLCAllowedAssetTypeIds = require(Parent.flags.getFStringUGCLCAllowedAssetTypeIds)
local getFFlagUGCValidationEyebrowEyelashCategory = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashCategory)
local u25 = string.split(getFStringUGCLCAllowedAssetTypeIds(), ",")

return function(a1, a2, a3)
    -- Line: 9
    -- upvalues: ValidationEnums (val), Constants (val), u25 (val), getFFlagUGCValidationEyebrowEyelashCategory (val)
    -- upvalues: ConstantsInterface (val)
    -- types: a1: userdata
    if a3 ~= nil then
        if a3 == Enum.BundleType.BodyParts then
            return ValidationEnums.UploadCategory.FULL_BODY
        end

        if a3 == Enum.BundleType.Animations then
            return ValidationEnums.UploadCategory.ANIMATION_PACK
        end

        return ValidationEnums.UploadCategory.BOTH_SHOES
    end

    assert(a2)

    local EMOTE_ANIMATION = nil

    if a2 == Enum.AssetType.EmoteAnimation then
        EMOTE_ANIMATION = ValidationEnums.UploadCategory.EMOTE_ANIMATION
    else
        local v1

        if not Constants.ASSET_TYPE_INFO[a2] then
            if table.find(u25, (tostring(a2.Value))) then
                v1 = true

                if a2 ~= Enum.AssetType.EyebrowAccessory then
                    v1 = a2 == Enum.AssetType.EyelashAccessory
                end

                EMOTE_ANIMATION = if not getFFlagUGCValidationEyebrowEyelashCategory() then
                    ValidationEnums.UploadCategory.LAYERED_CLOTHING
                else
                    if not v1 then
                        ValidationEnums.UploadCategory.LAYERED_CLOTHING
                    else
                        ValidationEnums.UploadCategory.EYEBROW_EYELASH
            elseif not Constants.ASSET_TYPE_INFO[a2] then
                if ConstantsInterface.isMakeupAsset(a2) then
                    EMOTE_ANIMATION = ValidationEnums.UploadCategory.MAKEUP
                elseif Constants.ANIMATION_ASSET_INFO and Constants.ANIMATION_ASSET_INFO[a2] then
                    EMOTE_ANIMATION = ValidationEnums.UploadCategory.ANIMATION
                end
            elseif Constants.ASSET_TYPE_INFO[a2].rigidAllowed then
                EMOTE_ANIMATION = ValidationEnums.UploadCategory.RIGID_ACCESSORY
            elseif ConstantsInterface.isMakeupAsset(a2) then
                EMOTE_ANIMATION = ValidationEnums.UploadCategory.MAKEUP
            elseif Constants.ANIMATION_ASSET_INFO and Constants.ANIMATION_ASSET_INFO[a2] then
                EMOTE_ANIMATION = ValidationEnums.UploadCategory.ANIMATION
            end
        elseif Constants.ASSET_TYPE_INFO[a2].isBodyPart then
            EMOTE_ANIMATION = not (a2 ~= Enum.AssetType.DynamicHead)
                and ValidationEnums.UploadCategory.DYNAMIC_HEAD
                or ValidationEnums.UploadCategory.TORSO_AND_LIMBS
        elseif table.find(u25, (tostring(a2.Value))) then
            v1 = true

            if a2 ~= Enum.AssetType.EyebrowAccessory then
                v1 = a2 == Enum.AssetType.EyelashAccessory
            end

            EMOTE_ANIMATION = if not getFFlagUGCValidationEyebrowEyelashCategory() then
                ValidationEnums.UploadCategory.LAYERED_CLOTHING
            else
                if not v1 then
                    ValidationEnums.UploadCategory.LAYERED_CLOTHING
                else
                    ValidationEnums.UploadCategory.EYEBROW_EYELASH
        elseif not Constants.ASSET_TYPE_INFO[a2] then
            if ConstantsInterface.isMakeupAsset(a2) then
                EMOTE_ANIMATION = ValidationEnums.UploadCategory.MAKEUP
            elseif Constants.ANIMATION_ASSET_INFO and Constants.ANIMATION_ASSET_INFO[a2] then
                EMOTE_ANIMATION = ValidationEnums.UploadCategory.ANIMATION
            end
        elseif Constants.ASSET_TYPE_INFO[a2].rigidAllowed then
            EMOTE_ANIMATION = ValidationEnums.UploadCategory.RIGID_ACCESSORY
        elseif ConstantsInterface.isMakeupAsset(a2) then
            EMOTE_ANIMATION = ValidationEnums.UploadCategory.MAKEUP
        elseif Constants.ANIMATION_ASSET_INFO and Constants.ANIMATION_ASSET_INFO[a2] then
            EMOTE_ANIMATION = ValidationEnums.UploadCategory.ANIMATION
        end
    end

    if EMOTE_ANIMATION == nil then
        error((("No assigned validation category for %*, %*, %* "):format(a1.Name, a2, a3)))
    end

    return EMOTE_ANIMATION
end