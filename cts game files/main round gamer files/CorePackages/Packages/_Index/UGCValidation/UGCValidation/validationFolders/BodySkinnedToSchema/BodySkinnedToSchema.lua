-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.BodySkinnedToSchema.BodySkinnedToSchema
-- Decompile time: 2.15 ms

local v1
local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local R15plusUtils = require(Parent.util.R15plusUtils)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    fflag = require(Parent.flags.getFFlagUGCValidationEnableR15plusSkinning),
    categories = {ValidationEnums.UploadCategory.TORSO_AND_LIMBS},
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    run = function(a1, a2) -- Line: 13; upvalues: R15plusUtils (val), UGCValidationService (val), ErrorSourceStrings (val)
        local UnallowedJointSkinned
        local v1 = R15plusUtils.getJointNameWhitelist()
        local v2 = nil
        local v3 = nil

        for i, j in a2.renderMeshesData, v2, v3 do
            for k, n in {(UGCValidationService:GetSkinnedJointNamesFromEditableMesh(j.editable))} do
                if not v1[n] then
                    UnallowedJointSkinned = ErrorSourceStrings.Keys.UnallowedJointSkinned
                    v4:fail(
                        UnallowedJointSkinned,
                        {partName = i, jointName = n}
                    )
                end
            end
        end
    end,
}