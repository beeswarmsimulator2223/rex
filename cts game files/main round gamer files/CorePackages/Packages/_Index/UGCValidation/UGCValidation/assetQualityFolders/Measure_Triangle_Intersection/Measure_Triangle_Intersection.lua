-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Triangle_Intersection.Measure_Triangle_Intersection
-- Decompile time: 2.51 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateAQMeshQualityBlockUpload = require(Parent.flags.getFFlagUGCValidateAQMeshQualityBlockUpload)
local u20 = {
    [ValidationEnums.UploadCategory.FULL_BODY] = true,
    [ValidationEnums.UploadCategory.DYNAMIC_HEAD] = true,
}
local u32 = game:DefineFastInt("UGCValidationTriangleIntersectionMaxPercent", 20)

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
        local Measure_Triangle_Intersection = a2.aqsSummaryData.Measure_Triangle_Intersection
        local v3 = getFFlagUGCValidateAQMeshQualityBlockUpload() and u20[a2.uploadCategory]

        if Measure_Triangle_Intersection == nil then
            if v3 then
                error("Measure_Triangle_Intersection: AQS summary data is nil")
                return
            end

            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Triangle_Intersection"}
            )

            return
        end

        local v4 = u32 / 100

        for i, j in Measure_Triangle_Intersection do
            if i ~= "measurement_score" then
                if j ~= nil and j.intersecting_tri_face_percent ~= nil then
                    v1 = tonumber(j.intersecting_tri_face_percent) or 0

                    if v4 < v1 then
                        v2 = {
                            partName = i,
                            intersecting_tri_face_percent = string.format("%.2f", v1 * 100),
                            threshold = tostring(u32),
                        }

                        if not v3 then
                            a1:warn(ErrorSourceStrings.Keys.AQSWarn_TriangleIntersection, v2)
                        else
                            a1:fail(ErrorSourceStrings.Keys.AQSWarn_TriangleIntersection, v2)
                        end
                    end

                    continue
                end

                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_MissingData,
                    {measureName = "Measure_Triangle_Intersection"}
                )

                return
            end
        end
    end,
}