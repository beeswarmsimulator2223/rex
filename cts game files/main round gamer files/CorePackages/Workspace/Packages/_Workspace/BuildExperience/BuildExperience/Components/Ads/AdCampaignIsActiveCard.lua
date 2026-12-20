-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdCampaignIsActiveCard
-- Decompile time: 3.46 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 26
    -- upvalues: LocalizationStrings (val), useLocalization (val), React (val), View (val), Text (val), Button (val)
    -- upvalues: InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = a1.variant or "active"
    local v2 = false

    if a1.campaignStartDate ~= nil then
        v2 = false

        if a1.campaignStartDate ~= "" then
            v2 = false

            if a1.campaignEndDate ~= nil then
                v2 = a1.campaignEndDate ~= ""
            end
        end
    end

    local v3 = useLocalization({
        title = if v1 ~= "complete" then
            LocalizationStrings.AD_CAMPAIGN_CARD_TITLE_ACTIVE
        else
            LocalizationStrings.AD_CAMPAIGN_CARD_TITLE_COMPLETE,
        description = {
            if v1 ~= "complete" then
                LocalizationStrings.AD_CAMPAIGN_CARD_ACTIVE_DESC
            else
                LocalizationStrings.AD_CAMPAIGN_CARD_DESC_COMPLETE,
            startDate = a1.campaignStartDate or "",
            endDate = a1.campaignEndDate or "",
        },
        view = LocalizationStrings.AD_CAMPAIGN_CARD_VIEW,
    })
    local createElement = React.createElement
    local v4 = {
        tag = "col gap-large size-full-0 auto-y padding-large stroke-standard stroke-default radius-large bg-surface-0",
        testId = "AdCampaignIsActiveCard",
        LayoutOrder = a1.LayoutOrder,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        Title = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                Text = v3.title,
            }
        ),
    }
    v6.Description = if v1 == "complete" then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                testId = "AdCampaignIsActiveCard.Schedule",
                Text = v3.description,
            }
        )
    else
        if not v2 then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                    testId = "AdCampaignIsActiveCard.Schedule",
                    Text = v3.description,
                }
            )
    v5.Content = createElement_2(
        View,
        {LayoutOrder = 1, tag = "col gap-xxsmall size-full-0 auto-y"},
        v6
    )
    v5.Action = React.createElement(
        Button,
        {
            LayoutOrder = 2,
            testId = "AdCampaignIsActiveCard.Action",
            text = v3.view,
            size = InputSize.Small,
            variant = ButtonVariant.Standard,
            width = UDim.new(1, 0),
            isDisabled = a1.isDisabled == true,
            onActivated = a1.onActivated,
        }
    )

    return createElement(View, v4, v5)
end