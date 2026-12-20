-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CageUVAreaValid.CageUVAreaValid
-- Decompile time: 1.92 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.outerCagesData},
    conditionalData = {},
    expectedFailures = {},
    run = function(a1, a2) -- Line: 32; upvalues: UGCValidationService (val), ErrorSourceStrings (val)
        for i, j in a2.outerCagesData do
            if not UGCValidationService:ValidateEditableMeshCageUVTriangleArea(j.editable) then
                a1:fail(
                    ErrorSourceStrings.Keys.CageUV_ZeroAreaTriangle,
                    {partName = i}
                )
            end
        end
    end,
}