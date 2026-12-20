-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.NoFACSOverrideData.NoFACSOverrideData
-- Decompile time: 0.69 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    fflag = require(Parent.flags.getEngineFeatureUGCValidateCheckFacsDisableOverride),
    run = function(a1, a2) -- Line: 12; upvalues: ErrorSourceStrings (val)
        local FaceControls = a2.rootInstance:FindFirstChildOfClass("FaceControls")

        if FaceControls and FaceControls:HasOverrideFACSData() then
            a1:fail(ErrorSourceStrings.Keys.FaceControlsOverrideFACSNotEmpty, nil, FaceControls)
        end
    end,
}