-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.PrimaryNavigationItem
-- Decompile time: 5.20 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local Constants = require(script.Parent.Parent.Constants)
local FFlagFlyoutUseFoundationPrimaryNavItem = require(script.Parent.Parent.Flags.FFlagFlyoutUseFoundationPrimaryNavItem)
local getTestId = if FFlagFlyoutUseFoundationPrimaryNavItem then
    nil
else
    require(Parent.RoactUtils).getTestId
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow

return function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), React (val), Foundation (val), Icon (val), IconSize (val), Text (val)
    -- upvalues: FFlagFlyoutUseFoundationPrimaryNavItem (val), FFlagLuaAppAddTestIdsForArrow (val), getTestId (val)
    -- upvalues: StatusIndicator (val), StatusIndicatorVariant (val), Constants (val)
    local v1, v2
    local v3 = useTokens()
    local v4 = if not a1.icon then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "auto-xy padding-small", LayoutOrder = 1},
            {
                Icon = React.createElement(
                    Icon,
                    {
                        style = v3.Color.Content.Emphasis,
                        name = a1.icon,
                        size = IconSize.Medium,
                    }
                ),
            }
        )
    local v5 = if not a1.text then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy padding-y-small text-align-x-left text-truncate-end text-title-large text-wrap content-emphasis",
                Text = a1.text,
            }
        )
    local createElement_4 = React.createElement
    local View_2 = Foundation.View
    local v6 = {tag = "size-full-0 auto-y", LayoutOrder = a1.layoutOrder}
    local v7 = {}

    if not FFlagFlyoutUseFoundationPrimaryNavItem then
        local createElement_6 = React.createElement
        v1 = {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Text = "",
        }
        v1[React.Event.Activated] = a1.onActivated
        local Tag = React.Tag
        v1[Tag] = if not FFlagLuaAppAddTestIdsForArrow then
            nil
        else
            getTestId("core-ui-flyout-nav-item", a1.testId)
        v2 = createElement_6(
            "TextButton",
            v1,
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, v3.Gap.Small),
                    }
                ),
                IconContainer = v4,
                Text = v5,
            }
        )
    else
        local createElement_5 = React.createElement
        local View_3 = Foundation.View
        v1 = {
            tag = "row align-y-center gap-small size-full-0 auto-y radius-medium",
            onActivated = a1.onActivated,
        }
        v1.testId = if not FFlagLuaAppAddTestIdsForArrow or not a1.testId then
            nil
        else
            ("--core-ui-flyout-nav-item-%*"):format(a1.testId)
        v2 = createElement_5(
            View_3,
            v1,
            {IconContainer = v4, Text = v5}
        )
    end

    v7.PrimaryNavigationButton = v2
    v7.StatusIndicator = if not a1.notificationCount then
        nil
    else
        React.createElement(
            StatusIndicator,
            {
                LayoutOrder = 3,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -v3.Gap.Medium, 0.5, 0),
                value = a1.notificationCount,
                variant = StatusIndicatorVariant.Emphasis,
                max = Constants.MAX_SHOWN_STATUS_INDICATOR_COUNT,
            }
        )

    return createElement_4(View_2, v6, v7)
end