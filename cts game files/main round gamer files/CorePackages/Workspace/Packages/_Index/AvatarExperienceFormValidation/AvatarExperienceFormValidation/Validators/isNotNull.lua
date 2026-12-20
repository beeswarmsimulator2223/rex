-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceFormValidation.AvatarExperienceFormValidation.Validators.isNotNull
-- Decompile time: 0.63 ms

local FormValidationErrorEnum = require(script.Parent.Parent.FormValidationErrorEnum)
return function(a1) -- Line: 4; upvalues: FormValidationErrorEnum (val)
    if a1 ~= nil then
        return true
    end

    return false, FormValidationErrorEnum.FailedIsNotNull
end