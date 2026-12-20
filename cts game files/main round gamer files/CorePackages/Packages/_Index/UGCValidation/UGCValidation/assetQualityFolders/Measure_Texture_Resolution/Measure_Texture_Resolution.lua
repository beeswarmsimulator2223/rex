-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Texture_Resolution.Measure_Texture_Resolution
-- Decompile time: 1.64 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {
        ValidationEnums.UploadCategory.FULL_BODY,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    fflag = require(Parent.flags.getFFlagUGCValidateAQTextureQuality),
    run = function(a1, a2) -- Line: 17; upvalues: ErrorSourceStrings (val)
        local Measure_Texture_Resolution = a2.aqsSummaryData.Measure_Texture_Resolution

        if Measure_Texture_Resolution == nil then
            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Texture_Resolution"}
            )
            return
        end

        for i, j in Measure_Texture_Resolution do
            if i ~= "measurement_score" then
                if j ~= nil and j.score ~= nil then
                    if tonumber(j.score) ~= 100 then
                        a1:warn(
                            ErrorSourceStrings.Keys.AQSWarn_TextureResolution,
                            {
                                textureName = i,
                                texture_width = j.texture_width or "unknown",
                                texture_height = j.texture_height or "unknown",
                            }
                        )
                    end

                    continue
                end

                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_MissingData,
                    {measureName = "Measure_Texture_Resolution"}
                )

                return
            end
        end
    end,
}