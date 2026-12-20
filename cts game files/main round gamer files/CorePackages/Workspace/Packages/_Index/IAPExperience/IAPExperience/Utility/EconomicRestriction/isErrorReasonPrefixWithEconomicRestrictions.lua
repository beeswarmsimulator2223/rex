-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.EconomicRestriction.isErrorReasonPrefixWithEconomicRestrictions
-- Decompile time: 0.35 ms

return function(a1) -- Line: 3; types: a1: string
    return string.sub(a1, 1, 20) == "EconomicRestrictions"
end