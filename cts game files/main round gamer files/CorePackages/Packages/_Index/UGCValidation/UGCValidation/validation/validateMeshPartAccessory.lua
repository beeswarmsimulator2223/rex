-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateMeshPartAccessory
-- Decompile time: 4.67 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)
local validateInstanceTree = require(Parent.validation.validateInstanceTree)
local validateTags = require(Parent.validation.validateTags)
local validateSingleInstance = require(Parent.validation.validateSingleInstance)
local ValidateMeshSizeProperty = require(Parent.validation.ValidateMeshSizeProperty)
local ValidatePropertiesSensible = require(Parent.validation.ValidatePropertiesSensible)
local validateDependencies = require(Parent.validation.validateDependencies)
local createMeshPartAccessorySchema = require(Parent.util.createMeshPartAccessorySchema)
local getAttachment = require(Parent.util.getAttachment)
local getMeshSize = require(Parent.util.getMeshSize)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getEditableImageFromContext = require(Parent.util.getEditableImageFromContext)
local pcallDeferred = require(Parent.util.pcallDeferred)
local RigidOrLayeredAllowed = require(Parent.util.RigidOrLayeredAllowed)
local getEngineFeatureEngineUGCValidatePropertiesSensible = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)

return function(a1)
    -- Line: 26
    -- upvalues: RigidOrLayeredAllowed (val), Analytics (val), Constants (val), validateSingleInstance (val)
    -- upvalues: createMeshPartAccessorySchema (val), validateInstanceTree (val)
    -- upvalues: getEngineFeatureEngineUGCValidatePropertiesSensible (val), ValidatePropertiesSensible (val)
    -- upvalues: validateDependencies (val), FailureReasonsAccumulator (val), getEditableMeshFromContext (val)
    -- upvalues: getEditableImageFromContext (val), pcallDeferred (val), getMeshSize (val), getAttachment (val)
    -- upvalues: validateTags (val), ValidateMeshSizeProperty (val)
    local v1, v2
    assert(a1.assetTypeEnum ~= nil, "assetTypeEnum required in validationContext for validateMeshPartAccessory")

    local instances = a1.instances
    local assetTypeEnum = a1.assetTypeEnum

    if not RigidOrLayeredAllowed.isRigidAccessoryAllowed(assetTypeEnum) then
        Analytics.reportFailure(Analytics.ErrorType.validateLegacyAccessory_AssetTypeNotAllowedAsRigidAccessory, nil, a1)
        return false,
            {
                string.format("Asset type '%s' is not a rigid accessory category. It can only be used with layered clothing.", assetTypeEnum.Name),
            }
    end

    local v3 = Constants.ASSET_TYPE_INFO[assetTypeEnum]
    local v4, v5 = validateSingleInstance(instances, a1)

    if not v4 then
        return false, v5
    end

    v4 = instances[1]
    local v6, v7 = validateInstanceTree(createMeshPartAccessorySchema(v3.attachmentNames), v4, a1)

    if not v6 then
        return false, v7
    end

    if getEngineFeatureEngineUGCValidatePropertiesSensible() then
        v6, v7 = ValidatePropertiesSensible.validate(v4, a1)

        if not v6 then
            return false, v7
        end
    end

    v7, v1 = validateDependencies(
        v4,
        a1,
        {skipExistenceCheck = true, skipOwnershipCheck = true}
    )

    if not v7 then
        return false, v1
    end

    local Handle = v4:FindFirstChild("Handle")
    local u86 = {fieldName = "MeshId"}
    u86.fullName = Handle:GetFullName()
    u86.contentId = Handle.MeshId
    u86.context = v4.Name
    v1 = FailureReasonsAccumulator.new()

    if Handle.DoubleSided then
        v1:updateReasons(
            false,
            {
                string.format("MeshPart '%s' is double-sided. Double-sided meshes are not allowed in rigid accessories.", Handle:GetFullName()),
            }
        )

        Analytics.reportFailure(Analytics.ErrorType.validateMeshPartAccessory_DoubleSided, nil, a1)
    end

    local v8, v9 = getEditableMeshFromContext(Handle, "MeshId", a1)

    if not v8 then
        if u86.contentId then
            Analytics.reportFailure(Analytics.ErrorType.validateMeshPartAccessory_FailedToLoadMesh, nil, a1)
            return false,
                {
                    string.format("Failed to load mesh for accessory '%s'. Make sure mesh exists and try again.", v4.Name),
                }
        else
            Analytics.reportFailure(Analytics.ErrorType.validateMeshPartAccessory_NoMeshId, nil, a1)

            v1:updateReasons(
                false,
                {
                    string.format("Accessory MeshPart '%s' must contain a valid meshId. Make sure the mesh referred to by the meshId exists and try again.", Handle:GetFullName()),
                }
            )
        end
    end

    u86.editableMesh = v9
    local TextureID = Handle.TextureID
    local v10 = {fieldName = "TextureID", fullName = Handle:GetFullName(), contentId = TextureID}
    _, v2 = getEditableImageFromContext(Handle, "TextureID", a1)
    v10.editableImage = v2

    if not (pcallDeferred(
        function() -- Line: 142; upvalues: getMeshSize (upval), u86 (val)
            return getMeshSize(u86)
        end,
        a1
    )) then
        Analytics.reportFailure(Analytics.ErrorType.validateMeshPartAccessory_FailedToLoadMesh, nil, a1)
        return false,
            {
                string.format("Failed to load mesh for accessory '%s'. Make sure mesh exists and try again.", v4.Name),
            }
    end

    local v11 = getAttachment(Handle, v3.attachmentNames)
    assert(v11)
    assert(v3.bounds[v11.Name], "Could not find bounds for " .. v11.Name)
    v1:updateReasons((validateTags(v4, a1)))
    v1:updateReasons((ValidateMeshSizeProperty.validateSingleMeshPart(Handle, a1)))

    return v1:getFinalResults()
end