-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateDynamicHeadMeshPartFormat
-- Decompile time: 0.95 ms

local Parent = script.Parent.Parent
local validateSingleInstance = require(Parent.validation.validateSingleInstance)
local validateMeshPartBodyPart = require(Parent.validation.validateMeshPartBodyPart)
local validateDynamicHeadData = require(Parent.validation.validateDynamicHeadData)

require(Parent.util.Types)

local createDynamicHeadMeshPartSchema = require(Parent.util.createDynamicHeadMeshPartSchema)

return function(a1)
    -- Line: 10
    -- upvalues: validateSingleInstance (val), validateMeshPartBodyPart (val), createDynamicHeadMeshPartSchema (val)
    -- upvalues: validateDynamicHeadData (val)
    assert(a1.instances ~= nil, "instances required in validationContext for validateDynamicHeadMeshPartFormat")

    local instances = a1.instances
    local v1, v2 = validateSingleInstance(instances, a1)

    if not v1 then
        return v1, v2
    end

    local v3 = instances[1]
    local v4, v5 = validateMeshPartBodyPart(v3, createDynamicHeadMeshPartSchema(a1), a1)

    if not v4 then
        return false, v5
    end

    return validateDynamicHeadData(v3, a1)
end