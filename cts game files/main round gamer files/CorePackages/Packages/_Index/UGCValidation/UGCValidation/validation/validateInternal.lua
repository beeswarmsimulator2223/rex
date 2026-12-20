-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateInternal
-- Decompile time: 3.17 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local Constants = require(Parent.Constants)
local ConstantsInterface = require(Parent.ConstantsInterface)
local isMeshPartAccessory = require(Parent.util.isMeshPartAccessory)
local isLayeredClothing = require(Parent.util.isLayeredClothing)
local validateLayeredClothingAccessory = require(Parent.validation.validateLayeredClothingAccessory)
local validateLegacyAccessory = require(Parent.validation.validateLegacyAccessory)
local validateMeshPartAccessory = require(Parent.validation.validateMeshPartAccessory)
local validateMakeupAsset = require(Parent.validation.validateMakeupAsset)
local validateLimbsAndTorso = require(Parent.validation.validateLimbsAndTorso)
local validateDynamicHeadMeshPartFormat = require(Parent.validation.validateDynamicHeadMeshPartFormat)
local validatePackage = require(Parent.validation.validatePackage)
local ValidateEmoteAnimation = require(Parent.validation.ValidateEmoteAnimation)

local function validateBodyPartInternal(a1)
    -- Line: 19
    -- upvalues: ConstantsInterface (val), validateDynamicHeadMeshPartFormat (val), validateLimbsAndTorso (val)
    local assetTypeEnum = a1.assetTypeEnum
    assert(assetTypeEnum ~= nil, "assetTypeEnum is required in validateBodyPartInternal")
    assert((ConstantsInterface.isBodyPart(assetTypeEnum)))

    if Enum.AssetType.DynamicHead == assetTypeEnum then
        return validateDynamicHeadMeshPartFormat(a1)
    end

    return validateLimbsAndTorso(a1)
end

return function(a1)
    -- Line: 30
    -- upvalues: Constants (val), ValidateEmoteAnimation (val), ConstantsInterface (val), validateMakeupAsset (val)
    -- upvalues: validateBodyPartInternal (val), validatePackage (val), isMeshPartAccessory (val)
    -- upvalues: isLayeredClothing (val), validateLayeredClothingAccessory (val), validateMeshPartAccessory (val)
    -- upvalues: validateLegacyAccessory (val)
    assert(a1.instances ~= nil, "instances required in validationContext for validateInternal")
    assert(a1.assetTypeEnum ~= nil, "assetTypeEnum required in validationContext for validateInternal")

    local instances = a1.instances
    local assetTypeEnum = a1.assetTypeEnum
    local validateMeshPartAccessories = a1.validateMeshPartAccessories

    if Constants.ANIMATION_ASSET_INFO and Constants.ANIMATION_ASSET_INFO[assetTypeEnum] then
        return true
    end

    if assetTypeEnum == Enum.AssetType.EmoteAnimation then
        return ValidateEmoteAnimation.validate(a1)
    end

    if ConstantsInterface.isMakeupAsset(assetTypeEnum) then
        return validateMakeupAsset(a1)
    end

    if ConstantsInterface.isBodyPart(assetTypeEnum) then
        return validateBodyPartInternal(a1)
    end

    if assetTypeEnum == Enum.AssetType.Model then
        return validatePackage(a1)
    end

    if not validateMeshPartAccessories then
        if isLayeredClothing(instances[1]) then
            return validateLayeredClothingAccessory(a1)
        end

        return validateLegacyAccessory(a1)
    end

    local v1 = instances[1]

    if not isMeshPartAccessory(v1) then
        return validateLegacyAccessory(a1)
    end

    if isLayeredClothing(v1) then
        return validateLayeredClothingAccessory(a1)
    end

    return validateMeshPartAccessory(a1)
end