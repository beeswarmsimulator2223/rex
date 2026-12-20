-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.PlusReferralRecipientBanner
-- Decompile time: 2.56 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local IconName = Foundation.Enums.IconName
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local FIntPlusReferralRewardRobux = (require(Parent.SharedFlags)).FIntPlusReferralRewardRobux
local usePlusReferralFlyoutNewBadge = require(FlyoutSidePanel.Hooks.usePlusReferralFlyoutNewBadge)

return function(a1)
    -- Line: 25
    -- upvalues: useTokens (val), useLocalization (val), FIntPlusReferralRewardRobux (val), React (val)
    -- upvalues: FlyoutAnalytics (val), usePlusReferralFlyoutNewBadge (val), Foundation (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({
        newBadgeText = "Feature.RobloxSubscription.Label.New",
        bannerText = {
            "Feature.RobloxSubscription.Heading.ReferralRecipientEntry",
            amount = tostring(FIntPlusReferralRewardRobux),
        },
    })
    local useCallback = React.useCallback
    local v3 = {a1.closeDrawer, a1.referrerId, a1.onOpenReferralSheet}
    local v4 = usePlusReferralFlyoutNewBadge(
        useCallback(
            function() -- Line: 35; upvalues: a1 (val), FlyoutAnalytics (upval)
                a1.closeDrawer()

                if a1.onOpenReferralSheet then
                    a1.onOpenReferralSheet(a1.referrerId)
                end

                FlyoutAnalytics.onFlyoutContentItemClicked({integrationId = "PlusReferralRecipient", source = "click"})
            end,
            v3
        ),
        "RobloxPlusUpsellImpressionCount3"
    )

    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-medium size-full-0 auto-y padding-x-medium padding-y-medium",
            testId = "--core-ui-flyout-plus-referral-recipient",
            onActivated = v4.onActivated,
            LayoutOrder = a1.layoutOrder,
        },
        {
            PlusIcon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    style = v1.Color.Content.Emphasis,
                    name = IconName.RobloxPlus,
                    size = IconSize.Medium,
                }
            ),
            BannerText = React.createElement(
                Text,
                {
                    tag = "fill auto-y text-body-small text-wrap text-align-x-left content-emphasis",
                    LayoutOrder = 2,
                    Text = v2.bannerText,
                }
            ),
            NewBadge = if not v4.shouldShowNewBadge then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {
                        tag = "auto-xy padding-x-xsmall padding-y-xxsmall radius-circle bg-system-contrast",
                        LayoutOrder = 3,
                    },
                    {
                        Text = React.createElement(
                            Text,
                            {
                                tag = "auto-xy text-title-small",
                                Text = v2.newBadgeText,
                                textStyle = v1.Color.Surface.Surface_0,
                            }
                        ),
                    }
                ),
        }
    )
end