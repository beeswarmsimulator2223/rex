-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.isOutfitNameValid
-- Decompile time: 0.60 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local AvatarExperienceFormValidation = require(Parent.AvatarExperienceFormValidation)

return (AvatarExperienceFormValidation.buildFormValidator({
    AvatarExperienceFormValidation.Validators.isNotNull,
    AvatarExperienceFormValidation.Validators.String.buildIsShorterThanOrEqualTo(AvatarExperienceFlags.FIntAXOutfitNameMaxLength),
    AvatarExperienceFormValidation.Validators.String.isNotWhitespace,
}))