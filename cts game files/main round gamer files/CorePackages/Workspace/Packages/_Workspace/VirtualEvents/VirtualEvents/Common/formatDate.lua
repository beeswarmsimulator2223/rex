-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.formatDate
-- Decompile time: 13.50 ms

return function(a1, a2) -- Line: 1; types: a1: userdata, a2: boolean?
    local v1 = DateTime.now()
    local Year = (a1:ToLocalTime()).Year
    local v2 = if not (v1:ToLocalTime().Year < Year) then "ddd, MMM DD" else "ll"

    if a2 then
        return ("%s at %s"):format(a1:FormatLocalTime(v2, "en-us"), (a1:FormatLocalTime("LT", "en-us")))
    end

    return ("%s AT %s"):format(a1:FormatLocalTime(v2, "en-us"), (a1:FormatLocalTime("LT", "en-us"))):upper()
end