-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.EconomicRestriction.isErrorReasonContainsEconomicRestrictions
-- Decompile time: 0.51 ms

return function(a1) -- Line: 1; types: a1: string
    return string.find(a1, "EconomicRestrictions") ~= nil
end