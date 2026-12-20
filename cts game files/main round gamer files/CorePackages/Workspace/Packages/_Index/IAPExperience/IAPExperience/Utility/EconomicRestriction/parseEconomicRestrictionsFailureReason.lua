-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.EconomicRestriction.parseEconomicRestrictionsFailureReason
-- Decompile time: 0.30 ms

return function(a1) -- Line: 3
    if not a1 then
        return nil
    end

    return a1.FailureReason or a1.failureReason or a1.violationType
end