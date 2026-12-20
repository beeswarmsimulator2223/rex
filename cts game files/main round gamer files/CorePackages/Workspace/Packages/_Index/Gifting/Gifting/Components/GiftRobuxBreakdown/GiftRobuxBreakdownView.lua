-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftRobuxBreakdown.GiftRobuxBreakdownView
-- Decompile time: 3.79 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Divider = Foundation.Divider
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function PriceLine(a1)
    -- Line: 41
    -- upvalues: React (val), View (val), Text (val), Icon (val), IconName (val), IconSize (val)
    -- types: a1: table
    local line = a1.line
    local v1 = if not a1.isTotal then
        "fill auto-y text-body-small text-align-x-left content-emphasis"
    else
        "fill auto-y text-title-small text-align-x-left content-emphasis"
    local v2 = if not a1.isTotal then
        "auto-xy text-body-small content-emphasis"
    else
        "auto-xy text-title-small content-emphasis"

    return React.createElement(
        View,
        {tag = "row align-y-center size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Label = React.createElement(
                Text,
                {LayoutOrder = 1, tag = v1, Text = line.label}
            ),
            Amount = React.createElement(
                View,
                {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 2},
                {
                    Prefix = if not line.amountPrefix then
                        nil
                    else
                        React.createElement(
                            Text,
                            {LayoutOrder = 1, tag = v2, Text = line.amountPrefix}
                        ),
                    RobuxIcon = React.createElement(
                        Icon,
                        {LayoutOrder = 2, name = IconName.Robux, size = IconSize.XSmall}
                    ),
                    Value = React.createElement(
                        Text,
                        {LayoutOrder = 3, tag = v2, Text = line.amountText}
                    ),
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 84
    -- upvalues: React (val), PriceLine (val), View (val), StateLayerAffordance (val), Icon (val), IconName (val)
    -- upvalues: IconSize (val), Text (val), Divider (val)
    -- types: a1: table
    local v1
    local v2 = {}

    for i, j in a1.discounts do
        v1 = ("Discount-%*"):format(i)
        v2[v1] = (React.createElement(
            PriceLine,
            {line = j, LayoutOrder = i + 1}
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col size-full-0 auto-y stroke-default radius-medium clip",
            testId = "GiftRobuxBreakdownView",
        },
        {
            Header = React.createElement(
                View,
                {
                    tag = "row align-y-center gap-small size-full-0 auto-y padding-x-medium padding-y-small radius-medium",
                    testId = "gift-robux-breakdown-toggle",
                    LayoutOrder = 1,
                    onActivated = a1.onToggle,
                    stateLayer = {affordance = StateLayerAffordance.Background},
                },
                {
                    PlusIcon = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            name = IconName.RobloxPlus,
                            size = IconSize.Medium,
                        }
                    ),
                    Summary = React.createElement(
                        View,
                        {tag = "row align-y-center fill gap-xxsmall auto-y", LayoutOrder = 2},
                        {
                            Leading = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-body-medium text-align-x-left content-emphasis",
                                    testId = "gift-robux-breakdown-summary-leading",
                                    LayoutOrder = 1,
                                    Text = a1.summaryLeadingText,
                                }
                            ),
                            Amount = React.createElement(
                                View,
                                {tag = "row align-y-center gap-xxsmall auto-xy", LayoutOrder = 2},
                                {
                                    RobuxIcon = React.createElement(
                                        Icon,
                                        {
                                            LayoutOrder = 1,
                                            name = IconName.Robux,
                                            size = IconSize.Small,
                                        }
                                    ),
                                    Value = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-title-medium text-no-wrap content-emphasis",
                                            testId = "gift-robux-breakdown-summary-amount",
                                            LayoutOrder = 2,
                                            Text = a1.summaryAmountText,
                                        }
                                    ),
                                }
                            ),
                            Trailing = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-body-medium text-align-x-left content-emphasis",
                                    testId = "gift-robux-breakdown-summary-trailing",
                                    LayoutOrder = 3,
                                    Text = a1.summaryTrailingText,
                                }
                            ),
                        }
                    ),
                    Chevron = React.createElement(
                        Icon,
                        {
                            testId = "gift-robux-breakdown-chevron",
                            LayoutOrder = 3,
                            name = IconName.ChevronLargeDown,
                            size = IconSize.Medium,
                            Rotation = if not a1.isExpanded then 0 else 180,
                        }
                    ),
                }
            ),
            Content = if not a1.isExpanded then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "col gap-small size-full-0 auto-y padding-x-medium padding-bottom-medium padding-top-xsmall",
                        testId = "gift-robux-breakdown-content",
                        LayoutOrder = 2,
                    },
                    {
                        Rows = React.createElement(
                            View,
                            {tag = "col gap-xxsmall size-full-0 auto-y", LayoutOrder = 1},
                            {
                                Subtotal = React.createElement(
                                    PriceLine,
                                    {LayoutOrder = 1, line = a1.subtotal}
                                ),
                                Discounts = React.createElement(
                                    View,
                                    {tag = "col gap-xxsmall size-full-0 auto-y", LayoutOrder = 2},
                                    v2
                                ),
                            }
                        ),
                        Divider = React.createElement(
                            Divider,
                            {LayoutOrder = 2}
                        ),
                        Total = React.createElement(
                            PriceLine,
                            {isTotal = true, LayoutOrder = 3, line = a1.total}
                        ),
                    }
                ),
        }
    )
end)