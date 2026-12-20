-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateLayeredClothingAccessoryMeshPartAssetFormat
-- Decompile time: 0.89 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local validateLayeredClothingAccessory = require(Parent.validation.validateLayeredClothingAccessory)
local validateLayeredClothingAccessoryMeshPartAssetFormatMatch = require(Parent.validation.validateLayeredClothingAccessoryMeshPartAssetFormatMatch)

return function(a1, a2)
    -- Line: 9
    -- upvalues: validateLayeredClothingAccessory (val), validateLayeredClothingAccessoryMeshPartAssetFormatMatch (val)
    -- types: a1: userdata
    local v1
    assert(a2.instances ~= nil, "instances required in validationContext for validateLayeredClothingAccessoryMeshPartAssetFormat")

    local instances = a2.instances
    local v2, v3 = validateLayeredClothingAccessory(a2)

    if not v2 then
        return false, v3
    end

    v3, v1 = validateLayeredClothingAccessoryMeshPartAssetFormatMatch(instances[1], a1, a2)

    if not v3 then
        return false, v1
    end

    return true
end