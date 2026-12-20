-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateLegacyAccessoryMeshPartAssetFormat
-- Decompile time: 1.80 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local createLegacyAccessoryMeshPartAssetFormatSchema = require(Parent.util.createLegacyAccessoryMeshPartAssetFormatSchema)
local validateSingleInstance = require(Parent.validation.validateSingleInstance)
local validateInstanceTree = require(Parent.validation.validateInstanceTree)
local validateLegacyAccessoryMeshPartAssetFormatMatch = require(Parent.validation.validateLegacyAccessoryMeshPartAssetFormatMatch)
local ValidatePropertiesSensible = require(Parent.validation.ValidatePropertiesSensible)
local getEngineFeatureEngineUGCValidatePropertiesSensible = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)

return function(a1, a2)
    -- Line: 16
    -- upvalues: validateSingleInstance (val), createLegacyAccessoryMeshPartAssetFormatSchema (val)
    -- upvalues: validateInstanceTree (val), getEngineFeatureEngineUGCValidatePropertiesSensible (val)
    -- upvalues: ValidatePropertiesSensible (val), validateLegacyAccessoryMeshPartAssetFormatMatch (val)
    -- types: a1: userdata
    assert(a2.instances ~= nil, "instances required in validationContext for validateLegacyAccessoryMeshPartAssetFormat")

    local instances = a2.instances
    local v1, v2 = validateSingleInstance(instances, a2)

    if not v1 then
        return false, v2
    end

    v1 = instances[1]
    local v3, v4 = validateInstanceTree(createLegacyAccessoryMeshPartAssetFormatSchema((a1:FindFirstChild("Handle"):FindFirstChildOfClass("Attachment")).Name), v1, a2)

    if not v3 then
        return false, v4
    end

    if getEngineFeatureEngineUGCValidatePropertiesSensible() then
        v3, v4 = ValidatePropertiesSensible.validate(v1, a2)

        if not v3 then
            return false, v4
        end
    end

    v3, v4 = validateLegacyAccessoryMeshPartAssetFormatMatch(v1, a1, a2)

    if not v3 then
        return false, v4
    end

    return true
end