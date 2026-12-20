-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Utils.getAutocompleteLocale
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSearch")).Parent
local LocalizationContext = require(Parent.Localization).LocalizationContext

return function(a1) -- Line: 12; upvalues: LocalizationContext (val); types: a1: string?
    local v1 = if not a1 then nil else LocalizationContext.getBaseLanguage(a1)

    if v1 ~= nil and v1 ~= "en" then
        return v1 .. ",en"
    end

    return "en"
end