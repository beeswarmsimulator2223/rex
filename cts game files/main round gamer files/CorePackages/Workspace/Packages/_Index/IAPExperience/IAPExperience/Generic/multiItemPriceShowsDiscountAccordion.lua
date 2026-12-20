-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.multiItemPriceShowsDiscountAccordion
-- Decompile time: 0.81 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
require(IAPExperience.ProductPurchase.PricingTypes)

local multiItemPriceQualifiesForDetailsDiscountSummary = require(IAPExperience.Generic.multiItemPriceQualifiesForDetailsDiscountSummary)

return function(a1) -- Line: 16; upvalues: multiItemPriceQualifiesForDetailsDiscountSummary (val)
    if not a1 then
        return false
    end

    local basePriceInRobux = a1.basePriceInRobux
    local priceInRobux = a1.priceInRobux

    if typeof(basePriceInRobux) == "number"
        and typeof(priceInRobux) == "number"
        and not (basePriceInRobux <= priceInRobux) then
        return multiItemPriceQualifiesForDetailsDiscountSummary(a1)
    end

    return false
end