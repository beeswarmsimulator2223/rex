-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.TTSheetSlots
-- Decompile time: 31.67 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local View = Foundation.View
local Sheet = Foundation.Sheet
local Button = Foundation.Button
local Loading = Foundation.Loading
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local FillBehavior = Foundation.Enums.FillBehavior
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens

require(RobloxSubscriptionPurchaseApp.types)

local FeatureRow = require(script.Parent.FeatureRow)
local PlusHeroContent = require(script.Parent.PlusHeroContent)
local LegalDisclosure = require(script.Parent.LegalDisclosure)
local usePlaceholderLocalization = require(RobloxSubscriptionPurchaseApp.Hooks.usePlaceholderLocalization)
local useCampaignStringsLoading = require(RobloxSubscriptionPurchaseApp.Hooks.useCampaignStringsLoading)
local CampaignLocalizations = require(RobloxSubscriptionPurchaseApp.Store.CampaignLocalizations)
local transitionToError = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local ErrorReason = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local FFlagClaimSheetWaitForCampaignStrings = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetWaitForCampaignStrings)
local FFlagClaimSheetNoPaymentRequiredPill = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetNoPaymentRequiredPill)
local FIntClaimSheetCopyWaitSeconds = require(RobloxSubscriptionPurchaseApp.Flags.FIntClaimSheetCopyWaitSeconds)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagOnboardingSheetLayout = require(Parent.SharedFlags).FFlagOnboardingSheetLayout
local FFlagOnboardingSheetCompactHero = require(Parent.SharedFlags).FFlagOnboardingSheetCompactHero

if FFlagTTOnboardingSheet then
    FoundationCloudAssets.preloadAsset("pictograms/gift")
    FoundationCloudAssets.preloadAsset("pictograms/plus")
end

local u108 = {
    title = "Feature.RobloxSubscription.Heading.TTGrant",
    description = "Feature.RobloxSubscription.Description.TTGrant",
    ctaText = "Feature.RobloxSubscription.Action.TTClaim",
    benefitCustomize = "Feature.RobloxSubscription.Label.TTBenefitCustomize",
    benefitDiscount = "Feature.RobloxSubscription.Label.TTBenefitDiscount",
    benefitPrivateServer = "Feature.RobloxSubscription.Label.TTBenefitPrivateServer",
    benefitRobux = "Feature.RobloxSubscription.Label.TTBenefitRobux",
}

local function getCampaignCopy(a1, a2) -- Line: 77; upvalues: u108 (val); types: a1: table, a2: boolean
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6, v7 = a1, a2

    for i, j in u108, v4, v5 do
        v1 = v6[j]
        v2 = if v7 then "" else if type(v1) ~= "string" then "" else v1
        v3[i] = v2
    end

    return v3
end

local function getRequiredCampaignStrings(a1) -- Line: 87; upvalues: u108 (val)
    local v1 = {title = a1.title, description = a1.description, ctaText = a1.ctaText}
    local v2 = {}

    for i, j in u108 do
        if v1[i] == nil then
            v2[i] = j
        end
    end

    return v2
end

local u111 = {}
local v1 = {stringName = "benefitCustomize", iconName = IconName.PaintBrush}
local v2 = {stringName = "benefitDiscount", iconName = IconName.Tag}
local v3 = {stringName = "benefitPrivateServer", iconName = IconName.Controller}
local v4 = {stringName = "benefitRobux", iconName = IconName.Robux}
u111[1] = v1
u111[2] = v2
u111[3] = v3
u111[4] = v4

