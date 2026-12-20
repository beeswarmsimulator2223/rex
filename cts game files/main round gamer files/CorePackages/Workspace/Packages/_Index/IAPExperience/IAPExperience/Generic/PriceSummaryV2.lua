-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.PriceSummaryV2
-- Decompile time: 5.64 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local Divider = Foundation.Divider
local useLocalization = require(Parent_2.Localization).Hooks.useLocalization
local useRobuxText = require(Parent.Generic.Hooks.useRobuxText)
local usePlaceholderLocalization = require(Parent.Generic.Hooks.usePlaceholderLocalization)
local PriceLineItem = require(Parent.Generic.PriceLineItem)
local DiscountRow = require(Parent.Generic.DiscountRow)
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent.Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements

require(Parent.ProductPurchase.PricingTypes)

local u50 = game:DefineFastFlag("PriceSummaryV2UseLocalizedBreakdown", false)

local function shouldShowPriceBreakdown(a1) -- Line: 42
    if not a1 then
        return false
    end

    local basePriceInRobux = a1.basePriceInRobux
    local priceInRobux = a1.priceInRobux
    local v1 = false

    if typeof(basePriceInRobux) == "number" then
        v1 = false

        if typeof(priceInRobux) == "number" then
            v1 = priceInRobux < basePriceInRobux
        end
    end

    return v1
end

return function(a1)
    -- Line: 53
    -- upvalues: useLocalization (val), FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val)
    -- upvalues: usePlaceholderLocalization (val), u50 (val), useRobuxText (val), React (val), PriceLineItem (val)
    -- upvalues: DiscountRow (val), View (val), Divider (val), Text (val)
    -- types: a1: table
    local v1, v2
    local itemPrice = a1.itemPrice
    local priceInRobux = if not itemPrice then a1.amount else itemPrice.priceInRobux

    if itemPrice then
        local basePriceInRobux = itemPrice.basePriceInRobux
        local priceInRobux_2 = itemPrice.priceInRobux
        v2 = false

        if typeof(basePriceInRobux) == "number" then
            v2 = false

            if typeof(priceInRobux_2) == "number" then
                v2 = priceInRobux_2 < basePriceInRobux
            end
        end
    else
        v2 = false
    end

    local v3 = useLocalization({
        Total = "Feature.Catalog.Label.TotalUnformatted",
        TotalPrice = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
            nil
        else
            "IAPExperience.PurchasePrompt.Label.TotalPriceV2",
    })
    local v4 = usePlaceholderLocalization({
        TotalLabel = "IAPExperience.PurchasePrompt.Label.Total",
        SubtotalLabel = if not a1.subtotalItemCount then
            "IAPExperience.PurchasePrompt.Label.Subtotal"
        else
            {
                "IAPExperience.PurchasePrompt.Label.SubtotalWithItemCount",
                itemCount = a1.subtotalItemCount,
            },
    })

    if u50 then
        v4 = useLocalization({
            TotalLabel = "IAPExperience.PurchasePrompt.Label.Total",
            SubtotalLabel = if not a1.subtotalItemCount then
                "IAPExperience.PurchasePrompt.Label.Subtotal"
            else
                {
                    "IAPExperience.PurchasePrompt.Label.SubtotalWithItemCount",
                    itemCount = a1.subtotalItemCount,
                },
        })
    end

    local basePriceInRobux_2 = if not v2 then
        priceInRobux or 0
    else
        if not itemPrice then priceInRobux or 0 else itemPrice.basePriceInRobux
    local v5 = useRobuxText(priceInRobux)
    local v6 = useRobuxText(basePriceInRobux_2 or 0)

    if v2 and itemPrice then
        local v7 = {}
        local v8 = 1
        v7.SubtotalRow = React.createElement(
            PriceLineItem,
            {label = v4.SubtotalLabel, amount = v6, LayoutOrder = v8}
        )
        v8 = v8 + 1

        for i, v in ipairs(itemPrice.discounts) do
            if 0 < v.amountInRobux then
                v1 = "DiscountRow_" .. tostring(i)
                v7[v1] = (React.createElement(
                    DiscountRow,
                    {discount = v, label = v.localizedDiscountAttribution, LayoutOrder = v8}
                ))
                v8 = v8 + 1
            end
        end

        v7.BreakdownDivider = React.createElement(
            View,
            {tag = "col size-full-0 auto-y shrink-0 self-stretch padding-top-small", LayoutOrder = v8},
            {
                Line = React.createElement(
                    Divider,
                    {tag = "size-full-0 auto-y"}
                ),
            }
        )
        v8 = v8 + 1
        v7.TotalRow = React.createElement(
            PriceLineItem,
            {
                textStyle = "text-title-medium",
                tag = "row size-full-0 auto-y align-y-center padding-x-xsmall padding-y-xsmall",
                label = v4.TotalLabel,
                amount = v5,
                LayoutOrder = v8,
            }
        )

        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y padding-left-xxsmall padding-right-xxsmall padding-top-small padding-bottom-xsmall",
            },
            {
                BorderContainer = React.createElement(
                    View,
                    {
                        tag = "col size-full-0 auto-y shrink-0 radius-medium padding-x-large padding-y-small stroke-default gap-xsmall",
                    },
                    v7
                ),
            }
        )
    end

    local createElement_6 = React.createElement
    local v9 = {}
    local createElement_7 = React.createElement
    v1 = {}
    local createElement_8 = React.createElement
    local v10 = {
        LayoutOrder = 1,
        tag = "row gap-small align-y-center align-x-start padding-y-xsmall",
        Size = UDim2.new(0.5, 0, 0, 0),
    }
    local v11 = {}
    local createElement_9 = React.createElement
    local v12 = {LayoutOrder = 1}
    local TotalPrice = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        v3.Total
    else
        v3.TotalPrice
    v12.Text = TotalPrice
    v12.tag = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        "auto-xy text-label-medium content-default text-align-x-left padding-y-xsmall"
    else
        "auto-xy text-title-medium content-default text-align-x-left padding-y-xsmall"
    v11.RobuxAmount = createElement_9(Text, v12)
    v1.LeftSide = createElement_8(View, v10, v11)
    local createElement_10 = React.createElement
    v10 = {
        LayoutOrder = 2,
        tag = "row align-y-center align-x-right gap-large padding-y-xsmall",
        Size = UDim2.new(0.5, 0, 0, 0),
    }
    v11 = {}
    local v13 = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-label-medium content-emphasis text-align-x-right padding-y-xsmall",
                Text = v5,
            }
        )
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-title-medium content-emphasis text-align-x-right padding-y-xsmall",
                RichText = true,
                Text = v5,
            }
        )
    v11.RobuxPrice = v13
    v1.RightSide = createElement_10(View, v10, v11)
    v9.BorderContainer = createElement_7(
        View,
        {
            tag = "auto-xy align-y-center align-x-center radius-medium padding-x-large row stroke-default padding-y-xsmall",
        },
        v1
    )

    return createElement_6(
        View,
        {
            tag = "size-full-1300 padding-left-xxsmall padding-right-xxsmall padding-top-small padding-bottom-large",
        },
        v9
    )
end