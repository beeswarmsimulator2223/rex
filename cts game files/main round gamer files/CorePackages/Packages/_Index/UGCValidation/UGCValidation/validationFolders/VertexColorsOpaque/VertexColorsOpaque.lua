-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.VertexColorsOpaque.VertexColorsOpaque
-- Decompile time: 1.96 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
    },
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 31
        -- upvalues: ValidationEnums (val), UGCValidationService (val), ErrorSourceStrings (val)
        local uploadCategory = a2.uploadCategory
        local v1 = true

        if uploadCategory ~= ValidationEnums.UploadCategory.TORSO_AND_LIMBS then
            v1 = uploadCategory == ValidationEnums.UploadCategory.DYNAMIC_HEAD
        end

        local v2 = nil
        local v3 = nil

        for i, j in a2.renderMeshesData, v2, v3 do
            if not UGCValidationService:ValidateEditableMeshVertColors(j.editable, v1) then
                a1:fail(
                    ErrorSourceStrings.Keys.VertexColors_NotOpaque,
                    {
                        MeshName = i,
                        TransparencyNote = if not v1 then "" else "with no transparency",
                    }
                )
            end
        end
    end,
}