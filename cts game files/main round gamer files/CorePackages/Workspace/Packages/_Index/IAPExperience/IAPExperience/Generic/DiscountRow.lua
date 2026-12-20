-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.DiscountRow
-- Decompile time: 3.72 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local Parent = IAPExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local getIconRichText = Foundation.Utility.getIconRichText
local IconName = Foundation.Enums.IconName
local formatNumber = require(IAPExperience.Utility.formatNumber)
local LocalizationService = game:GetService("LocalizationService")
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local PriceLineItem = require(IAPExperience.Generic.PriceLineItem)
local DiscountType = require(IAPExperience.ProductPurchase.PricingTypes).DiscountType
local u41 = getIconRichText(IconName.Robux)

local function resolveLabel(a1, a2) -- Line: 29; types: a1: string?, a2: string
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return a2
end

local function RobloxSubscriptionDiscountRow(a1)
    -- Line: 36
    -- upvalues: LocalizationService (val), React (val), u41 (val), formatNumber (val), useLocalization (val)
    -- upvalues: PriceLineItem (val)
    -- types: a1: table
    local discount = a1.discount
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local useMemo = React.useMemo
    local v1 = {RobloxLocaleId, discount.amountInRobux}
    local v2 = useMemo(
        function() -- Line: 40; upvalues: u41 (upval), formatNumber (upval), RobloxLocaleId (val), discount (val)
            return string.format("- %s %s", u41, formatNumber(RobloxLocaleId, discount.amountInRobux))
        end,
        v1
    )
    v1 = useLocalization({
        discountLabel = if not (0 < discount.percent) then
            "IAPExperience.PurchasePrompt.Label.BlackbirdDiscountNoPercent"
        else
            {
                "IAPExperience.PurchasePrompt.Label.BlackbirdDiscountEligibleItems",
                discountPercentage = discount.percent,
            },
    })
    local createElement = React.createElement
    local v3 = {}
    local label = a1.label
    local discountLabel = v1.discountLabel
    v3.label = if label == nil then discountLabel else if label == "" then discountLabel else label
    v3.amount = v2
    v3.LayoutOrder = a1.LayoutOrder

    return createElement(PriceLineItem, v3)
end

local function GenericDiscountRow(a1)
    -- Line: 60
    -- upvalues: LocalizationService (val), React (val), u41 (val), formatNumber (val), useLocalization (val)
    -- upvalues: PriceLineItem (val)
    -- types: a1: table
    local discount = a1.discount
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local useMemo = React.useMemo
    local v1 = {RobloxLocaleId, discount.amountInRobux}
    local v2 = useMemo(
        function() -- Line: 64; upvalues: u41 (upval), formatNumber (upval), RobloxLocaleId (val), discount (val)
            return string.format("- %s %s", u41, formatNumber(RobloxLocaleId, discount.amountInRobux))
        end,
        v1
    )
    v1 = useLocalization({
        discountLabel = if not (0 < discount.percent) then
            "IAPExperience.PurchasePrompt.Label.GenericDiscountNoPercent"
        else
            {
                "IAPExperience.PurchasePrompt.Label.GenericDiscount",
                discountPercentage = discount.percent,
            },
    })
    local createElement = React.createElement
    local v3 = {}
    local label = a1.label
    local discountLabel = v1.discountLabel
    v3.label = if label == nil then discountLabel else if label == "" then discountLabel else label
    v3.amount = v2
    v3.LayoutOrder = a1.LayoutOrder

    return createElement(PriceLineItem, v3)
end

local u45 = {
    [DiscountType.BlackbirdSubscription] = RobloxSubscriptionDiscountRow,
    [DiscountType.RobloxPlusSubscription] = RobloxSubscriptionDiscountRow,
}

return function(a1) -- Line: 89; upvalues: u45 (val), GenericDiscountRow (val), React (val); types: a1: table
    return React.createElement(u45[a1.discount.type] or GenericDiscountRow, a1)
end