-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceFormValidation.AvatarExperienceFormValidation
-- Decompile time: 0.52 ms

local FormValidationErrorEnum = require(script.FormValidationErrorEnum)
return {
    ["jest.config"] = script["jest.config"],
    buildFormValidator = require(script.buildFormValidator),
    Validators = {
        String = {
            isNotWhitespace = require(script.Validators.String.isNotWhitespace),
            buildIsShorterThanOrEqualTo = require(script.Validators.String.buildIsShorterThanOrEqualTo),
        },
        isNotNull = require(script.Validators.isNotNull),
    },
    FormValidationErrorEnum = FormValidationErrorEnum,
}