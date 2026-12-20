-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Analytics.forwardErrorToScriptContext
-- Decompile time: 0.72 ms

return function(a1, a2) -- Line: 11; types: a2: string?
    task.spawn(function() -- Line: 12; upvalues: a2 (val), a1 (val)
        error((tostring(a1)) .. "\n" .. (if not a2 then "" else a2), 0)
    end)
end