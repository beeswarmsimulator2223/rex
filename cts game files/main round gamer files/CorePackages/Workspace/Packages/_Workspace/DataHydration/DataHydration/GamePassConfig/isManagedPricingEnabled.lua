-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.GamePassConfig.isManagedPricingEnabled
-- Decompile time: 0.87 ms

require(script.Parent.GamePassConfigTypes)
return function(a1) -- Line: 7
    local enabledFeatures

    if a1.isManagedPricingEnabled ~= nil then
        return a1.isManagedPricingEnabled
    end

    if (if a1.priceInformation == nil then nil else a1.priceInformation.enabledFeatures) == nil then
        return nil
    end

    return table.find(enabledFeatures, "RegionalPricing") ~= nil
end