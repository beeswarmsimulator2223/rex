-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Joint_Number.Measure_Joint_Number
-- Decompile time: 1.32 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {ValidationEnums.UploadCategory.FULL_BODY},
    fflag = require(Parent.flags.getFFlagUGCValidateAQRiggingQuality),
    run = function(a1, a2) -- Line: 11; upvalues: ErrorSourceStrings (val)
        local Measure_Joint_Number = a2.aqsSummaryData.Measure_Joint_Number

        if Measure_Joint_Number == nil then
            a1:warn(
                ErrorSourceStrings.Keys.AQSWarn_MissingData,
                {measureName = "Measure_Joint_Number"}
            )
            return
        end

        local full_body_mesh = Measure_Joint_Number.full_body_mesh

        if full_body_mesh ~= nil and full_body_mesh.score ~= nil then
            if tonumber(full_body_mesh.score) ~= 100 then
                a1:warn(
                    ErrorSourceStrings.Keys.AQSWarn_JointNumber,
                    {
                        joint_number = full_body_mesh.joint_number or "unknown",
                        left_hand_joint_number = full_body_mesh.left_hand_joint_number or "unknown",
                        right_hand_joint_number = full_body_mesh.right_hand_joint_number or "unknown",
                    }
                )
            end

            return
        end

        a1:warn(
            ErrorSourceStrings.Keys.AQSWarn_MissingData,
            {measureName = "Measure_Joint_Number"}
        )
    end,
}