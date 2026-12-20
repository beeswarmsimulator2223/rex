-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationBar.NavigationBarTab
-- Decompile time: 6.06 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local AvatarIcon = require(Foundation.Components.AvatarIcon)
local AvatarIconSize = require(Foundation.Enums.AvatarIconSize)
local Icon = require(Foundation.Components.Icon)
local IconSize = require(Foundation.Enums.IconSize)

require(Foundation.Enums.Orientation)

local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local StatusIndicator = require(Foundation.Components.StatusIndicator)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useNavigationBarVariants = require(script.Parent.useNavigationBarVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 53
        -- upvalues: useTokens (val), useNavigationBarVariants (val), React (val), View (val), AvatarIcon (val)
        -- upvalues: AvatarIconSize (val), Icon (val), BuilderIcons (val), IconSize (val), StateLayerAffordance (val)
        -- upvalues: StatusIndicator (val), StatusIndicatorVariant (val), StatusIndicatorSize (val), Text (val)
        -- types: a1: table
        local Filled, createElement_3, v1, v2
        local v3 = useTokens()
        local v4 = useNavigationBarVariants(v3, a1.orientation, not a1.isCapsule, a1.hasLabel)
        local item = a1.item
        local v5 = nil

        if typeof(item.icon) ~= "table" then
            if typeof(item.icon) == "string" then
                createElement_3 = React.createElement
                v2 = {name = item.icon}
                Filled = if not a1.isActive then
                    BuilderIcons.IconVariant.Regular
                else
                    BuilderIcons.IconVariant.Filled
                v2.variant = Filled
                v2.size = IconSize.Large
                v2.style = v3.Color.Content.Emphasis
                v2.testId = ("%*--icon"):format(a1.testId)
                v5 = createElement_3(Icon, v2)
            end
        elseif item.icon.type == "Avatar" then
            v5 = React.createElement(
                View,
                {
                    tag = {
                        ["auto-xy radius-circle"] = true,
                        ["stroke-thick stroke-system-contrast"] = a1.isActive,
                        ["stroke-standard stroke-emphasis"] = not a1.isActive,
                    },
                    testId = ("%*--avatar-ring"):format(a1.testId),
                },
                {
                    Avatar = React.createElement(
                        AvatarIcon,
                        {
                            userId = item.icon.userId,
                            size = AvatarIconSize.Large,
                            testId = ("%*--avatar"):format(a1.testId),
                        }
                    ),
                }
            )
        elseif typeof(item.icon) == "string" then
            createElement_3 = React.createElement
            v2 = {name = item.icon}
            Filled = if not a1.isActive then
                BuilderIcons.IconVariant.Regular
            else
                BuilderIcons.IconVariant.Filled
            v2.variant = Filled
            v2.size = IconSize.Large
            v2.style = v3.Color.Content.Emphasis
            v2.testId = ("%*--icon"):format(a1.testId)
            v5 = createElement_3(Icon, v2)
        end

        local createElement_4 = React.createElement
        v2 = {}
        v2.LayoutOrder = a1.LayoutOrder
        v2.tag = v4.tab.tag

        function v2.onActivated() -- Line: 87; upvalues: a1 (val), item (val)
            a1.onActivated(item.id)
        end

        v2.stateLayer = {affordance = StateLayerAffordance.None}
        v2.ref = a2
        v2.testId = a1.testId
        local v6 = {}
        local createElement_5 = React.createElement
        local v7 = {tag = v4.tabContent.tag, padding = v4.tabContent.padding}
        v7.testId = ("%*--content"):format(a1.testId)
        local v8 = {}
        local createElement_6 = React.createElement
        local v9 = {LayoutOrder = 1, tag = v4.media.tag}
        local v10 = {Icon = v5}

        if not item.indicator then
            v1 = nil
        else
            local v11, v12
            local createElement_7 = React.createElement

            if item.indicator.value == nil then
                v11 = {
                    ZIndex = 2,
                    variant = StatusIndicatorVariant.Emphasis,
                    size = StatusIndicatorSize.Small,
                }
                v11.mask = if a1.isCapsule then nil else v3.Color.Common.NavigationBar
                v11.AnchorPoint = Vector2.new(0.5, 0.5)
                v12 = if not a1.isCapsule then
                    UDim2.new(1, -v3.Size.Size_50, 0, v3.Size.Size_50)
                else
                    UDim2.fromScale(1, 0)
            else
                v11 = {
                    ZIndex = 2,
                    value = item.indicator.value,
                    max = item.indicator.max or 99,
                    variant = StatusIndicatorVariant.Emphasis,
                    size = StatusIndicatorSize.Small,
                }
                v11.mask = if a1.isCapsule then nil else v3.Color.Common.NavigationBar
                v11.AnchorPoint = Vector2.new(0, 0.5)
                v12 = if not a1.isCapsule then
                    UDim2.new(1, -v3.Size.Size_150, 0, v3.Size.Size_50)
                else
                    UDim2.new(1, -v3.Size.Size_100, 0, 0)
            end

            v11.Position = v12
            v11.testId = ("%*--status"):format(a1.testId)
            v1 = createElement_7(StatusIndicator, v11)
        end

        v10.Status = v1
        v8.Media = createElement_6(View, v9, v10)
        v8.Label = if not a1.hasLabel then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = item.text,
                    tag = v4.label.tag,
                    testId = ("%*--label"):format(a1.testId),
                }
            )
        v6.Content = createElement_5(View, v7, v8)

        return createElement_4(View, v2, v6)
    end)
)