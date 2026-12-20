-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.BlackbirdSheetContent
-- Decompile time: 53.28 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local handleBackButtonAction = require(RobloxSubscriptionPurchaseApp.Actions.handleBackButtonAction)
local View = Foundation.View
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local Button = Foundation.Button
local getIconRichText = Foundation.Utility.getIconRichText
local Enums = Foundation.Enums
local IconName = Enums.IconName
local FillBehavior = Enums.FillBehavior
local ButtonVariant = Enums.ButtonVariant

require(RobloxSubscriptionPurchaseApp.types)

local RobloxSubscriptionPriceRow = require(script.Parent.RobloxSubscriptionPriceRow)
local RobloxSubscriptionFeatureList = require(script.Parent.RobloxSubscriptionFeatureList)
local LegalDisclosure = require(script.Parent.LegalDisclosure)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local performRobloxSubscriptionPurchase = require(RobloxSubscriptionPurchaseApp.Actions.performRobloxSubscriptionPurchase)
local finalizeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.finalizeRobloxSubscriptionUpsellFlow)
local completeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local logSubscriptionPurchaseFlowEvent = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local FFlagEnableSubscriptionPurchaseFlowEventIngest = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local isRobloxSubscriptionProductFreeTrial = require(RobloxSubscriptionPurchaseApp.Utils.isRobloxSubscriptionProductFreeTrial)
local getFreeTrialOffer = require(RobloxSubscriptionPurchaseApp.Utils.getFreeTrialOffer)
local getPeriodTypeDisplayLabel = require(RobloxSubscriptionPurchaseApp.Utils.getPeriodTypeDisplayLabel)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local SignalsReact = require(Parent.SignalsReact)
local FFlagSupportFreeTrial = require(RobloxSubscriptionPurchaseApp.Flags.FFlagSupportFreeTrial)
local FFlagEnablePlusReferralLandingSheet = require(Parent.SharedFlags).FFlagEnablePlusReferralLandingSheet
local FIntPlusReferralRewardRobux = require(Parent.SharedFlags).FIntPlusReferralRewardRobux
local useReferrerName = require(RobloxSubscriptionPurchaseApp.Hooks.useReferrerName)
local PlusHeroContent = require(script.Parent.PlusHeroContent)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local u125 = FoundationCloudAssets.Assets["pictograms/plus_robux"]

FoundationCloudAssets.preloadAsset("pictograms/plus_robux")

local FFlagRobloxPlusDynamicFreeTrialLength = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusDynamicFreeTrialLength)
local FFlagEnablePlusReferralLegalDisclosure = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnablePlusReferralLegalDisclosure)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagRobloxPlusSheetSubtitle = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetSubtitle)
local FFlagRobloxPlusSheetLayoutOptions = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)
local RobloxPlusSheetKind = require(RobloxSubscriptionPurchaseApp.Enums.RobloxPlusSheetKind)
local TTSheetSlots = require(script.Parent.TTSheetSlots)
local GuiService = game:GetService("GuiService")
local u163 = {
    [PromptState.SubscriptionPurchaseInProgress] = true,
    [PromptState.SubscriptionStatusPolling] = true,
}
local u168 = {showTitleIcon = true, showPriceOnCta = false, compactLayout = false}

local function getLayoutOptions(a1) -- Line: 86
    return {
        showTitleIcon = a1.showTitleIcon ~= false,
        leadingBenefits = a1.leadingBenefits,
        showRobuxTransferBenefit = a1.showRobuxTransferBenefit,
        showPriceOnCta = a1.showPriceOnCta == true,
        compactLayout = a1.compactLayout == true,
    }
end

