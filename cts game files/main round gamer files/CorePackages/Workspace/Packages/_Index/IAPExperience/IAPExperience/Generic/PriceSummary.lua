-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.PriceSummary
-- Decompile time: 3.74 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local formatNumber = require(Parent.Utility.formatNumber)
local LocalizationService = game:GetService("LocalizationService")
local useLocalization = require(Parent_2.Localization).Hooks.useLocalization
local useRobuxText = require(Parent.Generic.Hooks.useRobuxText)
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent.Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements

require(Parent.ProductPurchase.PricingTypes)

return function(a1)
    -- Line: 29
    -- upvalues: useLocalization (val), FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val), React (val)
    -- upvalues: formatNumber (val), LocalizationService (val), useRobuxText (val), View (val), Text (val)
    -- types: a1: table
    local priceInRobux = if not a1.itemPrice then a1.amount else a1.itemPrice.priceInRobux
    local v1 = useLocalization({
        Total = "Feature.Catalog.Label.TotalUnformatted",
        TotalPrice = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
            nil
        else
            "IAPExperience.PurchasePrompt.Label.TotalPriceV2",
    })
    local useMemo = React.useMemo
    local v2 = {priceInRobux, LocalizationService.RobloxLocaleId}
    local v3 = useMemo(
        function() -- Line: 38; upvalues: formatNumber (upval), LocalizationService (upval), priceInRobux (val)
            return (utf8.char(57346))
                .. " " .. formatNumber(LocalizationService.RobloxLocaleId, priceInRobux or 0)
        end,
        v2
    )

    if FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        v3 = useRobuxText(priceInRobux)
    end

    local createElement = React.createElement
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {
        LayoutOrder = 1,
        tag = "row gap-small align-y-center align-x-start padding-y-xsmall",
        Size = UDim2.new(0.5, 0, 1, 0),
    }
    local v7 = {}
    local createElement_4 = React.createElement
    local v8 = {LayoutOrder = 1}
    local TotalPrice = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        v1.Total
    else
        v1.TotalPrice
    v8.Text = TotalPrice
    v8.tag = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        "auto-xy text-label-medium content-default text-align-x-left padding-y-xsmall"
    else
        "auto-xy text-title-medium content-default text-align-x-left padding-y-xsmall"
    v7.RobuxAmount = createElement_4(Text, v8)
    v5.LeftSide = createElement_3(View, v6, v7)
    local createElement_5 = React.createElement
    v6 = {
        LayoutOrder = 2,
        tag = "row align-y-center align-x-right gap-large padding-y-xsmall",
        Size = UDim2.new(0.5, 0, 1, 0),
    }
    v7 = {}
    local v9 = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-label-medium content-emphasis text-align-x-right padding-y-xsmall",
                Text = v3,
            }
        )
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-title-medium content-emphasis text-align-x-right padding-y-xsmall",
                RichText = true,
                Text = v3,
            }
        )
    v7.RobuxPrice = v9
    v5.RightSide = createElement_5(View, v6, v7)
    v4.BorderContainer = createElement_2(
        View,
        {
            tag = "auto-xy align-y-center align-x-center radius-medium padding-x-large row stroke-default padding-y-xsmall",
        },
        v5
    )

    return createElement(
        View,
        {
            tag = "size-full-1300 padding-left-xxsmall padding-right-xxsmall padding-top-small padding-bottom-large",
        },
        v4
    )
end