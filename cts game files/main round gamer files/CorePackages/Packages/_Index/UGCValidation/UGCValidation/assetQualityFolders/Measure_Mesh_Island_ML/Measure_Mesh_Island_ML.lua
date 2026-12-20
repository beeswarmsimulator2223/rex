-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Mesh_Island_ML.Measure_Mesh_Island_ML
-- Decompile time: 1.26 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local u21 = game:DefineFastInt("UGCValidationMeshIslandMLMinScore", 9)

return {
    categories = {ValidationEnums.UploadCategory.FULL_BODY},
    run = function(a1, a2) -- Line: 18; upvalues: u21 (val), ErrorSourceStrings (val)
        local v1
        local Measure_Mesh_Island_ML = a2.aqsSummaryData.Measure_Mesh_Island_ML

        if Measure_Mesh_Island_ML == nil then
            a1:err("Measure_Mesh_Island_ML: missing AQS summary data")
            return
        end

        local v2 = nil
        local v3 = nil
        local v4 = a1

        for i, j in Measure_Mesh_Island_ML, v2, v3 do
            if i ~= "measurement_score" then
                if j ~= nil and j.score ~= nil then
                    v1 = tonumber(j.score) or 0

                    if v1 < 0 then
                        error("Measure_Mesh_Island_ML: received unexpected negative score, possible upstream bug")
                    end

                    if v1 < u21 then
                        v4:fail(ErrorSourceStrings.Keys.AQSFail_MeshIslandML)
                    end

                    continue
                end

                v4:err("Measure_Mesh_Island_ML: missing score data for " .. (tostring(i)))

                return
            end
        end
    end,
}