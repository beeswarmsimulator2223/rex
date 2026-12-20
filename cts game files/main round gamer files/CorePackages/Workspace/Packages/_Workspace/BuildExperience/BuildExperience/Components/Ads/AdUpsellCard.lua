-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdUpsellCard
-- Decompile time: 7.40 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildAgentAdCampaignRefreshEligibility = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignRefreshEligibility)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local ChatCardPriority = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardPriority)
local useChatCardEmphasis = require(BuildExperience.Components.Chat.ChatCardEmphasis.useChatCardEmphasis)
local Button = Foundation.Button
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 41
    -- upvalues: Foundation (val), useLocalization (val), LocalizationStrings (val), FFlagBuildAgentAdCampaignCard (val)
    -- upvalues: FFlagBuildAgentAdCampaignRefreshEligibility (val), useChatCardEmphasis (val), ChatCardPriority (val)
    -- upvalues: React (val), View (val), Icon (val), IconName (val), Text (val), Button (val), InputSize (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val), FFlagBuildCheckGamePermissions (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local v2 = useLocalization({
        title = LocalizationStrings.AD_UPSELL_CARD_TITLE,
        description = LocalizationStrings.AD_UPSELL_CARD_DESC,
        freeTitle = if not FFlagBuildAgentAdCampaignCard then nil else LocalizationStrings.AD_UPSELL_FREE_TITLE,
        freeTitlePlural = if not FFlagBuildAgentAdCampaignCard then
            nil
        else
            {
                LocalizationStrings.AD_UPSELL_FREE_TITLE_PLURAL,
                promotionCount = a1.freePromotionsRemaining,
            },
        freeDescription = if not FFlagBuildAgentAdCampaignCard then nil else LocalizationStrings.AD_UPSELL_FREE_DESC,
        noFreeTitle = if not FFlagBuildAgentAdCampaignCard then nil else LocalizationStrings.AD_UPSELL_NO_FREE_TITLE,
        noFreeDescription = if not FFlagBuildAgentAdCampaignCard then nil else LocalizationStrings.AD_UPSELL_NO_FREE_DESC,
        create = LocalizationStrings.AD_UPSELL_CARD_CREATE,
        dontShowAgain = LocalizationStrings.AD_UPSELL_CARD_DONT_SHOW_AGAIN,
        eligibilityError = if not FFlagBuildAgentAdCampaignRefreshEligibility then
            nil
        else
            if a1.eligibilityError ~= "unavailable" then
                LocalizationStrings.AD_CAMPAIGN_SHEET_INTERNAL_ERROR
            else
                LocalizationStrings.AD_CAMPAIGN_SHEET_FORBIDDEN_ERROR,
    })
    local title = v2.title
    local description = v2.description

    if FFlagBuildAgentAdCampaignCard then
        if a1.fundingType == "paid" then
            title = v2.noFreeTitle
            description = v2.noFreeDescription
        elseif a1.freePromotionsRemaining == 1 then
            title = v2.freeTitle
            description = v2.freeDescription
        elseif not (0 < a1.freePromotionsRemaining) then
            title = v2.noFreeTitle
            description = v2.noFreeDescription
        else
            title = v2.freeTitlePlural
            description = v2.freeDescription
        end
    end

    local create = v2.create
    local dontShowAgain = v2.dontShowAgain
    local v3 = useChatCardEmphasis(ChatCardPriority.AdUpsell, a1.emphasisOrder)
    local createElement = React.createElement
    local v4 = {
        tag = "col gap-large size-full-0 auto-y padding-large stroke-standard stroke-default radius-large",
        testId = "AdUpsellCard",
        LayoutOrder = a1.LayoutOrder,
        ref = a1.containerRef,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        Title = React.createElement(
            View,
            {LayoutOrder = 1, tag = "row align-y-center gap-small size-full-0 auto-y"},
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        testId = "AdUpsellCard.Icon",
                        name = IconName.Megaphone,
                        style = v1.Color.Content.Emphasis,
                    }
                ),
                Label = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "fill auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                        Text = title,
                    }
                ),
            }
        ),
    }
    v6.Description = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
            Text = description,
        }
    )
    v6.EligibilityError = if not FFlagBuildAgentAdCampaignRefreshEligibility
        or a1.eligibilityError == nil then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 3,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-alert",
                testId = "AdUpsellCard.EligibilityError",
                Text = v2.eligibilityError,
            }
        )
    v5.Content = createElement_2(
        View,
        {LayoutOrder = 1, tag = "col gap-xxsmall size-full-0 auto-y"},
        v6
    )
    local createElement_8 = React.createElement
    v6 = {}
    local createElement_9 = React.createElement
    local v7 = {LayoutOrder = 1, testId = "AdUpsellCard.Create", text = create, size = InputSize.Small}
    local Emphasis = if v3 ~= true then ButtonVariant.SoftEmphasis else ButtonVariant.Emphasis
    v7.variant = Emphasis
    v7.fillBehavior = FillBehavior.Fill
    v7.width = UDim.new(1, 0)
    v7.isLoading = a1.isCreatePending == true
    v7.isDisabled = if FFlagBuildAgentAdCampaignCard then
        a1.isCreateDisabled == true
    else
        FFlagBuildCheckGamePermissions and a1.isCreateDisabled == true
    v7.onActivated = a1.onCreate
    v6.Create = createElement_9(Button, v7)
    v6.DontShowAgain = if not FFlagBuildAgentAdCampaignCard then
        React.createElement(
            Button,
            {
                LayoutOrder = 2,
                testId = "AdUpsellCard.DontShowAgain",
                text = dontShowAgain,
                size = InputSize.Small,
                variant = ButtonVariant.Standard,
                fillBehavior = FillBehavior.Fill,
                width = UDim.new(1, 0),
                onActivated = a1.onDismiss,
            }
        )
    else
        if a1.onDismiss == nil then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    testId = "AdUpsellCard.DontShowAgain",
                    text = dontShowAgain,
                    size = InputSize.Small,
                    variant = ButtonVariant.Standard,
                    fillBehavior = FillBehavior.Fill,
                    width = UDim.new(1, 0),
                    onActivated = a1.onDismiss,
                }
            )
    v5.Actions = createElement_8(
        View,
        {LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y"},
        v6
    )

    return createElement(View, v4, v5)
end