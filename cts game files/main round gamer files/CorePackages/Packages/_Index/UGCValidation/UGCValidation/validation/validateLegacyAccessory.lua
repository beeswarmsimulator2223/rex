-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateLegacyAccessory
-- Decompile time: 5.20 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)
local validateInstanceTree = require(Parent.validation.validateInstanceTree)
local validateTags = require(Parent.validation.validateTags)
local validateSingleInstance = require(Parent.validation.validateSingleInstance)
local validateThumbnailConfiguration = require(Parent.validation.validateThumbnailConfiguration)
local validateScaleType = require(Parent.validation.validateScaleType)
local validateDependencies = require(Parent.validation.validateDependencies)
local ValidatePropertiesSensible = require(Parent.validation.ValidatePropertiesSensible)
local RigidOrLayeredAllowed = require(Parent.util.RigidOrLayeredAllowed)
local createAccessorySchema = require(Parent.util.createAccessorySchema)
local getAttachment = require(Parent.util.getAttachment)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local getEditableImageFromContext = require(Parent.util.getEditableImageFromContext)
local getEngineFeatureEngineUGCValidatePropertiesSensible = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)

return function(a1)
    -- Line: 24
    -- upvalues: RigidOrLayeredAllowed (val), Analytics (val), Constants (val), validateSingleInstance (val)
    -- upvalues: createAccessorySchema (val), validateInstanceTree (val)
    -- upvalues: getEngineFeatureEngineUGCValidatePropertiesSensible (val), ValidatePropertiesSensible (val)
    -- upvalues: validateDependencies (val), getAttachment (val), getEditableMeshFromContext (val)
    -- upvalues: getEditableImageFromContext (val), validateTags (val), validateScaleType (val)
    -- upvalues: validateThumbnailConfiguration (val)
    local v1, v2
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
    local v6, v7 = validateInstanceTree(createAccessorySchema(v3.attachmentNames), v4, a1)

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
    local SpecialMesh = Handle:FindFirstChildOfClass("SpecialMesh")
    v1 = {
        fieldName = "MeshId",
        fullName = SpecialMesh:GetFullName(),
        contentId = SpecialMesh.MeshId,
        context = v4.Name,
    }
    local Scale = SpecialMesh.Scale
    local v8 = getAttachment(Handle, v3.attachmentNames)

    assert(v3.bounds[v8.Name], "Could not find bounds for " .. v8.Name)

    local v9 = true
    local v10 = {}
    local v11, v12 = getEditableMeshFromContext(SpecialMesh, "MeshId", a1)

    if not v11 then
        if v1.contentId then
            return false,
                {
                    string.format("Failed to load mesh for legacy accessory '%s'. Make sure mesh exists and try again.", v4.Name),
                }
        else
            v9 = false
            table.insert(
                v10,
                {
                    string.format("Missing meshId on legacy accessory '%s'. Make sure you are using a valid meshId and try again.\n", v4.Name),
                }
            )
        end
    end

    v1.editableMesh = v12
    local v13 = {
        fieldName = "TextureId",
        fullName = SpecialMesh:GetFullName(),
        contentId = SpecialMesh.TextureId,
    }
    local v14, v15 = getEditableImageFromContext(SpecialMesh, "TextureId", a1)

    if not v14 then
        return false,
            {
                string.format("Failed to load texture for legacy accessory '%s'. Make sure texture exists and try again.", v4.Name),
            }
    end

    v13.editableImage = v15
    local v16, v17 = validateTags(v4, a1)

    if not v16 then
        table.insert(v10, (table.concat(v17, "\n")))

        v9 = false
    end

    local AvatarPartScaleType = Handle:FindFirstChild("AvatarPartScaleType")

    if AvatarPartScaleType and AvatarPartScaleType:IsA("StringValue") then
        v17, v2 = validateScaleType(AvatarPartScaleType, a1)

        if not v17 then
            table.insert(v10, (table.concat(v2, "\n")))

            v9 = false
        end
    end

    v17, v2 = validateThumbnailConfiguration(v4, Handle, v1, Scale, a1)

    if not v17 then
        table.insert(v10, (table.concat(v2, "\n")))

        v9 = false
    end

    return v9, v10
end