-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.translate
-- Decompile time: 0.73 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script.Parent.Parent

return function(a1) -- Line: 9; upvalues: Parent (val), LocalizationService (val); types: a1: string
    return require(Parent.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId):Format(a1)
end