-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceFormValidation.AvatarExperienceFormValidation.Validators.String.buildIsShorterThanOrEqualTo
-- Decompile time: 0.55 ms

local FormValidationErrorEnum = require(script.Parent.Parent.Parent.FormValidationErrorEnum)
return function(a1) -- Line: 4; upvalues: FormValidationErrorEnum (val); types: a1: number
    return function(a1_2) -- Line: 5; upvalues: a1 (val), FormValidationErrorEnum (upval); types: a1_2: string
        local v1 = utf8.len(a1_2)

        if v1 ~= nil and v1 <= a1 then
            return true
        end

        return false, FormValidationErrorEnum.FailedIsShorterThanOrEqualTo
    end
end