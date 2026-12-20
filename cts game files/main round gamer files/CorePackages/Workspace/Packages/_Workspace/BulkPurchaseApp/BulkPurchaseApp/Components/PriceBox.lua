-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.PriceBox
-- Decompile time: 10.59 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local DiscountSummary = (require(Parent.IAPExperience)).DiscountSummary
local BlackbirdUpsellBanner = require(Parent.RobloxSubscriptionPurchaseApp).Components.BlackbirdUpsellBanner
local OfferExpiryBadge = require(Parent.AvatarExperienceCommon).Components.OfferExpiryBadge
local useDiscountSummaryProps = require(BulkPurchaseApp.Hooks.useDiscountSummaryProps)
local PriceBoxLine = require(script.Parent.PriceBoxLine)
local PriceBoxLineVariantEnum = require(BulkPurchaseApp.Enums.PriceBoxLineVariantEnum)
local FFlagAddTimerToBulkPurchaseBuyButton = require(BulkPurchaseApp.Flags.FFlagAddTimerToBulkPurchaseBuyButton)
local FIntBulkPurchaseEnabledCountdownMS = require(BulkPurchaseApp.Flags.FIntBulkPurchaseEnabledCountdownMS)
local FFlagAXAddPlusUpsellToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddPlusUpsellToBulkPurchase)
local FFlagAXAddOffersToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)
local FFlagBulkPurchaseTestPurchaseHint = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseTestPurchaseHint)
local u67 = {
    heading = "CoreScripts.BulkPurchasePrompt.RequestPrompt.PriceBox.TotalCost",
    currentBalanceLine = "CoreScripts.BulkPurchasePrompt.RequestPrompt.PriceBox.CurrentBalance",
    projectedBalanceLine = "CoreScripts.BulkPurchasePrompt.RequestPrompt.PriceBox.NewBalance",
    missingRobuxLine = "CoreScripts.BulkPurchasePrompt.RequestPrompt.PriceBox.MissingRobux",
    confirmCTA = "CoreScripts.BulkPurchasePrompt.RequestPrompt.PriceBox.ConfirmCTA",
    buyRobuxCTA = "CoreScripts.BulkPurchasePrompt.RequestPrompt.PriceBox.BuyRobuxCTA",
    testPurchaseDisclaimer = "IAPExperience.PurchasePrompt.Text.TestPurchase",
}

require(BulkPurchaseApp.Store.Types)

