-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.isOutfitNameValid
-- Decompile time: 0.79 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local AvatarExperienceFormValidation = require(Parent.AvatarExperienceFormValidation)

return (AvatarExperienceFormValidation.buildFormValidator({
    AvatarExperienceFormValidation.Validators.isNotNull,
    AvatarExperienceFormValidation.Validators.String.buildIsShorterThanOrEqualTo(AvatarExperienceFlags.FIntAXOutfitNameMaxLength),
    AvatarExperienceFormValidation.Validators.String.isNotWhitespace,
}))