-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CageUVCountValid.CageUVCountValid
-- Decompile time: 1.97 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntUniqueUVTolerance = require(Parent.flags.getFIntUniqueUVTolerance)

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    requiredData = {ValidationEnums.SharedDataMember.outerCagesData},
    conditionalData = {},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 35
        -- upvalues: Constants (val), UGCValidationService (val), getFIntUniqueUVTolerance (val)
        -- upvalues: ErrorSourceStrings (val)
        local v1, v2, v3

        for i, j in a2.outerCagesData do
            v1 = Constants.WRAP_TARGET_CAGE_MESH_UV_COUNTS[i]

            if v1 then
                v2 = UGCValidationService:CalculateEditableMeshUniqueUVCount(j.editable)
                v3 = math.abs(v2 - v1)

                if getFIntUniqueUVTolerance() < v3 then
                    a1:fail(
                        ErrorSourceStrings.Keys.CageUV_IncorrectUVCount,
                        {
                            partName = i,
                            requiredUVCount = tostring(v1),
                            actualUVCount = tostring(v2),
                        }
                    )
                end
            end
        end
    end,
}