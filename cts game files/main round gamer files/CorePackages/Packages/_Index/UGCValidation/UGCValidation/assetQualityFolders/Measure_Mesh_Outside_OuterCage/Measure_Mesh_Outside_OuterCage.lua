-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Mesh_Outside_OuterCage.Measure_Mesh_Outside_OuterCage
-- Decompile time: 2.36 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateAQScoreWarnings = require(Parent.flags.getFFlagUGCValidateAQScoreWarnings)
local u25 = game:DefineFastInt("UGCValidateRenderMeshOutsideOuterCageMeshThreshold", 65)

return {
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    run = function(a1, a2)
        -- Line: 18
        -- upvalues: u25 (val), ErrorSourceStrings (val), getFFlagUGCValidateAQScoreWarnings (val)
        local Handle = a2.aqsSummaryData.Measure_Mesh_Outside_OuterCage.Handle
        local v1 = Handle and tonumber(Handle.mesh_outside_outer_cage_percent)

        if v1 == nil then
            error("Measure_Mesh_Outside_OuterCage: AQS summary missing required fields")
            return
        end

        if u25 < v1 * 100 then
            a1:fail(
                ErrorSourceStrings.Keys.MeasureMeshOutsideOuterCage,
                {mesh_outside_outer_cage_percent = string.format("%.2f", v1 * 100)}
            )
        end

        if getFFlagUGCValidateAQScoreWarnings()
            and Handle.score ~= nil
            and tonumber(Handle.score) ~= 100 then
            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MeshOutsideOuterCage,
                {
                    mesh_outside_outer_cage_percent = string.format("%.2f", (tonumber(Handle.mesh_outside_outer_cage_percent) or 0) * 100),
                }
            )
        end
    end,
}