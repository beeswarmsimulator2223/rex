-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Cage_Mesh_Distance.Measure_Cage_Mesh_Distance
-- Decompile time: 1.68 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local u21 = game:DefineFastInt("UGCValidationCageMeshDistanceMaxCageMeshDistanceLC", 60)
local u27 = game:DefineFastInt("UGCValidationCageMeshDistanceMaxNegativeSDFThresholdLC", 30)
local getFFlagUGCValidateAQScoreWarnings = require(Parent.flags.getFFlagUGCValidateAQScoreWarnings)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    run = function(a1, a2)
        -- Line: 18
        -- upvalues: u21 (val), ErrorSourceStrings (val), u27 (val), getFFlagUGCValidateAQScoreWarnings (val)
        local Handle_OuterCage = a2.aqsSummaryData.Measure_Cage_Mesh_Distance.Handle_OuterCage

        if Handle_OuterCage ~= nil
            and Handle_OuterCage.max_distance ~= nil
            and Handle_OuterCage.negative_sdf_percent ~= nil then
            local v1 = tonumber(Handle_OuterCage.max_distance)

            if u21 / 100 < v1 then
                a1:fail(
                    ErrorSourceStrings.Keys.MeasureCageMeshDistance_CageTooFar,
                    {
                        max_sdf = tonumber(Handle_OuterCage.max_distance),
                        max_sdf_threshold = u21 / 100,
                    }
                )
            end

            if u27 < tonumber(Handle_OuterCage.negative_sdf_percent) * 100 then
                a1:fail(
                    ErrorSourceStrings.Keys.MeasureCageMeshDistance_CageInsideMesh,
                    {
                        negtiveSDFPercent = string.format("%.2f", tonumber(Handle_OuterCage.negative_sdf_percent) * 100),
                    }
                )
            end

            if getFFlagUGCValidateAQScoreWarnings()
                and Handle_OuterCage.score ~= nil
                and tonumber(Handle_OuterCage.score) ~= 100 then
                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_CageMeshDistance,
                    {
                        max_distance = Handle_OuterCage.max_distance or "unknown",
                        negative_sdf_percent = string.format("%.2f", (tonumber(Handle_OuterCage.negative_sdf_percent) or 0) * 100),
                    }
                )
            end

            return
        end

        error("Measure_Cage_Mesh_Distance: AQS summary missing required fields")
    end,
}