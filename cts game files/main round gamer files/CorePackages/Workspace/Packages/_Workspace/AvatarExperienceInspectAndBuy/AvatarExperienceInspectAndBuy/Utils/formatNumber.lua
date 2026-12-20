-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.formatNumber
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceInspectAndBuy")).Parent
local NumberLocalization = require(Parent.Localization).NumberLocalization
local LocalizationService = game:GetService("LocalizationService")

return function(a1) -- Line: 10; upvalues: NumberLocalization (val), LocalizationService (val); types: a1: number?
    return NumberLocalization.localize(string.format("%.0f", a1 or 0), LocalizationService.RobloxLocaleId)
end