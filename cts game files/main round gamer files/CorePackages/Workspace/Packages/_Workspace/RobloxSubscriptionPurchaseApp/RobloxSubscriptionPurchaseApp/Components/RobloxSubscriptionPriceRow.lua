-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.RobloxSubscriptionPriceRow
-- Decompile time: 6.77 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local SignalsReact = require(Parent.SignalsReact)

require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

local View = Foundation.View
local Text = Foundation.Text
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getPeriodTypeDisplayLabel = require(RobloxSubscriptionPurchaseApp.Utils.getPeriodTypeDisplayLabel)
local getFreeTrialOffer = require(RobloxSubscriptionPurchaseApp.Utils.getFreeTrialOffer)
local isSupportedTrialPeriodType = require(RobloxSubscriptionPurchaseApp.Utils.isSupportedTrialPeriodType)
local FFlagRobloxPlusDynamicFreeTrialLength = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusDynamicFreeTrialLength)

return function(a1)
    -- Line: 24
    -- upvalues: RobloxSubscriptionStore (val), SignalsReact (val), getPeriodTypeDisplayLabel (val)
    -- upvalues: FFlagRobloxPlusDynamicFreeTrialLength (val), getFreeTrialOffer (val), isSupportedTrialPeriodType (val)
    -- upvalues: useLocalization (val), React (val), View (val), Text (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState((RobloxSubscriptionStore.get()).getRobloxSubscriptionProduct)
    local LocalizedPriceDisplayString = v1 and v1.LocalizedPriceDisplayString
    local PeriodType = v1 and v1.PeriodType
    local v2 = a1.isFreeTrial == true
    local v3 = getPeriodTypeDisplayLabel(PeriodType or "", false)
    local v4 = if not FFlagRobloxPlusDynamicFreeTrialLength then
        nil
    else
        if not v2 then nil else getFreeTrialOffer(v1)
    local v5 = if v4 == nil then
        nil
    else
        if not isSupportedTrialPeriodType(v4.PeriodType) then nil else v4
    local Duration = if not v5 then 1 else v5.Duration
    local v6 = {periodType = v3}

    if v5 then
        v6.trialPeriodLabel = getPeriodTypeDisplayLabel(v5.PeriodType, Duration > 1)
    end

    local v7 = useLocalization(v6)
    local v8 = useLocalization({
        price = {
            "Feature.RobloxSubscription.Label.BlackbirdPriceTag",
            price = LocalizedPriceDisplayString or "",
            periodType = v7.periodType,
        },
        freeTrialPrice = {
            "Feature.RobloxSubscription.Label.RobloxPlusPriceRowV2",
            boldStart = "<b>",
            boldEnd = "</b>",
            price = LocalizedPriceDisplayString or "",
            periodType = v7.periodType,
        },
        freeTrialPriceV3 = if not v5 then
            nil
        else
            {
                "Feature.RobloxSubscription.Label.RobloxPlusPriceRowV3",
                boldStart = "<b>",
                boldEnd = "</b>",
                price = LocalizedPriceDisplayString or "",
                periodType = v7.periodType,
                trialDuration = Duration,
                trialPeriodLabel = v7.trialPeriodLabel,
            },
    })

    if LocalizedPriceDisplayString and PeriodType then
        return React.createElement(
            View,
            {
                tag = "row auto-y size-full-0 align-y-center align-x-left gap-small",
                LayoutOrder = a1.layoutOrder,
            },
            {
                Price = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-title-medium content-emphasis text-align-x-left",
                        Text = if not v2 then
                            v8.price
                        else
                            if not v5 then v8.freeTrialPrice else v8.freeTrialPriceV3,
                        RichText = if not v2 then nil else true,
                    }
                ),
            }
        )
    end

    return nil
end