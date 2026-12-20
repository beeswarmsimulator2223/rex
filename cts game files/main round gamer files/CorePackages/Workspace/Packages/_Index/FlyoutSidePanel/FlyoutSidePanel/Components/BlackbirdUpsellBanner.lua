-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.BlackbirdUpsellBanner
-- Decompile time: 4.38 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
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
local usePlaceholderLocalization = require(script.Parent.Parent.Hooks.usePlaceholderLocalization)
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local FlyoutContentSettings = require(script.Parent.Parent.Config.FlyoutContentSettings)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagBlackbirdUpdateStringFlyoutMenu = SharedFlags.FFlagBlackbirdUpdateStringFlyoutMenu
local u80 = game:DefineFastFlag("FixFlyoutMenuTextWrap", false)
local u86 = game:DefineFastFlag("FlyoutBlackbirdBannerFlexLayout", false)

return function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), useDispatch (val), FFlagBlackbirdUpdateStringFlyoutMenu (val), useLocalization (val)
    -- upvalues: usePlaceholderLocalization (val), React (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), FlyoutContentSettings (val), FlyoutAnalytics (val)
    -- upvalues: u80 (val), u86 (val), Foundation (val), Icon (val), IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local u4 = useDispatch()
    local v2 = if not FFlagBlackbirdUpdateStringFlyoutMenu then
        usePlaceholderLocalization({bannerText = "Feature.RobloxSubscription.Description.ExclusiveBenefits"})
    else
        useLocalization({bannerText = "Feature.RobloxSubscription.Description.ExclusiveBenefits"})
    local useCallback = React.useCallback
    local v3 = {a1.closeDrawer}
    local v4 = useCallback(
        function()
            -- Line: 44
            -- upvalues: a1 (val), AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
            -- upvalues: u4 (val), NavigateDown (upval), FlyoutContentSettings (upval), FlyoutAnalytics (upval)
            a1.closeDrawer()

            local v1 = {name = AppPage.Blackbird}

            if not FFlagSignalsNavP3Dispatch then
                u4(NavigateDown(v1))
            else
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            end

            local Blackbird = FlyoutContentSettings.ItemType.Blackbird

            if Blackbird then
                FlyoutAnalytics.onFlyoutContentItemClicked({source = "click", integrationId = Blackbird})
            end
        end,
        v3
    )

    if u80 and u86 then
        return React.createElement(
            Foundation.View,
            {
                tag = "row align-y-center gap-medium size-full-0 auto-y padding-x-medium padding-y-xlarge",
                testId = "--core-ui-flyout-blackbird-upsell",
                onActivated = v4,
                LayoutOrder = a1.layoutOrder,
            },
            {
                BlackbirdIcon = React.createElement(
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
                ChevronIcon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 3,
                        name = IconName.ChevronLargeRight,
                        size = IconSize.Medium,
                        style = v1.Color.Content.Default,
                    }
                ),
            }
        )
    end

    local createElement_5 = React.createElement
    local View_2 = Foundation.View
    local v5 = {
        tag = "size-full-0 auto-y padding-x-medium padding-y-xlarge",
        testId = "--core-ui-flyout-blackbird-upsell",
        onActivated = v4,
        LayoutOrder = a1.layoutOrder,
    }
    local v6 = {}
    local createElement_6 = React.createElement
    local View_3 = Foundation.View
    local v7 = {
        BlackbirdIcon = React.createElement(
            Icon,
            {
                LayoutOrder = 1,
                style = v1.Color.Content.Emphasis,
                name = IconName.RobloxPlus,
                size = IconSize.Medium,
            }
        ),
    }
    local createElement_8 = React.createElement
    local v8 = {tag = "text-body-small text-align-x-left text-wrap content-emphasis", LayoutOrder = 2}
    local v9 = if not u80 then UDim2.new(0.65, 0, 0, 0) else UDim2.new(0.75, 0, 0, 0)
    v8.Size = v9
    v8.AutomaticSize = Enum.AutomaticSize.Y
    v8.Text = v2.bannerText
    v7.BannerText = createElement_8(Text, v8)
    v6.ContentContainer = createElement_6(
        View_3,
        {tag = "position-center-left anchor-center-left auto-xy align-y-center row gap-medium"},
        v7
    )
    v6.ChevronIcon = React.createElement(
        Icon,
        {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            name = IconName.ChevronLargeRight,
            size = IconSize.Medium,
            style = v1.Color.Content.Default,
        }
    )

    return createElement_5(View_2, v5, v6)
end