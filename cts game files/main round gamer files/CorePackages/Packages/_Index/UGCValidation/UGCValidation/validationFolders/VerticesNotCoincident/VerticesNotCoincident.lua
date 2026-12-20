-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.VerticesNotCoincident.VerticesNotCoincident
-- Decompile time: 2.16 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntUGCLCCageVerticesSimilarityMaximum = require(Parent.flags.getFIntUGCLCCageVerticesSimilarityMaximum)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.innerCagesData,
        ValidationEnums.SharedDataMember.outerCagesData,
    },
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 23
        -- upvalues: getFIntUGCLCCageVerticesSimilarityMaximum (val), UGCValidationService (val)
        -- upvalues: ErrorSourceStrings (val)
        local v1
        local v2 = getFIntUGCLCCageVerticesSimilarityMaximum()
        local v3 = {}

        for i, j in a2.innerCagesData do
            table.insert(
                v3,
                {name = i .. " (inner cage)", data = j}
            )
        end

        for k, n in a2.outerCagesData do
            table.insert(
                v3,
                {name = k .. " (outer cage)", data = n}
            )
        end

        for m, i5 in v3 do
            v1 = math.floor((UGCValidationService:GetEditableMeshVerticesSimilarityRate(i5.data.editable, (Vector3.new(1, 1, 1)))) * 100)

            if v2 < v1 then
                a1:fail(
                    ErrorSourceStrings.Keys.VerticesNotCoincident_TooManySimilar,
                    {
                        cageName = i5.name,
                        percentage = tostring(v1),
                        threshold = tostring(v2),
                    }
                )
            end
        end
    end,
}