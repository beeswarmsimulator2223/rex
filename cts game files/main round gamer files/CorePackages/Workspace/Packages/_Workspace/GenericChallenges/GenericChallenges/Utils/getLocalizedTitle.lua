-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Utils.getLocalizedTitle
-- Decompile time: 0.79 ms

local Parent = script:FindFirstAncestor("GenericChallenges").Parent
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.RobloxAppLocales).Localization
local localizeStrings = require(Parent.Localization).localizeStrings

return function(a1)
    -- Line: 10
    -- upvalues: localizeStrings (val), Localization (val), LocalizationService (val)
    -- types: a1: string?
    local v1 = "Feature.AccountSettings.Heading.Tab.Security"

    if a1 ~= nil then
        v1 = a1
    end

    return localizeStrings(
        Localization.new(LocalizationService.RobloxLocaleId),
        {title = v1}
    ).title
end