-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRailItem.NavigationRailTooltip
-- Decompile time: 4.32 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Popover = require(Foundation.Components.Popover)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local isPluginSecurity = require(Foundation.Utility.isPluginSecurity)
local usePlugin = require(Foundation.Providers.Plugin.usePlugin)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function NavigationRailTooltipPanel(a1)
    -- Line: 27
    -- upvalues: useTokens (val), React (val), useScaledValue (val), Constants (val), PopoverSide (val), Popover (val)
    -- upvalues: Radius (val), View (val), Text (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1, u7 = React.useState(false)
    local useEffect = React.useEffect
    local v2 = {a1.isHovered, a1.noLabel}

    useEffect(
        function() -- Line: 31; upvalues: u7 (val), a1 (val)
            u7(a1.isHovered and a1.noLabel)
        end,
        v2
    )

    return React.createElement(
        Popover.Root,
        {isOpen = v1 and a1.noLabel, testId = a1.testId},
        {
            Anchor = React.createElement(
                Popover.Anchor,
                {anchorRef = a1.anchorRef}
            ),
            Content = React.createElement(
                Popover.Content,
                {
                    selectionGroup = false,
                    side = React.useMemo(
                        function() -- Line: 36; upvalues: PopoverSide (upval), u2 (val)
                            return {position = PopoverSide.Right, offset = u2.Size.Size_200}
                        end,
                        {u2}
                    ),
                    radius = Radius.Small,
                    backgroundStyle = u2.Inverse.Surface.Surface_0,
                },
                React.createElement(
                    View,
                    {
                        tag = "col gap-xsmall auto-xy",
                        padding = {
                            top = UDim.new(0, u2.Size.Size_100),
                            bottom = UDim.new(0, u2.Size.Size_150),
                            left = UDim.new(0, u2.Size.Size_150),
                            right = UDim.new(0, u2.Size.Size_150),
                        },
                        sizeConstraint = {
                            MaxSize = Vector2.new(useScaledValue(Constants.TOOLTIP_MAX_WIDTH), (1 / 0)),
                        },
                    },
                    {
                        Title = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "shrink auto-xy text-body-small text-truncate-end content-inverse-emphasis",
                                Text = a1.title,
                                testId = ("%*--title"):format(a1.testId),
                            }
                        ),
                    }
                )
            ),
        }
    )
end

return function(a1)
    -- Line: 81
    -- upvalues: usePlugin (val), isPluginSecurity (val), React (val), NavigationRailTooltipPanel (val)
    -- types: a1: table
    local v1
    _, v1 = usePlugin()

    if isPluginSecurity() and v1 then
        return nil
    end

    return React.createElement(NavigationRailTooltipPanel, a1)
end