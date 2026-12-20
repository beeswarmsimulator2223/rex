-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.Dictation.setDictationUsageType
-- Decompile time: 0.43 ms

return function(a1, a2, a3) -- Line: 3; types: a1: userdata, a2: boolean, a3: string?
    return (pcall(function() -- Line: 5; upvalues: a1 (val), a3 (val), a2 (val)
        a1.UsageType = a3 or (if not a2 then "dictation" else "continuous")
    end))
end