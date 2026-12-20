-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CageUVNoDuplicates.CageUVNoDuplicates
-- Decompile time: 2.40 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local WrapTargetCageUVReferenceValues = require(Parent.WrapTargetCageUVReferenceValues)
local getFIntUGCValidateCageDuplicateUVThreshold = require(Parent.flags.getFIntUGCValidateCageDuplicateUVThreshold)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.innerCagesData,
        ValidationEnums.SharedDataMember.outerCagesData,
    },
    conditionalData = {},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 37
        -- upvalues: WrapTargetCageUVReferenceValues (val), UGCValidationService (val)
        -- upvalues: getFIntUGCValidateCageDuplicateUVThreshold (val), ErrorSourceStrings (val)
        local u41 = {}
        local v1 = a2

        for k, v in pairs(WrapTargetCageUVReferenceValues) do
            for k2, i in pairs(v) do
                table.insert(u41, i)
            end
        end

        local function checkCage(a1_2, a2)
            -- Line: 46
            -- upvalues: UGCValidationService (upval), u41 (val), getFIntUGCValidateCageDuplicateUVThreshold (upval)
            -- upvalues: a1 (val), ErrorSourceStrings (upval)
            -- types: a1_2: table, a2: boolean
            local v1
            local v2 = nil
            local v3 = nil

            for i, j in a1_2, v2, v3 do
                v1 = UGCValidationService:ValidateEditableMeshUVDuplicates(u41, j.editable)

                if getFIntUGCValidateCageDuplicateUVThreshold() < v1 then
                    a1:fail(
                        ErrorSourceStrings.Keys.CageUV_ExtraDuplicateUVs,
                        {
                            count = tostring(v1),
                            cageType = if not a2 then "outer" else "inner",
                            partName = i,
                        }
                    )
                end
            end
        end

        checkCage(v1.innerCagesData, true)
        checkCage(v1.outerCagesData, false)
    end,
}