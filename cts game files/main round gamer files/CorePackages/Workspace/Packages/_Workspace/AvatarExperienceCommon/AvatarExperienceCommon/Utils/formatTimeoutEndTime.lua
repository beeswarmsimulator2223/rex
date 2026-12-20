-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.formatTimeoutEndTime
-- Decompile time: 0.63 ms

local LocalizationService = game:GetService("LocalizationService")
return function(a1, a2) -- Line: 13; upvalues: LocalizationService (val); types: a1: string?, a2: string?
    if a1 and a1 ~= "" then
        local success, err = pcall(function() -- Line: 18; upvalues: a1 (val)
            return DateTime.fromIsoDate(a1)
        end)

        if success and err then
            return err:FormatLocalTime(a2 or "M/D, LT", LocalizationService.RobloxLocaleId)
        end

        return nil
    end

    return nil
end