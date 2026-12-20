-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.FormatStatString
-- Decompile time: 1.48 ms

local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local NumberLocalization = require(CorePackages.Workspace.Packages.Localization).NumberLocalization
local RoundingBehaviour = (require(CorePackages.Workspace.Packages.Localization)).RoundingBehaviour

return function(a1) -- Line: 9; upvalues: NumberLocalization (val), LocalizationService (val), RoundingBehaviour (val)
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