-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.FacsNotDrivingSchema.FacsNotDrivingSchema
-- Decompile time: 1.71 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local R15plusUtils = require(Parent.util.R15plusUtils)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local Constants = require(Parent.Constants)

return {
    fflag = require(Parent.flags.getFFlagUGCValidationEnableR15plusSkinning),
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    run = function(a1, a2)
        -- Line: 14
        -- upvalues: R15plusUtils (val), UGCValidationService (val), Constants (val), ErrorSourceStrings (val)
        local v1 = R15plusUtils.getJointNameWhitelist()
        local v2 = {
            UGCValidationService:GetFacsDrivenJointNamesFromEditableMesh(a2.renderMeshesData.Head.editable),
        }
        local v3 = nil
        local v4 = nil

        for i, j in v2, v3, v4 do
            if v1[j] or Constants.ALLOWED_SKINNING_TRANSFER_JOINT_NAMES[j] then
                a1:fail(
                    ErrorSourceStrings.Keys.UnallowedFacsJoints,
                    {jointName = j}
                )
            end
        end
    end,
}