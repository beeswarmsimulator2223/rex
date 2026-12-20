-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceFormValidation.AvatarExperienceFormValidation.buildFormValidator
-- Decompile time: 0.65 ms

require(script.Parent.FormValidationErrorEnum)
return function(a1) -- Line: 4; types: a1: table
    return function(a1_2) -- Line: 5; upvalues: a1 (val)
        local v1, v2

        for i, j in a1 do
            v1, v2 = j(a1_2)

            if not v1 then
                return false, v2
            end
        end

        return true, nil
    end
end