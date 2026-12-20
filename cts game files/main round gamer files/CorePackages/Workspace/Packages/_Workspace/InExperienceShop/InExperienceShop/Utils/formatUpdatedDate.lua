-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.formatUpdatedDate
-- Decompile time: 1.10 ms

local LocalizationService = game:GetService("LocalizationService")
return function(a1) -- Line: 12; upvalues: LocalizationService (val); types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        local v1 = DateTime.fromIsoDate(a1)

        if v1 == nil then
            return a1
        end

        return v1:FormatLocalTime("ll", LocalizationService.RobloxLocaleId)
    end

    return nil
end