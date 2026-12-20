-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.FormatStatString
-- Decompile time: 12.63 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent_3 = script.Parent.Parent.Parent
local Localization = require(Parent_3.Localization)
local NumberLocalization = Localization.NumberLocalization
local RoundingBehaviour = Localization.RoundingBehaviour

return function(a1)
    -- Line: 12
    -- upvalues: NumberLocalization (val), LocalizationService (val), RoundingBehaviour (val)
    if a1 == nil then
        return "-"
    end

    if type(a1) ~= "number" then
        return (tostring(a1))
    end

    if 7 <= (tostring(a1):len()) then
        return NumberLocalization.abbreviate(a1, LocalizationService.RobloxLocaleId, RoundingBehaviour.Truncate)
    end

    return NumberLocalization.localize(a1, LocalizationService.RobloxLocaleId)
end