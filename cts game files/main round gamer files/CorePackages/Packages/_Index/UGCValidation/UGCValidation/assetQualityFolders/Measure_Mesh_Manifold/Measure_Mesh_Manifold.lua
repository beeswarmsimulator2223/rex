-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Mesh_Manifold.Measure_Mesh_Manifold
-- Decompile time: 1.05 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.FULL_BODY,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
    },
    fflag = require(Parent.flags.getFFlagUGCValidateAQMeshQuality),
    run = function(a1, a2) -- Line: 17; upvalues: ErrorSourceStrings (val)
        local Measure_Mesh_Manifold = a2.aqsSummaryData.Measure_Mesh_Manifold

        if Measure_Mesh_Manifold == nil then
            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Mesh_Manifold"}
            )
            return
        end

        for i, j in Measure_Mesh_Manifold do
            if i ~= "measurement_score" then
                if j ~= nil and j.score ~= nil then
                    if tonumber(j.score) ~= 100 then
                        a1:warn(
                            ErrorSourceStrings.Keys.AQSWarn_MeshManifold,
                            {partName = i}
                        )
                    end

                    continue
                end

                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_MissingData,
                    {measureName = "Measure_Mesh_Manifold"}
                )

                return
            end
        end
    end,
}