return function()
    -- Line: 100
    -- upvalues: RobloxSubscriptionStore (val), SignalsReact (val), FFlagEnablePlusReferralLandingSheet (val)
    -- upvalues: useReferrerName (val), useLocalization (val), FIntPlusReferralRewardRobux (val)
    -- upvalues: isRobloxSubscriptionProductFreeTrial (val), FFlagRobloxPlusDynamicFreeTrialLength (val)
    -- upvalues: getFreeTrialOffer (val), FFlagRobloxPlusSheetSubtitle (val), FFlagRobloxPlusSheetLayoutOptions (val)
    -- upvalues: u168 (val), getPeriodTypeDisplayLabel (val), React (val)
    -- upvalues: FFlagEnableSubscriptionPurchaseFlowEventIngest (val), logSubscriptionPurchaseFlowEvent (val)
    -- upvalues: logRobloxSubscriptionUpsellCounter (val), RobloxSubscriptionUpsellTelemetry (val), PromptState (val)
    -- upvalues: finalizeRobloxSubscriptionUpsellFlow (val), completeRobloxSubscriptionUpsellFlow (val)
    -- upvalues: performRobloxSubscriptionPurchase (val), u163 (val), GuiService (val), FFlagTTOnboardingSheet (val)
    -- upvalues: TTSheetSlots (val), RobloxPlusSheetKind (val), View (val), Button (val), FillBehavior (val)
    -- upvalues: ButtonVariant (val), LegalDisclosure (val), FFlagSupportFreeTrial (val)
    -- upvalues: FFlagEnablePlusReferralLegalDisclosure (val), Text (val), PlusHeroContent (val), u125 (val)
    -- upvalues: getIconRichText (val), IconName (val), RobloxSubscriptionPriceRow (val)
    -- upvalues: RobloxSubscriptionFeatureList (val), Sheet (val), handleBackButtonAction (val)
    local v1, v2, v3, v4, v5
    local u2 = RobloxSubscriptionStore.get()
    local u4 = u2.getOnCtaOverride()
    local v6 = SignalsReact.useSignalState(u2.getPurchaseUIOptions)
    local v7 = SignalsReact.useSignalState(u2.getPromptState)
    local v8 = if not FFlagEnablePlusReferralLandingSheet then
        nil
    else
        SignalsReact.useSignalState(u2.getReferrerId)
    local v9 = if not FFlagEnablePlusReferralLandingSheet then nil else useReferrerName(v8)
    local v10 = useLocalization({
        title = "Feature.RobloxSubscription.Title.GetBlackbird",
        buttonText = "Feature.RobloxSubscription.Action.Subscribe",
        getFreeTrialText = "Feature.RobloxSubscription.Action.TryItForFree",
        referralTitle = if not FFlagEnablePlusReferralLandingSheet then
            nil
        else
            "Feature.RobloxSubscription.Heading.ReferralRecipientJoin",
        referralInvite = if not FFlagEnablePlusReferralLandingSheet then
            nil
        else
            {
                "Feature.RobloxSubscription.Description.ReferralRecipientInvite",
                username = v9 or "",
                amount = tostring(FIntPlusReferralRewardRobux),
            },
    })
    local v11 = SignalsReact.useSignalState(u2.getRobloxSubscriptionProduct)
    local v12 = isRobloxSubscriptionProductFreeTrial(v11)
    local v13 = if not FFlagRobloxPlusDynamicFreeTrialLength then nil else getFreeTrialOffer(v11)
    local referralInvite = if not FFlagEnablePlusReferralLandingSheet then
        nil
    else
        if not v9 then nil else if v9 == "" then nil else v10.referralInvite
    local description = if not v6.description then
        if not FFlagEnablePlusReferralLandingSheet then
            nil
        else
            if not referralInvite then nil else referralInvite
    else
        v6.description
    local subtitle = if not FFlagRobloxPlusSheetSubtitle then nil else v6.subtitle
    local getFreeTrialText = if not v12 then v10.buttonText else v10.getFreeTrialText

    if not FFlagRobloxPlusSheetLayoutOptions then
        v1 = u168
    else
        v1 = {
            showTitleIcon = v6.showTitleIcon ~= false,
            leadingBenefits = v6.leadingBenefits,
            showRobuxTransferBenefit = v6.showRobuxTransferBenefit,
        }
        v1.showPriceOnCta = v6.showPriceOnCta == true
        v1.compactLayout = v6.compactLayout == true
    end

    local showTitleIcon = v1.showTitleIcon
    local showPriceOnCta = v1.showPriceOnCta
    local compactLayout = v1.compactLayout
    local LocalizedPriceDisplayString = if not showPriceOnCta then
        nil
    else
        if not v11 then nil else v11.LocalizedPriceDisplayString
    local PeriodType = if not showPriceOnCta then nil else if not v11 then nil else v11.PeriodType
    local v14 = showPriceOnCta and not v12 and LocalizedPriceDisplayString ~= nil
    local v15 = showPriceOnCta and v12

    if not FFlagRobloxPlusSheetLayoutOptions then
        v2 = nil
    else
        v2 = useLocalization({
            periodType = if not v14 then nil else getPeriodTypeDisplayLabel(tostring(PeriodType or ""), false),
        })
    end

    if not FFlagRobloxPlusSheetLayoutOptions then
        v3 = nil
    else
        v3 = useLocalization({
            priceTag = if not v14 or not v2 then
                nil
            else
                {
                    "Feature.RobloxSubscription.Label.BlackbirdPriceTag",
                    price = LocalizedPriceDisplayString,
                    periodType = v2.periodType,
                },
        })
    end

    local v16 = 0
    local u215 = nil

    if FFlagRobloxPlusSheetLayoutOptions then
        local v17, v18 = React.useState(0)
        v16 = v17
        u215 = v18
    end

    local ctaText = if not v6.ctaText then
        if not v14 then getFreeTrialText else if not v3 then getFreeTrialText else v3.priceTag
    else
        v6.ctaText
    local showLegalDisclosure = if v6.showLegalDisclosure == nil then true else v6.showLegalDisclosure
    local noPurchaseMethodRequired = if v6.noPurchaseMethodRequired == nil then
        false
    else
        v6.noPurchaseMethodRequired
    local v19 = React.useCallback(
        function(a1)
            -- Line: 199
            -- upvalues: FFlagEnableSubscriptionPurchaseFlowEventIngest (upval)
            -- upvalues: logSubscriptionPurchaseFlowEvent (upval), logRobloxSubscriptionUpsellCounter (upval)
            -- upvalues: RobloxSubscriptionUpsellTelemetry (upval)
            -- types: a1: userdata?
            if a1 then
                if FFlagEnableSubscriptionPurchaseFlowEventIngest then
                    logSubscriptionPurchaseFlowEvent("SubscriptionUpsellModalShown")
                end

                logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellModalShownCounter)
            end
        end,
        {}
    )

    local function onSubscribe()
        -- Line: 210
        -- upvalues: FFlagEnableSubscriptionPurchaseFlowEventIngest (upval), logSubscriptionPurchaseFlowEvent (upval)
        -- upvalues: logRobloxSubscriptionUpsellCounter (upval), RobloxSubscriptionUpsellTelemetry (upval), u4 (val)
        -- upvalues: u2 (val), PromptState (upval), finalizeRobloxSubscriptionUpsellFlow (upval)
        -- upvalues: completeRobloxSubscriptionUpsellFlow (upval), performRobloxSubscriptionPurchase (upval)
        if FFlagEnableSubscriptionPurchaseFlowEventIngest then
            logSubscriptionPurchaseFlowEvent("SubscriptionUpsellSubscribeClicked")
        end

        logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellModalBuyButtonClickedCounter)

        if not u4 then
            performRobloxSubscriptionPurchase()
            return
        end

        u2.setPromptState(PromptState.SubscriptionPurchaseRequested)

        u4(
            function() -- Line: 222; upvalues: u2 (upval), finalizeRobloxSubscriptionUpsellFlow (upval)
                u2.setDidTryPurchasing(true)
                finalizeRobloxSubscriptionUpsellFlow(true)
            end,
            function() -- Line: 225; upvalues: completeRobloxSubscriptionUpsellFlow (upval)
                completeRobloxSubscriptionUpsellFlow()
            end
        )
    end

    local v20 = u163[v7] == true
    local v21 = FFlagEnablePlusReferralLandingSheet and referralInvite ~= nil
    local v22 = if not FFlagEnablePlusReferralLandingSheet then
        false
    else
        GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small
    local v23 = if not FFlagTTOnboardingSheet then
        nil
    else
        TTSheetSlots({
            purchaseUIOptions = v6,
            isLoading = v20,
            onActivated = onSubscribe,
            onButtonMounted = v19,
        })

    if v23 and v6.sheetKind == RobloxPlusSheetKind.TT then
        return v23
    end

    local createElement = React.createElement
    local v24 = {}
    local createElement_2 = React.createElement
    local v25 = {
        LayoutOrder = 1,
        ref = v19,
        text = ctaText,
        onActivated = onSubscribe,
        fillBehavior = FillBehavior.Fill,
        variant = ButtonVariant.Emphasis,
        isLoading = v20,
    }
    v24.SubscribeButton = createElement_2(Button, v25)

    if not showLegalDisclosure then
        v4 = nil
    else
        local createElement_3 = React.createElement
        v25 = {layoutOrder = 2, ctaText = ctaText}
        v25.isFreeTrial = if not FFlagSupportFreeTrial then nil else v12
        v25.isReferral = if not FFlagEnablePlusReferralLegalDisclosure then nil else v21
        v25.shortenFreeTrialTerms = noPurchaseMethodRequired
        v25.trialDuration = if not v13 then nil else v13.Duration
        v25.trialPeriodType = if not v13 then nil else v13.PeriodType
        v25.billingPeriodType = if not v13 then nil else if not v11 then nil else v11.PeriodType
        v4 = createElement_3(LegalDisclosure, v25)
    end

    v24.LegalDisclosure = v4
    local v26 = createElement(
        View,
        {
            LayoutOrder = 1,
            tag = if not compactLayout then
                "row wrap align-x-center gap-medium size-full-0 auto-xy"
            else
                "row wrap align-x-center gap-small size-full-0 auto-xy",
        },
        v24
    )
    local v27 = {
        Subtitle = if not subtitle then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 0,
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                    Text = subtitle,
                }
            ),
    }
    v27.HeroContent = if not v21 then
        nil
    else
        React.createElement(
            PlusHeroContent,
            {
                layoutOrder = 1,
                titleRichText = true,
                pictogram = u125,
                title = ("%* %* %*"):format(v10.referralTitle, getIconRichText(IconName.Robux), (tostring(FIntPlusReferralRewardRobux))),
                subtitle = referralInvite,
            }
        )
    local v28 = if v21 then
        React.createElement(
            RobloxSubscriptionPriceRow,
            {
                layoutOrder = if not FFlagEnablePlusReferralLandingSheet then 1 else 4,
                isFreeTrial = v12,
            }
        )
    else
        if description == nil then
            if description == nil then
                React.createElement(
                    RobloxSubscriptionPriceRow,
                    {
                        layoutOrder = if not FFlagEnablePlusReferralLandingSheet then 1 else 4,
                        isFreeTrial = v12,
                    }
                )
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                        LayoutOrder = if not FFlagEnablePlusReferralLandingSheet then 1 else 4,
                        Text = description,
                    }
                )
        else
            if v15 then
                React.createElement(
                    View,
                    {
                        tag = "col gap-small size-full-0 auto-y",
                        LayoutOrder = if not FFlagEnablePlusReferralLandingSheet then 1 else 4,
                    },
                    {
                        Description = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                                Text = description,
                            }
                        ),
                        TrialPriceRow = React.createElement(
                            RobloxSubscriptionPriceRow,
                            {layoutOrder = 2, isFreeTrial = v12}
                        ),
                    }
                )
            else
                if description == nil then
                    React.createElement(
                        RobloxSubscriptionPriceRow,
                        {
                            layoutOrder = if not FFlagEnablePlusReferralLandingSheet then 1 else 4,
                            isFreeTrial = v12,
                        }
                    )
                else
                    React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                            LayoutOrder = if not FFlagEnablePlusReferralLandingSheet then 1 else 4,
                            Text = description,
                        }
                    )
    v27.PriceRow = v28
    v27.FeatureList = React.createElement(
        RobloxSubscriptionFeatureList,
        {
            layoutOrder = if not FFlagEnablePlusReferralLandingSheet then 2 else 5,
            noPurchaseMethodRequired = noPurchaseMethodRequired,
            compact = v21 and v22,
            leadingBenefits = v1.leadingBenefits,
            showRobuxTransfer = v1.showRobuxTransferBenefit,
            dense = if not compactLayout then nil else true,
        }
    )
    v27.Actions = if not compactLayout then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 6, tag = "size-full-0 auto-y padding-top-medium padding-bottom-medium"},
            {ActionsContainer = v26}
        )
    v28 = {}
    local createElement_14 = React.createElement
    local Header = Sheet.Header
    v25 = {}

    if v21 then
        v5 = nil
    else
        local createElement_15 = React.createElement
        local v29 = {
            BackButton = if not v6.showBackButton then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "gap-small auto-xy text-heading-small text-align-x-center content-emphasis",
                        RichText = true,
                        Text = ("%*"):format((getIconRichText(IconName.ChevronLargeLeft))),
                        onActivated = handleBackButtonAction,
                    }
                ),
        }
        local createElement_17 = React.createElement
        local v30 = {
            LayoutOrder = 2,
            tag = "auto-xy text-heading-small text-align-x-center content-emphasis",
            RichText = true,
        }
        local title = if showTitleIcon then
            ("%* %*"):format(getIconRichText(IconName.RobloxPlus), v6.title or v10.title)
        else
            v6.title or v10.title
        v30.Text = title
        v29.Title = createElement_17(Text, v30)
        v5 = createElement_15(
            View,
            {LayoutOrder = 1, tag = "row gap-small auto-xy"},
            v29
        )
    end

    v25.View = v5
    v28.Header = createElement_14(
        Header,
        {hasCloseAffordance = true},
        v25
    )
    local createElement_18 = React.createElement
    local Content = Sheet.Content
    v25 = {}

    if not compactLayout then
        local createElement_21 = React.createElement
        local v31 = {
            tag = if not v21 then
                if not v21 then
                    if description == nil then
                        if subtitle == nil then "col" else "col gap-small size-full-0 auto-y"
                    else
                        "col size-full-0 auto-y"
                else
                    if not v22 then
                        if description == nil then
                            if subtitle == nil then "col" else "col gap-small size-full-0 auto-y"
                        else
                            "col size-full-0 auto-y"
                    else
                        "col gap-xsmall size-full-0"
            else
                if v22 then
                    if not v21 then
                        if description == nil then
                            if subtitle == nil then "col" else "col gap-small size-full-0 auto-y"
                        else
                            "col size-full-0 auto-y"
                    else
                        if not v22 then
                            if description == nil then
                                if subtitle == nil then "col" else "col gap-small size-full-0 auto-y"
                            else
                                "col size-full-0 auto-y"
                        else
                            "col gap-xsmall size-full-0"
                else
                    "col gap-xsmall size-full-0 auto-y padding-bottom-large",
        }
        v31.Size = if not v21 then
            if v21 then
                nil
            else
                if description == nil then
                    if subtitle == nil then UDim2.new(1, 0, 0, 140) else nil
                else
                    nil
        else
            if not v22 then
                if v21 then
                    nil
                else
                    if description == nil then
                        if subtitle == nil then UDim2.new(1, 0, 0, 140) else nil
                    else
                        nil
            else
                UDim2.new(1, 0, 0, 300)
        v5 = createElement_21(View, v31, v27)
    else
        v5 = React.createElement(
            View,
            {Size = UDim2.new(1, 0, 0, v16)},
            {
                Measured = React.createElement(
                    View,
                    {
                        tag = "col size-full-0 auto-y",
                        onAbsoluteSizeChanged = function(a1) -- Line: 390; upvalues: u215 (ref); types: a1: userdata
                            u215((math.ceil(a1.AbsoluteSize.Y)))
                        end,
                    },
                    v27
                ),
            }
        )
    end

    v25.ContentContainer = v5
    v28.Content = createElement_18(
        Content,
        {LayoutOrder = 2},
        v25
    )
    v28.Actions = if not compactLayout then
        React.createElement(
            Sheet.Actions,
            {LayoutOrder = 3},
            {ActionsContainer = v26}
        )
    else
        nil

    return v28
end