-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.RigidSkinnedToSchema.RigidSkinnedToSchema
-- Decompile time: 1.25 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    fflag = require(Parent.flags.getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning),
    categories = {ValidationEnums.UploadCategory.RIGID_ACCESSORY},
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    run = function(a1, a2) -- Line: 11; upvalues: ErrorSourceStrings (val)
        local Handle = a2.renderMeshesData.Handle

        if Handle == nil then
            error("Schema should have ensured data exists for handle")
        end

        if #Handle.editable:GetBones() > 0 then
            a1:fail(ErrorSourceStrings.Keys.AccessorySkinning_RigidIsSkinned, nil, (a2.rootInstance:FindFirstChild("Handle")))
        end
    end,
}