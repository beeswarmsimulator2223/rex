-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CageUVValuesCorrect.CageUVValuesCorrect
-- Decompile time: 1.34 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local WrapTargetCageUVReferenceValues = require(Parent.WrapTargetCageUVReferenceValues)

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.outerCagesData},
    conditionalData = {},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 34
        -- upvalues: WrapTargetCageUVReferenceValues (val), UGCValidationService (val), ErrorSourceStrings (val)
        local v1

        for i, j in a2.outerCagesData do
            v1 = WrapTargetCageUVReferenceValues[i]

            if v1 and not UGCValidationService:ValidateEditableMeshUVValuesInReference(v1, j.editable) then
                a1:fail(
                    ErrorSourceStrings.Keys.CageUV_InvalidUVValue,
                    {partName = i}
                )
            end
        end
    end,
}