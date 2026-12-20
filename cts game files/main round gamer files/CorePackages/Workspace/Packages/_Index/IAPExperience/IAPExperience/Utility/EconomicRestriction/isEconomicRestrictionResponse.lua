-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.EconomicRestriction.isEconomicRestrictionResponse
-- Decompile time: 0.50 ms

return function(a1) -- Line: 8
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if type(a1) == "table" then
            if a1.failureReason == nil then
                v1 = false

                if a1.FailureReason ~= nil then
                    v1 = a1.ExpirationTimeInMinutes ~= nil
                end
            else
                v1 = true

                if a1.expirationTimeInMinutes == nil then
                    v1 = false

                    if a1.FailureReason ~= nil then
                        v1 = a1.ExpirationTimeInMinutes ~= nil
                    end
                end
            end
        end
    end

    return v1
end