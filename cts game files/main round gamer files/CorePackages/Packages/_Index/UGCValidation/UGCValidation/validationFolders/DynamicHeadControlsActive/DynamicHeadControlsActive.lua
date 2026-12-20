-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.DynamicHeadControlsActive.DynamicHeadControlsActive
-- Decompile time: 1.54 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local u21 = {
    "LeftEyeClosed",
    "EyesLookDown",
    "RightEyeClosed",
    "JawDrop",
    "Pucker",
    "LeftLipCornerPuller",
    "RightLipCornerPuller",
    "ChinRaiser",
    "ChinRaiserUpperLip",
    "LeftCheekRaiser",
    "RightCheekRaiser",
    "LeftInnerBrowRaiser",
    "RightInnerBrowRaiser",
    "LeftLipCornerDown",
    "RightLipCornerDown",
    "LeftLowerLipDepressor",
    "RightLowerLipDepressor",
}

return {
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    prereqTests = {ValidationEnums.ValidationModule.DynamicHeadFacsPresent},
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
    run = function(a1, a2) -- Line: 42; upvalues: UGCValidationService (val), u21 (val), ErrorSourceStrings (val)
        local Head = a2.renderMeshesData.Head
        local success, err, v1 = pcall(function()
            -- Line: 45
            -- upvalues: UGCValidationService (upval), Head (val), u21 (upval)
            return UGCValidationService:GetDynamicHeadEditableMeshInactiveControls(Head.editable, u21)
        end)

        if not success then
            if string.find(err, "Download Error") == 1 then
                a1:fetchError((string.format("Failed to load model for dynamic head '%s'. Make sure model exists and try again.", a2.rootInstance.Name)))
            end

            assert(false, err)
        end

        local MeshId = a2.rootInstance.MeshId

        if #err > 0 then
            a1:fail(
                ErrorSourceStrings.Keys.DynHead_ControlsMissing,
                {
                    headName = a2.rootInstance.Name,
                    meshId = MeshId,
                    controlList = table.concat(err, ", "),
                }
            )
        end

        if #v1 > 0 then
            a1:fail(
                ErrorSourceStrings.Keys.DynHead_ControlsInactive,
                {
                    headName = a2.rootInstance.Name,
                    meshId = MeshId,
                    controlList = table.concat(v1, ", "),
                }
            )
        end
    end,
}