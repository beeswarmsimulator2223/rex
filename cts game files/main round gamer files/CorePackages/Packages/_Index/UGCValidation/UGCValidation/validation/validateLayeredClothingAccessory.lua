-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateLayeredClothingAccessory
-- Decompile time: 7.80 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)
local validateLCCageQuality = require(Parent.validation.validateLCCageQuality)
local validateInstanceTree = require(Parent.validation.validateInstanceTree)
local validateTags = require(Parent.validation.validateTags)
local validateSingleInstance = require(Parent.validation.validateSingleInstance)
local ValidateMeshSizeProperty = require(Parent.validation.ValidateMeshSizeProperty)
local ValidatePropertiesSensible = require(Parent.validation.ValidatePropertiesSensible)
local validateDependencies = require(Parent.validation.validateDependencies)
local validateSkinningTransfer = require(Parent.validation.validateSkinningTransfer)
local RigidOrLayeredAllowed = require(Parent.util.RigidOrLayeredAllowed)
local createLayeredClothingSchema = require(Parent.util.createLayeredClothingSchema)
local createEyebrowEyelashSchema = require(Parent.util.createEyebrowEyelashSchema)
local getMeshSize = require(Parent.util.getMeshSize)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getEditableImageFromContext = require(Parent.util.getEditableImageFromContext)
local getExpectedPartSize = require(Parent.util.getExpectedPartSize)
local pcallDeferred = require(Parent.util.pcallDeferred)
local getFIntUGCValidationLCHandleScaleOffsetMaximum = require(Parent.flags.getFIntUGCValidationLCHandleScaleOffsetMaximum)
local getEngineFeatureEngineUGCValidatePropertiesSensible = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)
local getFFlagUGCValidateEyebrowEyelashThumbnailSchema = require(Parent.flags.getFFlagUGCValidateEyebrowEyelashThumbnailSchema)
local ValidateMeshPartOnlySkinnedToR15 = require(Parent.validation.ValidateMeshPartOnlySkinnedToR15)
local getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning = require(Parent.flags.getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning)