return function(a1)
    -- Line: 110
    -- upvalues: FFlagOnboardingSheetLayout (val), useTokens (val), FFlagOnboardingSheetCompactHero (val)
    -- upvalues: SignalsReact (val), CampaignLocalizations (val), FFlagClaimSheetWaitForCampaignStrings (val)
    -- upvalues: useCampaignStringsLoading (val), getRequiredCampaignStrings (val), FIntClaimSheetCopyWaitSeconds (val)
    -- upvalues: React (val), getCampaignCopy (val), usePlaceholderLocalization (val), u108 (val)
    -- upvalues: FFlagClaimSheetNoPaymentRequiredPill (val), logRobloxSubscriptionUpsellCounter (val)
    -- upvalues: RobloxSubscriptionUpsellTelemetry (val), transitionToError (val), ErrorReason (val), u111 (val)
    -- upvalues: FeatureRow (val), FoundationCloudAssets (val), View (val), Button (val), FillBehavior (val)
    -- upvalues: ButtonVariant (val), LegalDisclosure (val), Sheet (val), PlusHeroContent (val), Loading (val)
    -- upvalues: IconSize (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local v6 = nil
    local v7 = 0

    if FFlagOnboardingSheetLayout then
        v4 = useTokens()
        local Medium = v4.Padding.Medium

        if FFlagOnboardingSheetCompactHero then
            v7 = 180 * v4.Config.UI.Scale + v4.Padding.XLarge
            Medium = v4.Padding.XLarge
        end

        local v8 = UDim.new(0, Medium - v4.Margin.Small)
        v6 = {
            top = UDim.new(0, v4.Padding.Medium - v4.Padding.Small - v4.Margin.Small),
            bottom = v8,
            left = v8,
            right = v8,
        }
    end

    v4 = SignalsReact.useSignalState(CampaignLocalizations.getCampaignLocalizations)
    local purchaseUIOptions = a1.purchaseUIOptions
    local isLoading = false
    local isMissing = false
    local u68 = false
    local v9 = nil

    if FFlagClaimSheetWaitForCampaignStrings then
        local v10
        v5 = useCampaignStringsLoading(v4, getRequiredCampaignStrings(purchaseUIOptions), FIntClaimSheetCopyWaitSeconds)
        isLoading = v5.isLoading
        isMissing = v5.isMissing
        v1, v10 = React.useState(false)
        u68 = v1
        local u69 = v10
        local onButtonMounted = a1.onButtonMounted
        local v11 = {onButtonMounted}
        v9 = React.useCallback(
            function(a1) -- Line: 156; upvalues: u69 (ref), onButtonMounted (val); types: a1: userdata?
                u69(a1 ~= nil)
                onButtonMounted(a1)
            end,
            v11
        )
    end

    v5 = if not FFlagClaimSheetWaitForCampaignStrings then
        usePlaceholderLocalization(u108)
    else
        getCampaignCopy(v4, isLoading)
    local v12 = v4["Feature.RobloxSubscription.Disclosure.TTClaimTerms"]
    v1 = if not FFlagClaimSheetNoPaymentRequiredPill then
        nil
    else
        v4["Feature.RobloxSubscription.Label.NoPaymentRequired"]
    local title = purchaseUIOptions.title or v5.title
    local description = purchaseUIOptions.description or v5.description
    local ctaText = purchaseUIOptions.ctaText or v5.ctaText
    local u239 = FFlagClaimSheetWaitForCampaignStrings

    if u239 then
        u239 = ctaText == ""
    end

    if FFlagClaimSheetWaitForCampaignStrings then
        v2 = {isMissing, u68, u239}
        React.useEffect(
            function()
                -- Line: 176
                -- upvalues: isMissing (ref), u68 (ref), logRobloxSubscriptionUpsellCounter (upval)
                -- upvalues: RobloxSubscriptionUpsellTelemetry (upval), u239 (val), transitionToError (upval)
                -- upvalues: ErrorReason (upval)
                if isMissing and u68 then
                    logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionTTSheetCopyMissingCounter)

                    if u239 then
                        transitionToError(ErrorReason.GenericError, "useTTSheetSlots")
                    end
                end
            end,
            v2
        )
    end

    local v13 = {}
    v2 = nil
    local v14 = nil

    for i, j in u111, v2, v14 do
        if not FFlagClaimSheetWaitForCampaignStrings or v5[j.stringName] ~= "" then
            v3 = ("Benefit%*"):format(i)
            v13[v3] = (React.createElement(
                FeatureRow,
                {layoutOrder = i, iconName = j.iconName, text = v5[j.stringName]}
            ))
        end
    end

    local v15 = FoundationCloudAssets.Assets["pictograms/gift"]
    v2 = FoundationCloudAssets.Assets["pictograms/plus"]
    local createElement = React.createElement
    v3 = {}
    local createElement_2 = React.createElement
    local v16 = {
        LayoutOrder = 1,
        testId = "BlackbirdSheet--tt-claim",
        ref = if not FFlagClaimSheetWaitForCampaignStrings then a1.onButtonMounted else v9,
        text = ctaText,
        onActivated = a1.onActivated,
    }
    local isLoading_2 = a1.isLoading or FFlagClaimSheetWaitForCampaignStrings and isLoading
    v16.isLoading = isLoading_2
    v16.isDisabled = if not FFlagClaimSheetWaitForCampaignStrings then
        nil
    else
        if not u239 then nil else if isLoading then nil else true
    v16.fillBehavior = FillBehavior.Fill
    v16.variant = ButtonVariant.Emphasis
    v3.Claim = createElement_2(Button, v16)
    v3.LegalDisclosure = if not v12 or v12 == "" then
        nil
    else
        if not FFlagClaimSheetWaitForCampaignStrings then
            React.createElement(
                LegalDisclosure,
                {layoutOrder = 2, ctaText = ctaText, textTemplate = v12}
            )
        else
            if u239 then
                nil
            else
                React.createElement(
                    LegalDisclosure,
                    {layoutOrder = 2, ctaText = ctaText, textTemplate = v12}
                )
    v14 = createElement(
        View,
        {
            LayoutOrder = 1,
            tag = {
                ["row wrap align-x-center gap-small size-full-0 auto-xy"] = FFlagOnboardingSheetLayout and not FFlagOnboardingSheetCompactHero,
                ["row wrap align-x-center gap-medium size-full-0 auto-xy"] = not FFlagOnboardingSheetLayout or FFlagOnboardingSheetCompactHero,
            },
        },
        v3
    )
    local v17 = {
        Header = if not FFlagOnboardingSheetLayout then
            React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true}
            )
        else
            nil,
    }
    v17.FullBleed = if not FFlagOnboardingSheetLayout then
        nil
    else
        React.createElement(
            Sheet.FullBleed,
            {
                media = "",
                height = if not FFlagOnboardingSheetCompactHero then nil else UDim.new(0, v7),
                aspectRatio = if not FFlagOnboardingSheetCompactHero then 1.7777777777777777 else nil,
            },
            {
                Hero = React.createElement(
                    View,
                    {
                        testId = "BlackbirdSheet--tt-hero",
                        tag = {
                            ["row align-x-center align-y-bottom size-full radius-top-large bg-shift-100"] = FFlagOnboardingSheetCompactHero,
                            ["row align-x-center align-y-center size-full radius-top-large bg-shift-100"] = not FFlagOnboardingSheetCompactHero,
                        },
                    },
                    {
                        Pictogram = React.createElement(
                            PlusHeroContent,
                            {
                                layoutOrder = 1,
                                pictogram = v15,
                                accentPictogram = v2,
                                twoCardPictogramSize = Vector2.new(320, 180),
                            }
                        ),
                    }
                ),
            }
        )
    local createElement_7 = React.createElement
    local Content = Sheet.Content
    local v18 = {}
    local createElement_8 = React.createElement
    local v19 = {}
    local createElement_9 = React.createElement
    local v20 = {layoutOrder = 1, pictogram = if not FFlagOnboardingSheetLayout then v15 else nil}
    v20.accentPictogram = if not FFlagOnboardingSheetLayout then v2 else nil
    v20.title = if not FFlagClaimSheetWaitForCampaignStrings then
        title
    else
        if title ~= "" then title else nil
    v20.subtitle = if not FFlagClaimSheetWaitForCampaignStrings then
        description
    else
        if description ~= "" then description else nil
    v20.omitsMissingTitle = if not FFlagClaimSheetWaitForCampaignStrings then nil else true
    v20.widensTitleGap = if not FFlagOnboardingSheetLayout then
        nil
    else
        if not FFlagOnboardingSheetCompactHero then nil else true
    v20.badgeText = if isLoading then nil else if v1 == "" then nil else v1
    v19.Hero = createElement_9(PlusHeroContent, v20)
    v19.CopyLoading = if not FFlagClaimSheetWaitForCampaignStrings or not isLoading then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "align-x-center size-full-0 auto-y",
                testId = "BlackbirdSheet--tt-copy-loading",
            },
            {
                Spinner = React.createElement(
                    Loading,
                    {size = IconSize.Large}
                ),
            }
        )
    v19.Benefits = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = {
                ["col align-x-left gap-xsmall size-full-0 auto-y"] = FFlagOnboardingSheetLayout and not FFlagOnboardingSheetCompactHero,
                ["col align-x-left gap-small size-full-0 auto-y"] = not FFlagOnboardingSheetLayout or FFlagOnboardingSheetCompactHero,
            },
        },
        v13
    )
    v18.Body = createElement_8(
        View,
        {
            tag = {
                ["col gap-medium size-full-0 auto-y padding-x-xlarge"] = FFlagOnboardingSheetLayout and FFlagOnboardingSheetCompactHero,
                ["col gap-medium size-full-0 auto-y padding-x-medium"] = FFlagOnboardingSheetLayout and not FFlagOnboardingSheetCompactHero,
                ["col gap-large size-full-0 auto-y"] = not FFlagOnboardingSheetLayout,
            },
        },
        v19
    )
    v17.Content = createElement_7(
        Content,
        {isContentFullBleed = if not FFlagOnboardingSheetLayout then nil else true},
        v18
    )
    v17.Actions = React.createElement(
        Sheet.Actions,
        nil,
        {
            ActionsContainer = if not FFlagOnboardingSheetLayout then
                v14
            else
                React.createElement(
                    View,
                    {LayoutOrder = 1, tag = "size-full-0 auto-y", padding = v6},
                    {ActionsContainer = v14}
                ),
        }
    )

    return v17
end