-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.SerializedAssetSizeBounded.SerializedAssetSizeBounded
-- Decompile time: 3.47 ms

local SerializationService = game:GetService("SerializationService")
local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateSerializedAssetSizeBounded = require(Parent.flags.getFFlagUGCValidateSerializedAssetSizeBounded)
local getEngineFeatureEngineUGCValidateSerializeExcludeCollisionPhysics = require(Parent.flags.getEngineFeatureEngineUGCValidateSerializeExcludeCollisionPhysics)
local getFIntUGCValidateMaxSerializedAssetSizeBytesDefault = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesDefault)
local getFIntUGCValidateMaxSerializedAssetSizeBytesTorsoAndLimbs = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesTorsoAndLimbs)
local getFIntUGCValidateMaxSerializedAssetSizeBytesDynamicHead = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesDynamicHead)
local getFIntUGCValidateMaxSerializedAssetSizeBytesLayeredClothing = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesLayeredClothing)
local v1 = {}
local u58 = {
    [ValidationEnums.UploadCategory.TORSO_AND_LIMBS] = getFIntUGCValidateMaxSerializedAssetSizeBytesTorsoAndLimbs,
    [ValidationEnums.UploadCategory.DYNAMIC_HEAD] = getFIntUGCValidateMaxSerializedAssetSizeBytesDynamicHead,
    [ValidationEnums.UploadCategory.LAYERED_CLOTHING] = getFIntUGCValidateMaxSerializedAssetSizeBytesLayeredClothing,
    [ValidationEnums.UploadCategory.EYEBROW_EYELASH] = getFIntUGCValidateMaxSerializedAssetSizeBytesLayeredClothing,
    [ValidationEnums.UploadCategory.RIGID_ACCESSORY] = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesRigidAccessory),
}
v1.categories = Constants.AllAssetUploadCategories
v1.requiredData = {
    ValidationEnums.SharedDataMember.entrypointInput,
    ValidationEnums.SharedDataMember.uploadCategory,
    ValidationEnums.SharedDataMember.consumerConfig,
}
v1.fflag = getFFlagUGCValidateSerializedAssetSizeBounded

function v1.run(a1, a2)
    -- Line: 46
    -- upvalues: ValidationEnums (val), getEngineFeatureEngineUGCValidateSerializeExcludeCollisionPhysics (val)
    -- upvalues: UGCValidationService (val), SerializationService (val), u58 (val)
    -- upvalues: getFIntUGCValidateMaxSerializedAssetSizeBytesDefault (val), ErrorSourceStrings (val)
    if a2.consumerConfig.consumerEnv ~= ValidationEnums.ConsumerEnv.Backend then
        return
    end

    local v1 = if not getEngineFeatureEngineUGCValidateSerializeExcludeCollisionPhysics() then
        buffer.len(SerializationService:SerializeInstancesAsync(a2.entrypointInput))
    else
        UGCValidationService:GetSerializedSizeExcludingCollisionAsync(a2.entrypointInput)
    local v2 = (u58[a2.uploadCategory] or getFIntUGCValidateMaxSerializedAssetSizeBytesDefault)()

    if v2 < v1 then
        a1:fail(
            ErrorSourceStrings.Keys.SerializedAssetTooLarge,
            {sizeBytes = tostring(v1), maxSizeBytes = tostring(v2)}
        )
    end
end

return v1