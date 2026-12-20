-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tabs.TabItem
-- Decompile time: 4.82 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Parent.BuilderIcons)

local FillBehavior = require(Foundation.Enums.FillBehavior)
require(Foundation.Enums.InputSize)
require(Foundation.Enums.StatusIndicatorShape)
require(Foundation.Enums.StatusIndicatorVariant)

local Text = require(Foundation.Components.Text)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Constants = require(Foundation.Constants)
local TabItemAccessory_2 = require(script.Parent.TabItemAccessory)
local TabItemAccessory = TabItemAccessory_2.TabItemAccessory
local resolve = TabItemAccessory_2.resolve
local useTabItemVariants = require(script.Parent.useTabItemVariants)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 79
        -- upvalues: useTokens (val), FillBehavior (val), useTabItemVariants (val), React (val), resolve (val)
        -- upvalues: View (val), Constants (val), TabItemAccessory (val), Text (val)
        local v1
        local u3 = useTokens()
        local Default = if not a1.isActive then
            u3.Color.Content.Emphasis
        else
            u3.Color.Content.Default
        local v2 = useTabItemVariants(u3, a1.size, a1.fillBehavior == FillBehavior.Fill)
        local v3 = {u3}
        local v4 = React.useMemo(
            function() -- Line: 88; upvalues: u3 (val)
                return {
                    offset = 0,
                    radius = UDim.new(0, 0),
                    borderWidth = u3.Stroke.Thicker,
                }
            end,
            v3
        )
        v1, v3 = resolve(a1.leading, a1.trailing, a1.icon, a1.indicator)

        return React.createElement(
            View,
            {
                tag = v2.container.tag,
                GroupTransparency = if not a1.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                testId = a1.testId,
            },
            {
                Interactive = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(1, 1),
                        onActivated = function() -- Line: 106; upvalues: a1 (val)
                            a1.onActivated(a1.id)
                        end,
                        selection = {Selectable = not a1.isDisabled},
                        cursor = v4,
                        isDisabled = a1.isDisabled,
                        ref = a2,
                    }
                ),
                Content = React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        tag = v2.content.tag,
                        Size = v2.content.Size,
                    },
                    {
                        Leading = if not v1 then
                            nil
                        else
                            React.createElement(
                                TabItemAccessory,
                                {
                                    LayoutOrder = 1,
                                    accessory = v1,
                                    contentStyle = Default,
                                    iconSize = v2.icon.size,
                                    testId = ("%*--leading"):format(a1.testId),
                                }
                            ),
                        Text = React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                Text = a1.text,
                                style = Default,
                                tag = v2.text.tag,
                            }
                        ),
                        Trailing = if not v3 then
                            nil
                        else
                            React.createElement(
                                TabItemAccessory,
                                {
                                    LayoutOrder = 3,
                                    accessory = v3,
                                    contentStyle = Default,
                                    iconSize = v2.icon.size,
                                    testId = ("%*--trailing"):format(a1.testId),
                                }
                            ),
                    }
                ),
            }
        )
    end)
)