-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.DiscountSummary
-- Decompile time: 5.75 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local Parent = IAPExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Accordion = Foundation.Accordion
local View = Foundation.View
local Divider = Foundation.Divider
local formatNumber = require(IAPExperience.Utility.formatNumber)
local LocalizationService = game:GetService("LocalizationService")
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRobuxText = require(IAPExperience.Generic.Hooks.useRobuxText)
local useDiscountAccordionConfig = require(IAPExperience.Generic.Hooks.useDiscountAccordionConfig)
local DiscountType = (require(IAPExperience.ProductPurchase.PricingTypes)).DiscountType
local DiscountRow = require(IAPExperience.Generic.DiscountRow)
local PriceLineItem = require(IAPExperience.Generic.PriceLineItem)
local FFlagDiscountSummaryFullWidthHover = require(IAPExperience.Flags.FFlagDiscountSummaryFullWidthHover)
local u58 = utf8.char(57346)

return function(a1)
    -- Line: 34
    -- upvalues: LocalizationService (val), useRobuxText (val), React (val), DiscountRow (val), useLocalization (val)
    -- upvalues: u58 (val), formatNumber (val), DiscountType (val), useDiscountAccordionConfig (val)
    -- upvalues: PriceLineItem (val), View (val), FFlagDiscountSummaryFullWidthHover (val), Accordion (val)
    -- upvalues: Divider (val)
    -- types: a1: table
    local itemPrice = a1.itemPrice
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local discounts = itemPrice.discounts
    local u7 = useRobuxText(itemPrice.basePriceInRobux)
    local v1 = useRobuxText(itemPrice.priceInRobux)
    local v2 = {discounts}
    local v3, u17 = React.useMemo(
        function() -- Line: 42; upvalues: discounts (val), React (upval), DiscountRow (upval)
            local v1
            local v2 = 0
            local v3 = {}

            for i, v in ipairs(discounts) do
                if 0 < v.amountInRobux then
                    v2 = v2 + v.amountInRobux
                    v1 = "DiscountRow_" .. tostring(i)
                    v3[v1] = (React.createElement(
                        DiscountRow,
                        {
                            discount = v,
                            label = v.localizedDiscountAttribution,
                            LayoutOrder = i + 1,
                        }
                    ))
                end
            end

            return v2, v3
        end,
        v2
    )
    local u27 = useLocalization({
        Subtotal = "IAPExperience.PurchasePrompt.Label.Subtotal",
        Total = "IAPExperience.PurchasePrompt.Label.Total",
        BlackbirdSummary = {
            "IAPExperience.PurchasePrompt.Label.BlackbirdSummary",
            robuxIcon = u58,
            savingsAmount = formatNumber(RobloxLocaleId, v3),
        },
    })
    local v4 = {discounts}
    local v5 = useDiscountAccordionConfig({
        itemPrice = itemPrice,
        hasSubscriptionDiscount = React.useMemo(
            function() -- Line: 69; upvalues: discounts (val), DiscountType (upval)
                for i, v in ipairs(discounts) do
                    if v.type ~= DiscountType.BlackbirdSubscription
                        and v.type ~= DiscountType.RobloxPlusSubscription then
                        continue
                    end

                    return true
                end

                return false
            end,
            v4
        ),
        blackbirdSummaryText = u27.BlackbirdSummary,
        savingsSummary = a1.savingsSummary,
    })
    local showAccordion = v5.showAccordion
    local accordionHeaderText = v5.accordionHeaderText
    local accordionLeadingIcon = v5.accordionLeadingIcon
    local useMemo_3 = React.useMemo
    local v6 = {u27.Subtotal, u7, u17}
    local v7 = useMemo_3(
        function() -- Line: 91; upvalues: React (upval), PriceLineItem (upval), u27 (val), u7 (val), u17 (val)
            local v1 = {
                SubtotalRow = React.createElement(
                    PriceLineItem,
                    {LayoutOrder = 1, label = u27.Subtotal, amount = u7}
                ),
            }

            for k, v in pairs(u17) do
                v1[k] = v
            end

            return v1
        end,
        v6
    )

    if not showAccordion then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = {
                ["size-full-0 auto-y stroke-default radius-medium"] = true,
                ["padding-x-small"] = not FFlagDiscountSummaryFullWidthHover,
            },
        },
        {
            AccordionContent = React.createElement(
                Accordion.Root,
                {
                    size = "Small",
                    width = UDim.new(1, 0),
                    isContained = FFlagDiscountSummaryFullWidthHover,
                },
                {
                    SavingsItem = React.createElement(
                        Accordion.Item,
                        {
                            id = "discount",
                            isExpanded = false,
                            hasDivider = false,
                            LayoutOrder = 1,
                            leadingIcon = accordionLeadingIcon,
                            text = accordionHeaderText,
                        },
                        React.createElement(
                            View,
                            {tag = "col gap-xsmall size-full-0 auto-y"},
                            {
                                BreakdownSection = React.createElement(
                                    View,
                                    {
                                        LayoutOrder = 1,
                                        tag = "col gap-xsmall size-full-0 auto-y padding-y-xsmall",
                                    },
                                    v7
                                ),
                                BreakdownDivider = React.createElement(
                                    Divider,
                                    {LayoutOrder = 2}
                                ),
                                TotalRow = React.createElement(
                                    PriceLineItem,
                                    {
                                        textStyle = "text-caption-medium",
                                        tag = "row size-full-0 auto-y align-y-center padding-x-xsmall padding-top-small",
                                        LayoutOrder = 3,
                                        label = u27.Total,
                                        amount = v1,
                                    }
                                ),
                            }
                        )
                    ),
                }
            ),
        }
    )
end