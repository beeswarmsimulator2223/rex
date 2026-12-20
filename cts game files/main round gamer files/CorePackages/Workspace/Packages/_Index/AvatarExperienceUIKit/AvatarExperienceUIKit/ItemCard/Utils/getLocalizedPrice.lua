-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.Utils.getLocalizedPrice
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceUIKit")).Parent
local NumberLocalization = require(Parent.Localization).NumberLocalization
local LocalizationService = game:GetService("LocalizationService")

return function(a1) -- Line: 6; upvalues: NumberLocalization (val), LocalizationService (val); types: a1: number
    return NumberLocalization.localize(string.format("%.0f", a1 or 0), LocalizationService.RobloxLocaleId)
end