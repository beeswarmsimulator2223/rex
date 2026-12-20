-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Mesh_Watertight.Measure_Mesh_Watertight
-- Decompile time: 1.89 ms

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
        local Measure_Mesh_Watertight = a2.aqsSummaryData.Measure_Mesh_Watertight

        if Measure_Mesh_Watertight == nil then
            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Mesh_Watertight"}
            )
            return
        end

        local v1 = {Head = true, Head_Geo = true, Head_OuterCage = true}

        for i, j in Measure_Mesh_Watertight do
            if i ~= "measurement_score" then
                if j ~= nil and j.boundary_edges_percent ~= nil then
                    if not v1[i] and 0 < (tonumber(j.boundary_edges_percent) or 0) then
                        a1:warn(
                            ErrorSourceStrings.Keys.AQSWarn_MeshNotWatertight,
                            {
                                partName = i,
                                boundary_edges_percent = string.format("%.2f", (tonumber(j.boundary_edges_percent) or 0) * 100),
                            }
                        )
                    end

                    continue
                end

                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_MissingData,
                    {measureName = "Measure_Mesh_Watertight"}
                )

                return
            end
        end
    end,
}