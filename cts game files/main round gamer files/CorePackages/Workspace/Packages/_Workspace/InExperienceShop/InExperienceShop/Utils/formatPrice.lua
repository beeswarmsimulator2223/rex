-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.formatPrice
-- Decompile time: 1.46 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local NumberLocalization = require(Parent.Localization).NumberLocalization

return function(a1) -- Line: 10; upvalues: NumberLocalization (val), LocalizationService (val); types: a1: number?
    return NumberLocalization.localize(string.format("%.0f", a1 or 0), LocalizationService.RobloxLocaleId)
end