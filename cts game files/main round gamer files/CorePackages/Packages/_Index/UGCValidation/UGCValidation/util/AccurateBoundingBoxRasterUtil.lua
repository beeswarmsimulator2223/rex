-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.AccurateBoundingBoxRasterUtil
-- Decompile time: 0.66 ms

local Parent_2 = script.Parent.Parent
local validateAccurateBoundingBoxRasterMethod = require(Parent_2.validation.validateAccurateBoundingBoxRasterMethod)

return {
    getBoundsViewsForAssetType = function(a1) -- Line: 14; upvalues: validateAccurateBoundingBoxRasterMethod (val)
        return validateAccurateBoundingBoxRasterMethod.getBoundsViewsForAssetType(a1)
    end,
    validate = function(a1, a2, a3) -- Line: 18; upvalues: validateAccurateBoundingBoxRasterMethod (val); types: a1: userdata
        return validateAccurateBoundingBoxRasterMethod.validate(a1, a2, a3)
    end,
}