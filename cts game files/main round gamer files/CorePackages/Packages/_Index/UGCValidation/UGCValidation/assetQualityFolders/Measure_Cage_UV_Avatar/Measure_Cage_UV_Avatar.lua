-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Cage_UV_Avatar.Measure_Cage_UV_Avatar
-- Decompile time: 4.18 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local Constants = require(Parent.Constants)
local getFFlagUGCValidateAQScoreWarnings = require(Parent.flags.getFFlagUGCValidateAQScoreWarnings)
local getFFlagUGCValidateLCCageUVScoreCheck = require(Parent.flags.getFFlagUGCValidateLCCageUVScoreCheck)
local u32 = game:DefineFastInt("UGCValidateLCCagingIncorrectUVThresholdBodyPart", 7)
local u38 = game:DefineFastInt("UGCValidateLCCageUVAvatarMinScore", 95)

return {
    categories = {ValidationEnums.UploadCategory.FULL_BODY},
    run = function(a1, a2)
        -- Line: 16
        -- upvalues: getFFlagUGCValidateLCCageUVScoreCheck (val), Constants (val), u38 (val), ErrorSourceStrings (val)
        -- upvalues: getFFlagUGCValidateAQScoreWarnings (val), u32 (val)
        local AQSFail_CageUV, AQSWarn_CageUV, AQSWarn_CageUV_2, MeasureCageUV, score, v1, v2, v3, v4, v5, v6, v7
        local Measure_Cage_UV_Avatar = a2.aqsSummaryData.Measure_Cage_UV_Avatar

        if Measure_Cage_UV_Avatar == nil then
            error("Measure_Cage_UV_Avatar: AQS summary data is nil")
        end

        local v8 = getFFlagUGCValidateLCCageUVScoreCheck()
        local v9 = nil
        local v10 = nil

        for i, j in Constants.R15_CAGE_PARTS, v9, v10 do
            if Measure_Cage_UV_Avatar[j] == nil then
                error("Measure_Cage_UV_Avatar: AQS summary missing required fields for cage " .. j)
            elseif Measure_Cage_UV_Avatar[j].incorrect_uv_count ~= nil then
                score = Measure_Cage_UV_Avatar[j].score
                v1 = if score == nil then nil else tonumber(score)
                v2 = tonumber(Measure_Cage_UV_Avatar[j].incorrect_uv_count) or 0
                v3 = Measure_Cage_UV_Avatar[j].unreferenced_vertex_count or "0"
                v4 = Measure_Cage_UV_Avatar[j].non_template_uv_count or "0"
                v5 = Measure_Cage_UV_Avatar[j].unmatched_template_count or "0"
                v6 = Measure_Cage_UV_Avatar[j].duplicate_mapping_count or "0"

                if not v8 then
                    if u32 < v2 then
                        MeasureCageUV = ErrorSourceStrings.Keys.MeasureCageUV
                        v11:fail(
                            MeasureCageUV,
                            {cage_name = j, incorrect_uv_count = v2}
                        )
                    end

                    if getFFlagUGCValidateAQScoreWarnings() and v1 ~= nil and v1 ~= 100 then
                        AQSWarn_CageUV_2 = ErrorSourceStrings.Keys.AQSWarn_CageUV
                        v7 = {
                            cage_name = j,
                            incorrect_uv_count = tostring(v2),
                            unreferenced_vertex_count = v3,
                            non_template_uv_count = v4,
                            unmatched_template_count = v5,
                            duplicate_mapping_count = v6,
                        }

                        v11:warn(AQSWarn_CageUV_2, v7)
                    end
                elseif v1 == nil then
                    error("Measure_Cage_UV_Avatar: AQS summary missing score for cage " .. j)
                elseif v1 < u38 then
                    AQSFail_CageUV = ErrorSourceStrings.Keys.AQSFail_CageUV
                    v7 = {
                        cage_name = j,
                        incorrect_uv_count = tostring(v2),
                        unreferenced_vertex_count = v3,
                        non_template_uv_count = v4,
                        unmatched_template_count = v5,
                        duplicate_mapping_count = v6,
                    }

                    v11:fail(AQSFail_CageUV, v7)
                elseif getFFlagUGCValidateAQScoreWarnings() and v1 ~= 100 then
                    AQSWarn_CageUV = ErrorSourceStrings.Keys.AQSWarn_CageUV
                    v7 = {
                        cage_name = j,
                        incorrect_uv_count = tostring(v2),
                        unreferenced_vertex_count = v3,
                        non_template_uv_count = v4,
                        unmatched_template_count = v5,
                        duplicate_mapping_count = v6,
                    }

                    v11:warn(AQSWarn_CageUV, v7)
                end
            else
                error("Measure_Cage_UV_Avatar: AQS summary missing required fields for cage " .. j)
            end
        end
    end,
}