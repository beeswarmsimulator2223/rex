-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.DynamicHeadFacsPresent.DynamicHeadFacsPresent
-- Decompile time: 2.01 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
    run = function(a1, a2) -- Line: 20; upvalues: UGCValidationService (val), ErrorSourceStrings (val)
        local Head = a2.renderMeshesData.Head
        local success, err = pcall(function() -- Line: 23; upvalues: UGCValidationService (upval), Head (val)
            return UGCValidationService:ValidateDynamicHeadEditableMesh(Head.editable)
        end)

        if not success then
            a1:fetchError((string.format("Failed to load model for dynamic head '%s'. Make sure model exists and try again.", a2.rootInstance.Name)))
        end

        if not err then
            a1:fail(
                ErrorSourceStrings.Keys.DynHead_FacsMissing,
                {headName = a2.rootInstance.Name}
            )
        end
    end,
}