-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Hooks.useDiscountAccordionConfig
-- Decompile time: 1.36 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local IconName = require(Parent.Foundation).Enums.IconName

require(Parent_2.ProductPurchase.PricingTypes)

return function(a1) -- Line: 24; upvalues: React (val), IconName (val); types: a1: table
    local itemPrice = a1.itemPrice
    local hasSubscriptionDiscount = a1.hasSubscriptionDiscount
    local blackbirdSummaryText = a1.blackbirdSummaryText
    local savingsSummary = a1.savingsSummary
    local v1 = false

    if itemPrice.priceInRobux < itemPrice.basePriceInRobux then
        v1 = hasSubscriptionDiscount or #itemPrice.discounts >= 2
    end

    local v2 = {savingsSummary, blackbirdSummaryText}
    local v3 = React.useMemo(
        function() -- Line: 33; upvalues: savingsSummary (val), blackbirdSummaryText (val)
            if savingsSummary ~= nil and savingsSummary ~= "" then
                return savingsSummary
            end

            return blackbirdSummaryText
        end,
        v2
    )
    local Tag = if hasSubscriptionDiscount then IconName.RobloxPlus else IconName.Tag

    return {showAccordion = v1, accordionHeaderText = v3, accordionLeadingIcon = Tag}
end