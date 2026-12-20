-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.LocalizedStrings
-- Decompile time: 1.25 ms

local CorePackages = game:GetService("CorePackages")
local Localization = require(CorePackages.Workspace.Packages.RobloxAppLocales).Localization
local u13 = nil
local success, err = pcall(function() -- Line: 7
    return game:GetService("LocalizationService").RobloxLocaleId
end)
local u18 = success
local u19 = err

return {
    LocStringUA = function(a1, a2) -- Line: 11; upvalues: u18 (ref), u13 (ref), Localization (val), u19 (ref)
        u13 = if not u18 then
            Localization.new("en-us")
        else
            if u13 then Localization.new("en-us") else Localization.new(u19)
        local v1 = u19

        return u13.localizationContext:getString(v1, a2) or a2
    end,
}