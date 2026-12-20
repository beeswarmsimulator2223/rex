-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Cage_UV.Measure_Cage_UV
-- Decompile time: 4.22 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateAQScoreWarnings = require(Parent.flags.getFFlagUGCValidateAQScoreWarnings)
local getFFlagUGCValidateLCCageUVScoreCheck = require(Parent.flags.getFFlagUGCValidateLCCageUVScoreCheck)
local u29 = game:DefineFastInt("UGCValidateLCCagingIncorrectUVThreshold", 100)
local u35 = game:DefineFastInt("UGCValidateLCCageUVMinScore", 90)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
}
local u42 = {"Handle_InnerCage", "Handle_OuterCage"}

function v1.run(a1, a2)
    -- Line: 23
    -- upvalues: ValidationEnums (val), getFFlagUGCValidateLCCageUVScoreCheck (val), u42 (val), u35 (val)
    -- upvalues: ErrorSourceStrings (val), getFFlagUGCValidateAQScoreWarnings (val), u29 (val)
    local AQSFail_CageUV, AQSWarn_CageUV, AQSWarn_CageUV_2, MeasureCageUV, score, v1, v2, v3, v4, v5, v6, v7
    local Measure_Cage_UV = a2.aqsSummaryData.Measure_Cage_UV

    if Measure_Cage_UV == nil then
        error("Measure_Cage_UV: AQS summary data is nil")
    end

    local v8 = a2.uploadCategory == ValidationEnums.UploadCategory.EYEBROW_EYELASH
    local v9 = getFFlagUGCValidateLCCageUVScoreCheck() and not v8
    local v10 = nil
    local v11 = nil

    for i, j in u42, v10, v11 do
        if Measure_Cage_UV[j] == nil then
            error("Measure_Cage_UV: AQS summary missing required fields for cage " .. j)
        elseif Measure_Cage_UV[j].incorrect_uv_count ~= nil then
            score = Measure_Cage_UV[j].score
            v1 = if score == nil then nil else tonumber(score)
            v2 = tonumber(Measure_Cage_UV[j].incorrect_uv_count) or 0
            v3 = Measure_Cage_UV[j].unreferenced_vertex_count or "0"
            v4 = Measure_Cage_UV[j].non_template_uv_count or "0"
            v5 = Measure_Cage_UV[j].unmatched_template_count or "0"
            v6 = Measure_Cage_UV[j].duplicate_mapping_count or "0"

            if not v9 then
                if u29 < v2 then
                    MeasureCageUV = ErrorSourceStrings.Keys.MeasureCageUV
                    v12:fail(
                        MeasureCageUV,
                        {cage_name = j, incorrect_uv_count = v2}
                    )
                end

                if getFFlagUGCValidateAQScoreWarnings() and not v8 and v1 ~= nil and v1 ~= 100 then
                    AQSWarn_CageUV_2 = ErrorSourceStrings.Keys.AQSWarn_CageUV
                    v7 = {
                        cage_name = j,
                        incorrect_uv_count = tostring(v2),
                        unreferenced_vertex_count = v3,
                        non_template_uv_count = v4,
                        unmatched_template_count = v5,
                        duplicate_mapping_count = v6,
                    }

                    v12:warn(AQSWarn_CageUV_2, v7)
                end
            elseif v1 == nil then
                error("Measure_Cage_UV: AQS summary missing score for cage " .. j)
            elseif v1 < u35 then
                AQSFail_CageUV = ErrorSourceStrings.Keys.AQSFail_CageUV
                v7 = {
                    cage_name = j,
                    incorrect_uv_count = tostring(v2),
                    unreferenced_vertex_count = v3,
                    non_template_uv_count = v4,
                    unmatched_template_count = v5,
                    duplicate_mapping_count = v6,
                }

                v12:fail(AQSFail_CageUV, v7)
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

                v12:warn(AQSWarn_CageUV, v7)
            end
        else
            error("Measure_Cage_UV: AQS summary missing required fields for cage " .. j)
        end
    end
end

return v1