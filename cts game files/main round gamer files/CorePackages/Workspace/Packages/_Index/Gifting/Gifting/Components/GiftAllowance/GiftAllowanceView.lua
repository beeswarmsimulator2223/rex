-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftAllowance.GiftAllowanceView
-- Decompile time: 1.64 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), IconName (val), IconVariant (val), IconSize (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-large size-full-0 auto-y padding-medium stroke-default radius-medium",
            testId = "GiftAllowanceView",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            RemainingGifts = React.createElement(
                View,
                {tag = "row align-y-center fill gap-medium auto-y", LayoutOrder = 1},
                {
                    GiftIcon = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            name = IconName.GiftBox,
                            variant = IconVariant.Regular,
                            size = IconSize.Medium,
                            style = v1.Color.Content.Emphasis,
                        }
                    ),
                    Label = React.createElement(
                        Text,
                        {
                            tag = "fill auto-y text-body-medium text-no-wrap text-align-x-left content-emphasis",
                            testId = "gift-allowance-remaining-gifts",
                            LayoutOrder = 2,
                            Text = a1.remainingGiftsText,
                        }
                    ),
                }
            ),
            Expiry = React.createElement(
                View,
                {
                    tag = "row align-y-center gap-xsmall auto-xy padding-x-small padding-y-xsmall radius-small bg-shift-200",
                    testId = "gift-allowance-expiry-pill",
                    LayoutOrder = 2,
                },
                {
                    ClockIcon = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            name = IconName.Clock,
                            variant = IconVariant.Filled,
                            size = IconSize.XSmall,
                            style = v1.Color.Content.Emphasis,
                        }
                    ),
                    Label = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-caption-medium text-no-wrap content-emphasis",
                            testId = "gift-allowance-expiry",
                            LayoutOrder = 2,
                            Text = a1.expiryText,
                        }
                    ),
                }
            ),
        }
    )
end)