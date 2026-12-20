-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.RobuxPill
-- Decompile time: 4.75 ms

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
local Button = Foundation.Button
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local FlyoutContentSettings = require(script.Parent.Parent.Config.FlyoutContentSettings)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableFlyoutMenuRobuxCardRefactor = SharedFlags.FFlagEnableFlyoutMenuRobuxCardRefactor
local FFlagEnableSharedFlyoutRobuxPill = SharedFlags.FFlagEnableSharedFlyoutRobuxPill
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local RobuxPill = if not FFlagEnableSharedFlyoutRobuxPill then
    nil
else
    require(Parent.RobuxPill).RobuxPill

local function numWithCommas(a1) -- Line: 35; types: a1: number
    return tostring(a1):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end

return React.memo(function(a1)
    -- Line: 39
    -- upvalues: useTokens (val), useDispatch (val), useLocalization (val), React (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: FlyoutContentSettings (val), FlyoutAnalytics (val), FFlagEnableSharedFlyoutRobuxPill (val)
    -- upvalues: RobuxPill (val), FFlagEnableFlyoutMenuRobuxCardRefactor (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- upvalues: Foundation (val), Icon (val), IconSize (val), Text (val), Button (val), InputSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local u4 = useDispatch()
    local v2 = useLocalization({buyRobux = "IAPExperience.RobuxUpsell.Action.BuyRobux"})
    local useCallback = React.useCallback
    local v3 = {a1.closeDrawer, u4}
    local v4 = useCallback(
        function()
            -- Line: 45
            -- upvalues: a1 (val), AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
            -- upvalues: u4 (val), NavigateDown (upval), FlyoutContentSettings (upval), FlyoutAnalytics (upval)
            a1.closeDrawer()

            local v1 = {name = AppPage.PurchaseRobux}

            if not FFlagSignalsNavP3Dispatch then
                u4(NavigateDown(v1))
            else
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            end

            local RobuxPill = FlyoutContentSettings.ItemType.RobuxPill
            FlyoutAnalytics.onFlyoutContentItemClicked({source = "click", integrationId = RobuxPill})
        end,
        v3
    )

    if FFlagEnableSharedFlyoutRobuxPill then
        return React.createElement(
            RobuxPill,
            {
                layoutOrder = a1.layoutOrder,
                robuxBalance = a1.robuxBalance,
                buyButtonText = v2.buyRobux,
                onBuyActivated = v4,
                showBorder = not FFlagEnableFlyoutMenuRobuxCardRefactor,
                buyButtonTestId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--core-ui-flyout-button-buy-robux",
            }
        )
    end

    return React.createElement(
        Foundation.View,
        {
            testId = "--core-ui-flyout-robux-pill",
            tag = if not FFlagEnableFlyoutMenuRobuxCardRefactor then
                "size-full-0 auto-y padding-xlarge"
            else
                "size-full-0 auto-y padding-x-medium padding-y-xlarge",
            onActivated = v4,
            LayoutOrder = a1.layoutOrder,
        },
        {
            RobuxContainer = React.createElement(
                Foundation.View,
                {tag = "position-center-left anchor-center-left auto-xy align-y-center row gap-small"},
                {
                    RobuxIcon = React.createElement(
                        Icon,
                        {
                            name = "icons/common/goldrobux",
                            LayoutOrder = 1,
                            size = IconSize.Medium,
                        }
                    ),
                    RobuxAmount = React.createElement(
                        Text,
                        {
                            tag = "text-title-large text-align-x-left content-emphasis text-truncate-end",
                            LayoutOrder = 2,
                            Size = UDim2.new(0.5, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Text = tostring(a1.robuxBalance):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""),
                        }
                    ),
                }
            ),
            BuyRobuxButton = React.createElement(
                Button,
                {
                    testId = "--core-ui-flyout-button-buy-robux",
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    text = v2.buyRobux,
                    size = InputSize.Small,
                    onActivated = v4,
                }
            ),
            UIStroke = if FFlagEnableFlyoutMenuRobuxCardRefactor then
                nil
            else
                React.createElement(
                    "UIStroke",
                    {
                        Color = v1.Color.Stroke.Default.Color3,
                        Transparency = v1.Color.Stroke.Default.Transparency,
                        Thickness = v1.Stroke.Standard,
                    }
                ),
            UICorner = if FFlagEnableFlyoutMenuRobuxCardRefactor then
                nil
            else
                React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, v1.Radius.Medium)}
                ),
        }
    )
end)