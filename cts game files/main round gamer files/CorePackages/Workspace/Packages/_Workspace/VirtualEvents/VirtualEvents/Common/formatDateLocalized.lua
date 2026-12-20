-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.formatDateLocalized
-- Decompile time: 10.05 ms

local LocalizationService = game:GetService("LocalizationService")
return function(a1, a2) -- Line: 3; upvalues: LocalizationService (val); types: a1: string, a2: userdata
    local v1 = DateTime.now()
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local Year = (a2:ToLocalTime()).Year

    return (a1:gsub("{date}", (a2:FormatLocalTime(if not (v1:ToLocalTime().Year < Year) then "ddd, MMM DD" else "ll", RobloxLocaleId)))):gsub("{time}", (a2:FormatLocalTime("LT", RobloxLocaleId)))
end