return function(a1)
    -- Line: 37
    -- upvalues: RigidOrLayeredAllowed (val), Analytics (val), Constants (val), validateSingleInstance (val)
    -- upvalues: getFFlagUGCValidateEyebrowEyelashThumbnailSchema (val), createEyebrowEyelashSchema (val)
    -- upvalues: createLayeredClothingSchema (val), validateInstanceTree (val)
    -- upvalues: getEngineFeatureEngineUGCValidatePropertiesSensible (val), ValidatePropertiesSensible (val)
    -- upvalues: validateDependencies (val), getEditableMeshFromContext (val), getEditableImageFromContext (val)
    -- upvalues: pcallDeferred (val), getMeshSize (val), getExpectedPartSize (val)
    -- upvalues: getFIntUGCValidationLCHandleScaleOffsetMaximum (val), validateTags (val)
    -- upvalues: ValidateMeshSizeProperty (val), validateLCCageQuality (val)
    -- upvalues: getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning (val), validateSkinningTransfer (val)
    -- upvalues: ValidateMeshPartOnlySkinnedToR15 (val)
    local v1, v2, v3
    local instances = a1.instances
    local assetTypeEnum = a1.assetTypeEnum

    if not RigidOrLayeredAllowed.isLayeredClothingAllowed(assetTypeEnum) then
        Analytics.reportFailure(Analytics.ErrorType.validateLayeredClothingAccessory_AssetTypeNotAllowedAsLayeredClothing, nil, a1)
        return false,
            {
                string.format("Asset type '%s' is not a layered clothing category. It can only be used with rigid accessories.", assetTypeEnum.Name),
            }
    end

    local v4 = Constants.ASSET_TYPE_INFO[assetTypeEnum]
    local v5, v6 = validateSingleInstance(instances, a1)

    if not v5 then
        return false, v6
    end

    v5 = instances[1]

    if not getFFlagUGCValidateEyebrowEyelashThumbnailSchema() then
        v6 = false
    else
        v6 = true

        if assetTypeEnum ~= Enum.AssetType.EyebrowAccessory then
            v6 = assetTypeEnum == Enum.AssetType.EyelashAccessory
        end
    end

    local v7, v8 = validateInstanceTree(if not v6 then createLayeredClothingSchema(v4.attachmentNames) else createEyebrowEyelashSchema(v4.attachmentNames), v5, a1)

    if not v7 then
        return false, v8
    end

    if getEngineFeatureEngineUGCValidatePropertiesSensible() then
        v7, v8 = ValidatePropertiesSensible.validate(v5, a1)

        if not v7 then
            return false, v8
        end
    end

    v8, v1 = validateDependencies(
        v5,
        a1,
        {skipExistenceCheck = true, skipOwnershipCheck = true}
    )

    if not v8 then
        return false, v1
    end

    v7 = true
    local v9 = {}
    local Handle = v5:FindFirstChild("Handle")
    local u102 = {fieldName = "MeshId"}
    u102.fullName = Handle:GetFullName()
    u102.contentId = Handle.MeshId
    u102.context = v5.Name

    if u102.contentId ~= nil and u102.contentId ~= "" then end

    local v10, v11 = getEditableMeshFromContext(Handle, "MeshId", a1)

    if not v10 then
        if u102.contentId then
            Analytics.reportFailure(Analytics.ErrorType.validateLayeredClothingAccessory_FailedToLoadMesh, nil, a1)
            return false,
                {
                    string.format("Failed to load mesh for layered clothing accessory '%s'. Make sure mesh exists and try again.", v5.Name),
                }
        else
            Analytics.reportFailure(Analytics.ErrorType.validateLayeredClothingAccessory_NoMeshId, nil, a1)

            v7 = false
            table.insert(
                v9,
                {
                    string.format("Missing meshId on layered clothing accessory '%s'. Make sure you are using a valid meshId and try again.\n", v5.Name),
                }
            )
        end
    end

    u102.editableMesh = v11
    local TextureID = Handle.TextureID
    local v12 = {fieldName = "TextureID", fullName = Handle:GetFullName(), contentId = TextureID}

    if TextureID ~= "" then
        v2, v3 = getEditableImageFromContext(Handle, "TextureID", a1)

        if not v2 then
            return false,
                {
                    string.format("Failed to load texture for layered clothing accessory '%s'. Make sure texture exists and try again.", v5.Name),
                }
        end

        v12.editableImage = v3
    end

    v2, v3 = pcallDeferred(
        function() -- Line: 166; upvalues: getMeshSize (upval), u102 (val)
            return getMeshSize(u102)
        end,
        a1
    )

    if not v2 then
        Analytics.reportFailure(Analytics.ErrorType.validateLayeredClothingAccessory_FailedToLoadMesh, nil, a1)
        return false,
            {
                string.format("Failed to load mesh for layered clothing accessory '%s'. Make sure mesh exists and try again.", v5.Name),
            }
    end

    local v13 = (getExpectedPartSize(Handle, a1)) / v3
    local v14 = (getFIntUGCValidationLCHandleScaleOffsetMaximum()) / 1000

    if not v13:FuzzyEq(Vector3.new(1, 1, 1), v14) then
        Analytics.reportFailure(Analytics.ErrorType.validateLayeredClothingAccessory_HandleIsScaled, nil, a1)
        table.insert(v9, (string.format("%s has been scaled, but mesh parts with wrap layers do not support scaling. You need to change the Size property to match the MeshSize property.", Handle.Name)))

        v7 = false
    end

    local v15, v16 = validateTags(v5, a1)

    if not v15 then
        table.insert(v9, (table.concat(v16, "\n")))

        v7 = false
    end

    if Handle:FindFirstChildOfClass("WrapLayer") == nil then
        Analytics.reportFailure(Analytics.ErrorType.validateLayeredClothingAccessory_NoWrapLayer, nil, a1)
        table.insert(v9, (string.format("Missing WrapLayer on layered clothing accessory %s. You need to create a child WrapLayer and try again.", v5.Name)))

        v7 = false
    end

    if true then
        v15, v16 = ValidateMeshSizeProperty.validateSingleMeshPart(Handle, a1)

        if not v15 then
            table.insert(v9, (table.concat(v16, "\n")))

            v7 = false
        end
    end

    v15, v16 = validateLCCageQuality(v5, u102, a1)

    if not v15 then
        for i, j in v16 do
            table.insert(v9, j)
        end

        v7 = false
    end

    if not getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning() then
        v15, v16 = validateSkinningTransfer(Handle, a1)

        if not v15 then
            table.insert(v9, (table.concat(v16, "\n")))

            v7 = false
        end

        if not Constants.SkinningTransferRequiredTypes[assetTypeEnum] then
            v15, v16 = ValidateMeshPartOnlySkinnedToR15.validateMeshPart(Handle, a1)

            if not v15 then
                table.insert(v9, (table.concat(v16, "\n")))

                v7 = false
            end
        end
    end

    return v7, v9
end