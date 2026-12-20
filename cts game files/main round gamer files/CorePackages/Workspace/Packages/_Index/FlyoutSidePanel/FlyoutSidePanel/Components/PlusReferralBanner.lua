-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.PlusReferralBanner
-- Decompile time: 3.54 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FIntPlusReferralRewardRobux = SharedFlags.FIntPlusReferralRewardRobux
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local IconName = Foundation.Enums.IconName
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local usePlusReferralFlyoutNewBadge = require(FlyoutSidePanel.Hooks.usePlusReferralFlyoutNewBadge)

return function(a1)
    -- Line: 30
    -- upvalues: useTokens (val), useDispatch (val), useLocalization (val), FIntPlusReferralRewardRobux (val)
    -- upvalues: React (val), AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), FlyoutAnalytics (val), usePlusReferralFlyoutNewBadge (val), Foundation (val)
    -- upvalues: Icon (val), IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local u4 = useDispatch()
    local v2 = useLocalization({
        newBadgeText = "Feature.RobloxSubscription.Label.New",
        bannerText = {"Feature.RobloxSubscription.Heading.ReferralEntry", amount = FIntPlusReferralRewardRobux},
    })
    local useCallback = React.useCallback
    local v3 = {a1.closeDrawer, u4}
    local v4 = usePlusReferralFlyoutNewBadge(
        useCallback(
            function()
                -- Line: 38
                -- upvalues: a1 (val), AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
                -- upvalues: u4 (val), NavigateDown (upval), FlyoutAnalytics (upval)
                a1.closeDrawer()

                local v1 = {name = AppPage.PlusReferralDashboard}

                if not FFlagSignalsNavP3Dispatch then
                    u4(NavigateDown(v1))
                else
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                end

                FlyoutAnalytics.onFlyoutContentItemClicked({integrationId = "PlusReferral", source = "click"})
            end,
            v3
        ),
        "RobloxPlusUpsellImpressionCount1"
    )

    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-medium size-full-0 auto-y padding-x-medium padding-y-medium",
            testId = "--core-ui-flyout-plus-referral",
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