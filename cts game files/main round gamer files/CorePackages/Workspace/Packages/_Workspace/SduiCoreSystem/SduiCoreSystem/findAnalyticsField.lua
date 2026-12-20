-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.findAnalyticsField
-- Decompile time: 0.50 ms

return function(a1, a2, a3) -- Line: 2; types: a1: string, a2: table?
    if not a2 then
        return nil
    end

    if a2 and a2[a1] ~= nil then
        return a2[a1]
    end

    if a3 ~= nil then
        return a3
    end

    return nil
end