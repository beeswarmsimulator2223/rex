-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceFormValidation.AvatarExperienceFormValidation.Validators.String.isNotWhitespace
-- Decompile time: 0.43 ms

local FormValidationErrorEnum = require(script.Parent.Parent.Parent.FormValidationErrorEnum)
return function(a1) -- Line: 4; upvalues: FormValidationErrorEnum (val); types: a1: string
    if string.match(a1, "%S") ~= nil then
        return true
    end

    return false, FormValidationErrorEnum.FailedIsNotWhitespace
end