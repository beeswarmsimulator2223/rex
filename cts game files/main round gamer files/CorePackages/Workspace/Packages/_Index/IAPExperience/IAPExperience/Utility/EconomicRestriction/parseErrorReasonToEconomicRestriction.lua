-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.EconomicRestriction.parseErrorReasonToEconomicRestriction
-- Decompile time: 0.57 ms

return function(a1) -- Line: 1; types: a1: string
    local v1 = string.split(a1, "/")
    local v2 = #v1

    return {timeoutMinutes = v1[v2], violationType = v1[v2 - 1]}
end