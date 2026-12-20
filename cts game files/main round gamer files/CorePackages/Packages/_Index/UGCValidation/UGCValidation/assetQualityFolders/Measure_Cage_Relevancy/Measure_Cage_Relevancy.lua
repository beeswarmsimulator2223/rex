-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Cage_Relevancy.Measure_Cage_Relevancy
-- Decompile time: 2.16 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateAQScoreWarnings = require(Parent.flags.getFFlagUGCValidateAQScoreWarnings)
local u25 = game:DefineFastInt("UGCMinCageRelevancyThreshold", 10)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    run = function(a1, a2)
        -- Line: 17
        -- upvalues: u25 (val), ErrorSourceStrings (val), getFFlagUGCValidateAQScoreWarnings (val)
        local Handle_OuterCage = a2.aqsSummaryData.Measure_Cage_Relevancy.Handle_OuterCage
        local v1 = Handle_OuterCage and tonumber(Handle_OuterCage.outer_cage_face_relevant_percent)

        if v1 == nil then
            error("Measure_Cage_Relevancy: AQS summary missing required fields")
            return
        end

        if v1 * 100 < u25 then
            a1:fail(
                ErrorSourceStrings.Keys.MeasureCageRelevancy,
                {
                    outer_cage_face_irrelevant_percent = string.format("%.2f", 100 - v1 * 100),
                }
            )
        end

        if getFFlagUGCValidateAQScoreWarnings()
            and Handle_OuterCage.score ~= nil
            and tonumber(Handle_OuterCage.score) ~= 100 then
            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_CageRelevancy,
                {
                    irrelevant_percent = string.format("%.2f", 100 - (tonumber(Handle_OuterCage.outer_cage_face_relevant_percent) or 0) * 100),
                }
            )
        end
    end,
}