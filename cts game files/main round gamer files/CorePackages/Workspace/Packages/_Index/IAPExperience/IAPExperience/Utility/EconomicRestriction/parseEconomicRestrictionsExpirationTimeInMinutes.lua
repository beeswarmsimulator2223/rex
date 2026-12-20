-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.EconomicRestriction.parseEconomicRestrictionsExpirationTimeInMinutes
-- Decompile time: 0.28 ms

return function(a1) -- Line: 3
    if not a1 then
        return nil
    end

    return a1.ExpirationTimeInMinutes or a1.expirationTimeInMinutes or a1.timeoutMinutes
end