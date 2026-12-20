-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Mesh_Island_Volume.Measure_Mesh_Island_Volume
-- Decompile time: 2.51 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateAQMeshQualityBlockUpload = require(Parent.flags.getFFlagUGCValidateAQMeshQualityBlockUpload)
local u25 = game:DefineFastInt("UGCValidationMeshIslandVolumeMaxComponents", 10)

return {
    categories = {
        ValidationEnums.UploadCategory.FULL_BODY,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    fflag = require(Parent.flags.getFFlagUGCValidateAQMeshIslandVolume),
    run = function(a1, a2)
        -- Line: 17
        -- upvalues: getFFlagUGCValidateAQMeshQualityBlockUpload (val), ErrorSourceStrings (val), u25 (val)
        local v1, v2
        local Measure_Mesh_Island_Volume = a2.aqsSummaryData.Measure_Mesh_Island_Volume

        if Measure_Mesh_Island_Volume == nil then
            if getFFlagUGCValidateAQMeshQualityBlockUpload() then
                error("Measure_Mesh_Island_Volume: AQS summary data is nil")
                return
            end

            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Mesh_Island_Volume"}
            )

            return
        end

        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in Measure_Mesh_Island_Volume, v3, v4 do
            if i ~= "measurement_score" then
                if j ~= nil and j.score ~= nil then
                    v1 = tonumber(j.num_disconnected_components) or 0

                    if u25 < v1 then
                        v2 = {
                            partName = i,
                            num_disconnected_components = tostring(v1),
                            max_disconnected_components = tostring(u25),
                        }

                        if not getFFlagUGCValidateAQMeshQualityBlockUpload() then
                            v5:warn(ErrorSourceStrings.Keys.AQSFail_TooManyDisconnectedComponents, v2)
                        else
                            v5:fail(ErrorSourceStrings.Keys.AQSFail_TooManyDisconnectedComponents, v2)
                        end
                    end

                    if tonumber(j.score) ~= 100 then
                        v2 = {
                            partName = i,
                            num_small_volume_islands = j.num_small_volume_islands or "unknown",
                            num_disconnected_components = j.num_disconnected_components or "unknown",
                        }

                        if not getFFlagUGCValidateAQMeshQualityBlockUpload() then
                            v5:warn(ErrorSourceStrings.Keys.AQSWarn_MeshIslandVolume, v2)
                        else
                            v5:fail(ErrorSourceStrings.Keys.AQSWarn_MeshIslandVolume, v2)
                        end
                    end

                    continue
                end

                v5:warn(
                    ErrorSourceStrings.Keys.AQSWarn_MissingData,
                    {measureName = "Measure_Mesh_Island_Volume"}
                )

                return
            end
        end
    end,
}