return function(a1)
    -- Line: 58
    -- upvalues: useLocalization (val), u67 (val), useDiscountSummaryProps (val), FFlagAXAddOffersToBulkPurchase (val)
    -- upvalues: useTokens (val), React (val), Foundation (val), OfferExpiryBadge (val), View (val), PriceBoxLine (val)
    -- upvalues: PriceBoxLineVariantEnum (val), DiscountSummary (val), FFlagAddTimerToBulkPurchaseBuyButton (val)
    -- upvalues: FIntBulkPurchaseEnabledCountdownMS (val), FFlagAXAddPlusUpsellToBulkPurchase (val)
    -- upvalues: BlackbirdUpsellBanner (val), FFlagBulkPurchaseTestPurchaseHint (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization(u67)
    local v3 = useDiscountSummaryProps(a1.discountInformation, a1.totalCost, if not FFlagAXAddOffersToBulkPurchase then nil else if not a1.offerData then nil else a1.offerData.savingsSummary)
    local v4 = nil

    if FFlagAXAddOffersToBulkPurchase then
        local u23 = useTokens()
        local useMemo = React.useMemo
        v1 = {a1.offerData, a1.toggleOfferSelected}
        v4 = useMemo(
            function()
                -- Line: 69
                -- upvalues: a1 (val), React (upval), Foundation (upval), u23 (val), OfferExpiryBadge (upval)
                local v1 = {}
                local offersAvailable = if not a1.offerData then
                    nil
                else
                    a1.offerData.offersAvailable
                local toggleOfferSelected = a1.toggleOfferSelected

                if offersAvailable and toggleOfferSelected then
                    local createElement, v2, v3
                    local v4 = nil
                    local v5 = nil

                    for i, j in offersAvailable, v4, v5 do
                        v3 = "Offer_" .. i
                        createElement = React.createElement
                        v2 = {
                            Text = "",
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Selectable = false,
                            LayoutOrder = 0,
                        }

                        v2[React.Event.Activated] = function()
                            -- Line: 86
                            -- upvalues: toggleOfferSelected (val), i (val)
                            toggleOfferSelected(i)
                        end

                        v1[v3] = (createElement(
                            "TextButton",
                            v2,
                            {
                                Content = React.createElement(
                                    Foundation.View,
                                    {
                                        tag = "row gap-medium auto-xy align-y-center",
                                        Position = UDim2.fromOffset(u23.Stroke.Standard, 0),
                                    },
                                    {
                                        Checkbox = React.createElement(
                                            Foundation.Checkbox,
                                            {
                                                LayoutOrder = 1,
                                                label = j.localizedDescription,
                                                isChecked = j.selected,
                                                onActivated = function() -- Line: 98; upvalues: toggleOfferSelected (val), i (val)
                                                    toggleOfferSelected(i)
                                                end,
                                                size = Foundation.Enums.InputSize.Small,
                                            }
                                        ),
                                        ExpiryBadge = if not j.expirationTimeUtc then
                                            nil
                                        else
                                            React.createElement(
                                                OfferExpiryBadge,
                                                {layoutOrder = 2, expirationTimeInUTC = j.expirationTimeUtc}
                                            ),
                                    }
                                ),
                            }
                        ))
                    end
                end

                return v1
            end,
            v1
        )
    end

    local createElement = React.createElement
    v1 = {}
    local createElement_2 = React.createElement
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {
        PriceBoxCurrentBalance = React.createElement(
            PriceBoxLine,
            {LayoutOrder = 1, text = v2.currentBalanceLine, amount = a1.currentBalance}
        ),
    }
    local createElement_5 = React.createElement
    local v7 = {LayoutOrder = 2}
    local missingRobuxLine = if not a1.missingRobux then
        v2.projectedBalanceLine
    else
        v2.missingRobuxLine
    v7.text = missingRobuxLine
    v7.amount = math.abs(a1.totalCost - a1.currentBalance)
    v7.variant = if not a1.missingRobux then nil else PriceBoxLineVariantEnum.Danger
    v6.PriceBoxProjectedBalance = createElement_5(PriceBoxLine, v7)
    v5.BalanceLines = createElement_3(
        View,
        {LayoutOrder = 1, tag = "col gap-xsmall size-full-0 auto-y"},
        v6
    )
    v5.OfferCheckboxes = if not FFlagAXAddOffersToBulkPurchase or next(v4) == nil then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "col gap-medium size-full-0 auto-y padding-top-medium", LayoutOrder = 2},
            v4
        )
    v5.DiscountSummary = if not v3 then
        nil
    else
        React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = if not FFlagAXAddOffersToBulkPurchase then 2 else 3,
            },
            {Content = React.createElement(DiscountSummary, v3)}
        )
    v5.PriceBoxHeader = React.createElement(
        PriceBoxLine,
        {
            text = v2.heading,
            amount = a1.totalCost,
            originalPrice = if not a1.discountInformation then nil else a1.discountInformation.originalPrice,
            variant = PriceBoxLineVariantEnum.Highlight,
            LayoutOrder = if not FFlagAXAddOffersToBulkPurchase then 3 else 4,
        }
    )
    v1.LineItems = createElement_2(
        View,
        {LayoutOrder = 1, tag = "col gap-large size-full-0 auto-y"},
        v5
    )
    local createElement_8 = React.createElement
    local Button = Foundation.Button
    local v8 = {LayoutOrder = 2}
    local buyRobuxCTA = if not a1.missingRobux then v2.confirmCTA else v2.buyRobuxCTA
    v8.text = buyRobuxCTA
    local onAccept = a1.onAccept
        or function() -- Line: 169
        end
    v8.onActivated = onAccept
    v8.variant = Foundation.Enums.ButtonVariant.Emphasis
    v8.size = Foundation.Enums.InputSize.Medium
    v8.width = UDim.new(1, 0)
    v8.ref = a1.buttonRef
    v8.isDisabled = a1.isDisabled
    v8.inputDelay = if not FFlagAddTimerToBulkPurchaseBuyButton then
        nil
    else
        math.max(0, FIntBulkPurchaseEnabledCountdownMS) / 1000
    v1.PriceBoxConfirmButton = createElement_8(Button, v8)
    v1.BlackbirdUpsellBanner = if not FFlagAXAddPlusUpsellToBulkPurchase
        or not a1.shouldShowBlackbirdUpsellBanner
            or not a1.blackbirdUpsellBannerProductInfo or not a1.onBlackbirdUpsellActivated then
        nil
    else
        React.createElement(
            BlackbirdUpsellBanner,
            {
                LayoutOrder = 3,
                productInfo = a1.blackbirdUpsellBannerProductInfo,
                onActivated = a1.onBlackbirdUpsellActivated,
            }
        )
    v1.TestPurchaseDisclaimer = if not FFlagBulkPurchaseTestPurchaseHint or not a1.isTestPurchase then
        nil
    else
        React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 4,
                tag = "wrap size-full-0 auto-y text-caption-small text-wrap text-align-x-center",
                Text = v2.testPurchaseDisclaimer,
            }
        )

    return createElement(
        View,
        {
            tag = "col align-x-center gap-xxlarge size-full-0 auto-y padding-xxlarge radius-medium bg-surface-100",
        },
        v1
    )
end