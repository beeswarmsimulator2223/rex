-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxTranslator.RobloxTranslator.RobloxTranslator
-- Decompile time: 1.14 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent_2 = script.Parent.Parent
local Localization = require(Parent_2.InExperienceLocales).Localization
local u14 = Localization.new(LocalizationService.RobloxLocaleId)

return {
    FormatByKey = function(a1, a2, a3) -- Line: 14; upvalues: u14 (val)
        return u14:Format(a2, a3)
    end,
    FormatByKeyForLocale = function(a1, a2, a3, a4) -- Line: 18; upvalues: Localization (val)
        return Localization.new(a3):Format(a2, a4)
    end,
}