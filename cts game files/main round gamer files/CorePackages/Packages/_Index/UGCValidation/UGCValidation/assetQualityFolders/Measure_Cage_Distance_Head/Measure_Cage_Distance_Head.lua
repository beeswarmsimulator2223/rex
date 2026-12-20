-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Cage_Distance_Head.Measure_Cage_Distance_Head
-- Decompile time: 2.42 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local u21 = game:DefineFastInt("UGCValidationCageMeshDistanceHeadMaxCageMeshDistance", 60)
local u27 = game:DefineFastInt("UGCValidationCageMeshDistanceHeadMaxNegativeSDFThreshold", 30)
local getFFlagUGCValidateAQScoreWarnings = require(Parent.flags.getFFlagUGCValidateAQScoreWarnings)

return {
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    fflag = require(Parent.flags.getFFlagUGCValidateCageMeshDistanceHead),
    run = function(a1, a2)
        -- Line: 16
        -- upvalues: u21 (val), ErrorSourceStrings (val), u27 (val), getFFlagUGCValidateAQScoreWarnings (val)
        local Head_OuterCage = a2.aqsSummaryData.Measure_Cage_Distance_Head.Head_OuterCage

        if Head_OuterCage ~= nil
            and Head_OuterCage.max_distance ~= nil
            and Head_OuterCage.negative_sdf_percent ~= nil then
            local v1 = tonumber(Head_OuterCage.max_distance)

            if u21 / 100 < v1 then
                a1:fail(
                    ErrorSourceStrings.Keys.MeasureCageMeshDistanceHead_CageTooFar,
                    {
                        max_sdf = tonumber(Head_OuterCage.max_distance),
                        max_sdf_threshold = u21 / 100,
                    }
                )
            end

            if u27 < tonumber(Head_OuterCage.negative_sdf_percent) * 100 then
                a1:fail(
                    ErrorSourceStrings.Keys.MeasureCageMeshDistanceHead_CageInsideMesh,
                    {
                        negtiveSDFPercent = string.format("%.2f", tonumber(Head_OuterCage.negative_sdf_percent) * 100),
                    }
                )
            end

            if getFFlagUGCValidateAQScoreWarnings()
                and Head_OuterCage.score ~= nil
                and tonumber(Head_OuterCage.score) ~= 100 then
                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_CageMeshDistanceHead,
                    {
                        max_distance = Head_OuterCage.max_distance or "unknown",
                        negative_sdf_percent = string.format("%.2f", (tonumber(Head_OuterCage.negative_sdf_percent) or 0) * 100),
                    }
                )
            end

            return
        end

        error("Measure_Cage_Distance_Head: AQS summary missing required fields")
    end,
}