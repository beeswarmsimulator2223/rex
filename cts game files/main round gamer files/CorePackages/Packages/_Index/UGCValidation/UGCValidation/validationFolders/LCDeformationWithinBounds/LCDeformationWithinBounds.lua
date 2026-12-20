-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.LCDeformationWithinBounds.LCDeformationWithinBounds
-- Decompile time: 3.90 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationRulesUtil = require(Parent.util.ValidationRulesUtil)
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local Vector3Utils = require(Parent.util.Vector3Utils)
local valueToString = require(Parent.util.valueToString)
local v1 = {}
local getEngineFeatureLayeredClothingDecomposition = require(Parent.flags.getEngineFeatureLayeredClothingDecomposition)
local v2 = game:DefineFastInt("LCPostDeformSizeMultiplierEyebrowEyelashHundredths", 100) / 100
local u45 = {
    [Enum.AssetType.EyebrowAccessory] = v2,
    [Enum.AssetType.EyelashAccessory] = v2,
}
local u54 = game:DefineFastInt("LCPostDeformSizeMultiplierGeneralHundredths", 100) / 100
v1.fflag = require(Parent.flags.getEngineFeatureEngineUGCValidationExactLCDeformationSize)
v1.categories = {
    ValidationEnums.UploadCategory.LAYERED_CLOTHING,
    ValidationEnums.UploadCategory.EYEBROW_EYELASH,
}
v1.requiredData = {ValidationEnums.SharedDataMember.renderMeshesData}

function v1.run(a1, a2)
    -- Line: 33
    -- upvalues: ValidationRulesUtil (val), u45 (val), u54 (val), getEngineFeatureLayeredClothingDecomposition (val)
    -- upvalues: UGCValidationService (val), Vector3Utils (val), ErrorSourceStrings (val), valueToString (val)
    local Handle = a2.rootInstance:FindFirstChild("Handle")
    local Handle_2 = a2.renderMeshesData.Handle
    local assetType = a2.uploadEnum.assetType

    if Handle == nil or Handle_2 == nil then
        error("Schema should have ensured data exists for handle")
    end

    local v1, v2 = ValidationRulesUtil:getLCSizeLimit(assetType, Handle)

    if not v1 or v2 == nil then
        error("Could not find matching attachment on Handle for " .. assetType.Name)
    end

    local v3 = u45[assetType] or u54
    local v4 = v2 * v3

    if not Vector3Utils.isFirstLessOrEqual(if not getEngineFeatureLayeredClothingDecomposition() then UGCValidationService:GetLayeredClothingPostDeformationSize(a2.rootInstance, Handle_2.editable, Handle_2.scale) else UGCValidationService:GetLayeredClothingPostDeformationSizeAsync(a2.rootInstance, Handle_2.editable, Handle_2.scale), v4) then
        a1:fail(
            ErrorSourceStrings.Keys.LCDeformTooLarge,
            {maxSize = valueToString(v4)},
            Handle
        )
    end
end

return v1