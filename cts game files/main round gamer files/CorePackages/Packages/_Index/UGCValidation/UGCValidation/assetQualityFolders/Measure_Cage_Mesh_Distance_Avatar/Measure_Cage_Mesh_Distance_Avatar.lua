-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Cage_Mesh_Distance_Avatar.Measure_Cage_Mesh_Distance_Avatar
-- Decompile time: 2.57 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local u21 = game:DefineFastInt("UGCValidationCageMeshDistanceMaxCageMeshDistanceAvatar", 60)
local u27 = game:DefineFastInt("UGCValidationCageMeshDistanceMaxNegativeSDFThresholdAvatar", 30)
local getFFlagUGCValidateAQScoreWarnings = require(Parent.flags.getFFlagUGCValidateAQScoreWarnings)

return {
    categories = {ValidationEnums.UploadCategory.FULL_BODY},
    run = function(a1, a2)
        -- Line: 15
        -- upvalues: u21 (val), ErrorSourceStrings (val), u27 (val), getFFlagUGCValidateAQScoreWarnings (val)
        local full_body_cage = a2.aqsSummaryData.Measure_Cage_Mesh_Distance_Avatar.full_body_cage

        if full_body_cage ~= nil
            and full_body_cage.max_distance ~= nil
            and full_body_cage.negative_sdf_percent ~= nil then
            local v1 = tonumber(full_body_cage.max_distance)

            if u21 / 100 < v1 then
                a1:fail(
                    ErrorSourceStrings.Keys.MeasureCageMeshDistanceAvatar_CageTooFar,
                    {
                        max_sdf = tonumber(full_body_cage.max_distance),
                        max_sdf_threshold = u21 / 100,
                    }
                )
            end

            if u27 < tonumber(full_body_cage.negative_sdf_percent) * 100 then
                a1:fail(
                    ErrorSourceStrings.Keys.MeasureCageMeshDistanceAvatar_CageInsideMesh,
                    {
                        negtiveSDFPercent = string.format("%.2f", tonumber(full_body_cage.negative_sdf_percent) * 100),
                    }
                )
            end

            if getFFlagUGCValidateAQScoreWarnings()
                and full_body_cage.score ~= nil
                and tonumber(full_body_cage.score) ~= 100 then
                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_CageMeshDistanceAvatar,
                    {
                        max_distance = full_body_cage.max_distance or "unknown",
                        negative_sdf_percent = string.format("%.2f", (tonumber(full_body_cage.negative_sdf_percent) or 0) * 100),
                    }
                )
            end

            return
        end

        error("Measure_Cage_Mesh_Distance_Avatar: AQS summary missing required fields")
    end,
}