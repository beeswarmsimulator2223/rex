-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Degen_Triangles.Measure_Degen_Triangles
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
        -- Line: 23
        -- upvalues: getFFlagUGCValidateAQMeshQualityBlockUpload (val), u20 (val), ErrorSourceStrings (val)
        local v1
        local Measure_Degen_Triangles = a2.aqsSummaryData.Measure_Degen_Triangles
        local v2 = getFFlagUGCValidateAQMeshQualityBlockUpload() and u20[a2.uploadCategory]

        if Measure_Degen_Triangles == nil then
            if v2 then
                error("Measure_Degen_Triangles: AQS summary data is nil")
                return
            end

            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Degen_Triangles"}
            )

            return
        end

        for i, j in Measure_Degen_Triangles do
            if i ~= "measurement_score" then
                if j ~= nil and j.score ~= nil then
                    if tonumber(j.score) ~= 100 then
                        v1 = {
                            partName = i,
                            degenerate_triangle_percent = string.format("%.2f", (tonumber(j.degenerate_triangle_percent) or 0) * 100),
                        }

                        if not v2 then
                            a1:warn(ErrorSourceStrings.Keys.AQSWarn_DegenTriangles, v1)
                        else
                            a1:fail(ErrorSourceStrings.Keys.AQSWarn_DegenTriangles, v1)
                        end
                    end

                    continue
                end

                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_MissingData,
                    {measureName = "Measure_Degen_Triangles"}
                )

                return
            end
        end
    end,
}