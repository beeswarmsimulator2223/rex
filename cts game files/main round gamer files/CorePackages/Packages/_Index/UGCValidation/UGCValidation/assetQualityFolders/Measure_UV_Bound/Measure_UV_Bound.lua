-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_UV_Bound.Measure_UV_Bound
-- Decompile time: 2.35 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateAQMeshQualityBlockUpload = require(Parent.flags.getFFlagUGCValidateAQMeshQualityBlockUpload)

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
        -- Line: 18
        -- upvalues: getFFlagUGCValidateAQMeshQualityBlockUpload (val), ErrorSourceStrings (val)
        local v1
        local Measure_UV_Bound = a2.aqsSummaryData.Measure_UV_Bound

        if Measure_UV_Bound == nil then
            if getFFlagUGCValidateAQMeshQualityBlockUpload() then
                error("Measure_UV_Bound: AQS summary data is nil")
                return
            end

            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_UV_Bound"}
            )

            return
        end

        for i, j in Measure_UV_Bound do
            if i ~= "measurement_score" then
                if j ~= nil and j.score ~= nil then
                    if tonumber(j.score) ~= 100 then
                        v1 = {
                            partName = i,
                            uv_outside_bound_vert_percent = string.format("%.2f", (tonumber(j.uv_outside_bound_vert_percent) or 0) * 100),
                        }

                        if not getFFlagUGCValidateAQMeshQualityBlockUpload() then
                            a1:warn(ErrorSourceStrings.Keys.AQSWarn_UVBound, v1)
                        else
                            a1:fail(ErrorSourceStrings.Keys.AQSWarn_UVBound, v1)
                        end
                    end

                    continue
                end

                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_MissingData,
                    {measureName = "Measure_UV_Bound"}
                )

                return
            end
        end
    end,
}