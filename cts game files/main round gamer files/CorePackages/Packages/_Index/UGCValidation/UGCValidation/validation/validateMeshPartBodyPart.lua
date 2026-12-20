-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateMeshPartBodyPart
-- Decompile time: 3.16 ms

local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local validateDependencies = require(Parent.validation.validateDependencies)
local validateDescendantMeshMetrics = require(Parent.validation.validateDescendantMeshMetrics)
local validateTags = require(Parent.validation.validateTags)
local ValidatePropertiesSensible = require(Parent.validation.ValidatePropertiesSensible)
local validateWithSchema = require(Parent.util.validateWithSchema)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local ValidateMeshPartOnlySkinnedToR15 = require(Parent.validation.ValidateMeshPartOnlySkinnedToR15)
local getEngineFeatureEngineUGCValidatePropertiesSensible = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)
local getFFlagUGCValidationEnableR15plusSkinning = require(Parent.flags.getFFlagUGCValidationEnableR15plusSkinning)
local resetPhysicsData = require(Parent.util.resetPhysicsData)

require(Parent.util.Types)

return function(a1, a2, a3)
    -- Line: 24
    -- upvalues: validateWithSchema (val), Analytics (val), validateDependencies (val), resetPhysicsData (val)
    -- upvalues: getEngineFeatureEngineUGCValidatePropertiesSensible (val), ValidatePropertiesSensible (val)
    -- upvalues: FailureReasonsAccumulator (val), validateDescendantMeshMetrics (val), validateTags (val)
    -- upvalues: getFFlagUGCValidationEnableR15plusSkinning (val), ValidateMeshPartOnlySkinnedToR15 (val)
    -- types: a1: userdata
    local v1
    local assetTypeEnum = a3.assetTypeEnum
    local v2 = validateWithSchema(a2, a1, a3)

    if not v2.success then
        Analytics.reportFailure(Analytics.ErrorType.validateMeshPartBodyPart_ValidateWithSchema, nil, a3)
        return false,
            {
                string.format("Body part '%s' does not follow R15 schema. The specific issues are: ", a1.Name),
                v2.message,
            }
    end

    local v3, v4 = validateDependencies(
        a1,
        a3,
        {skipExistenceCheck = true, skipOwnershipCheck = true}
    )

    if not v3 then
        return v3, v4
    end

    v1, v3 = resetPhysicsData(
        {a1},
        a3
    )

    if not v1 then
        return false, {v3}
    end

    if getEngineFeatureEngineUGCValidatePropertiesSensible() then
        local v5
        v4, v5 = ValidatePropertiesSensible.validate(a1, a3)

        if not v4 then
            return false, v5
        end
    end

    v4 = FailureReasonsAccumulator.new()
    v4:updateReasons((validateDescendantMeshMetrics(a1, a3)))
    v4:updateReasons((validateTags(a1, a3)))

    if not getFFlagUGCValidationEnableR15plusSkinning()
        and assetTypeEnum ~= Enum.AssetType.DynamicHead then
        v4:updateReasons((ValidateMeshPartOnlySkinnedToR15.validateBodyParts(a1, a3)))
    end

    return v4:getFinalResults()
end