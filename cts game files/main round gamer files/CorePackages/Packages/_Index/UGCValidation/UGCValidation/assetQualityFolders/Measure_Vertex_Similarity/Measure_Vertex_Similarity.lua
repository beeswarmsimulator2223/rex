-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Vertex_Similarity.Measure_Vertex_Similarity
-- Decompile time: 1.88 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateAQMeshQualityBlockUpload = require(Parent.flags.getFFlagUGCValidateAQMeshQualityBlockUpload)
local u20 = {
    [ValidationEnums.UploadCategory.FULL_BODY] = true,
    [ValidationEnums.UploadCategory.DYNAMIC_HEAD] = true,
}
local u32 = game:DefineFastInt("UGCValidationVertexSimilarityMaxPercent", 30)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.FULL_BODY,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    fflag = require(Parent.flags.getFFlagUGCValidateAQMeshQuality),
    run = function(a1, a2)
        -- Line: 25
        -- upvalues: getFFlagUGCValidateAQMeshQualityBlockUpload (val), u20 (val), ErrorSourceStrings (val), u32 (val)
        local v1, v2
        local Measure_Vertex_Similarity = a2.aqsSummaryData.Measure_Vertex_Similarity
        local v3 = getFFlagUGCValidateAQMeshQualityBlockUpload() and u20[a2.uploadCategory]

        if Measure_Vertex_Similarity == nil then
            if v3 then
                error("Measure_Vertex_Similarity: AQS summary data is nil")
                return
            end

            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Vertex_Similarity"}
            )

            return
        end

        local v4 = u32 / 100

        for i, j in Measure_Vertex_Similarity do
            if i ~= "measurement_score" then
                if j ~= nil and j.similar_vertex_percent ~= nil then
                    v1 = tonumber(j.similar_vertex_percent) or 0

                    if v4 < v1 then
                        v2 = {
                            partName = i,
                            similar_vertex_percent = string.format("%.2f", v1 * 100),
                            threshold = tostring(u32),
                        }

                        if not v3 then
                            a1:warn(ErrorSourceStrings.Keys.AQSWarn_VertexSimilarity, v2)
                        else
                            a1:fail(ErrorSourceStrings.Keys.AQSWarn_VertexSimilarity, v2)
                        end
                    end

                    continue
                end

                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_MissingData,
                    {measureName = "Measure_Vertex_Similarity"}
                )

                return
            end
        end
    end,
}