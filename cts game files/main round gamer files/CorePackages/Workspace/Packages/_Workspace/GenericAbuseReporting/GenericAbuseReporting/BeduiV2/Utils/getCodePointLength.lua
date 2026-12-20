-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.getCodePointLength
-- Decompile time: 0.42 ms

return function(a1) -- Line: 1; types: a1: string
    if a1 == nil then
        return 0
    end

    return utf8.len(a1) or a1:len()
end