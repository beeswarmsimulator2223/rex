-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Texture_Complexity.Measure_Texture_Complexity
-- Decompile time: 1.29 ms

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
        local Measure_Texture_Complexity = a2.aqsSummaryData.Measure_Texture_Complexity

        if Measure_Texture_Complexity == nil then
            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Texture_Complexity"}
            )
            return
        end

        for i, j in Measure_Texture_Complexity do
            if i ~= "measurement_score" then
                if j ~= nil and j.score ~= nil then
                    if tonumber(j.score) ~= 100 then
                        a1:warn(
                            ErrorSourceStrings.Keys.AQSWarn_TextureComplexity,
                            {textureName = i}
                        )
                    end

                    continue
                end

                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_MissingData,
                    {measureName = "Measure_Texture_Complexity"}
                )

                return
            end
        end
    end,
}