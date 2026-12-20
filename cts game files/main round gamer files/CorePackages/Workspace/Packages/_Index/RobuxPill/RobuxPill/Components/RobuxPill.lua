-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobuxPill.RobuxPill.Components.RobuxPill
-- Decompile time: 7.30 ms

local RobuxPill = script:FindFirstAncestor("RobuxPill")
local Parent = RobuxPill.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local Icon = Foundation.Icon
local Button = Foundation.Button
local Skeleton = Foundation.Skeleton
local FillBehavior = Foundation.Enums.FillBehavior
local IconSize = Foundation.Enums.IconSize
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius
local FFlagRobuxPillSingleFocusTarget = require(RobuxPill.Flags.FFlagRobuxPillSingleFocusTarget)

local function numWithCommas(a1) -- Line: 34; types: a1: number
    return tostring(a1):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 38
        -- upvalues: useTokens (val), FFlagRobuxPillSingleFocusTarget (val), React (val), Foundation (val), Icon (val)
        -- upvalues: IconName (val), IconSize (val), Skeleton (val), Radius (val), Text (val), Button (val)
        -- upvalues: InputSize (val), FillBehavior (val)
        -- types: a1: table
        local v1 = useTokens()
        local showBorder = if a1.showBorder ~= nil then a1.showBorder else true
        local v2 = if not FFlagRobuxPillSingleFocusTarget then nil else false
        local createElement = React.createElement
        local View = Foundation.View
        local v3 = {
            testId = "robux-pill",
            tag = {
                ["size-full-1400 padding-medium"] = a1.isCompact == true,
                ["size-full-0 auto-y"] = a1.isCompact ~= true,
                ["padding-xlarge"] = not a1.isCompact and showBorder,
                ["padding-x-medium padding-y-xlarge"] = not a1.isCompact and not showBorder,
            },
            onActivated = a1.onBuyActivated,
            LayoutOrder = a1.layoutOrder,
            ref = a2,
        }
        v3.stroke = if not showBorder then
            nil
        else
            {
                Color = v1.Color.Stroke.Default.Color3,
                Transparency = v1.Color.Stroke.Default.Transparency,
                Thickness = v1.Stroke.Standard,
            }
        v3.cornerRadius = if not showBorder then nil else UDim.new(0, v1.Radius.Medium)
        local v4 = {}
        local createElement_2 = React.createElement
        local View_2 = Foundation.View
        local v5 = {
            testId = "robux-container",
            tag = {
                ["row align-y-center position-center-left anchor-center-left auto-xy"] = true,
                ["gap-medium"] = a1.isCompact == true,
                ["gap-small"] = a1.isCompact ~= true,
            },
        }
        local v6 = {}
        local createElement_3 = React.createElement
        local v7 = {LayoutOrder = 1, testId = "robux-icon", name = IconName.Robux}
        local Large = if not a1.isCompact then IconSize.Medium else IconSize.Large
        v7.size = Large
        v6.RobuxIcon = createElement_3(Icon, v7)
        local v8 = if a1.robuxBalance ~= nil then
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(0.5, 0, 0, 0),
                    tag = {
                        ["auto-y text-align-x-left text-truncate-end content-emphasis"] = true,
                        ["text-heading-small"] = a1.isCompact == true,
                        ["text-title-large"] = a1.isCompact ~= true,
                    },
                    Text = tostring(a1.robuxBalance):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""),
                }
            )
        else
            React.createElement(
                Foundation.View,
                {tag = "size-2500-800", LayoutOrder = 2},
                {
                    Skeleton = React.createElement(
                        Skeleton,
                        {testId = "robux-balance-skeleton", radius = Radius.Medium}
                    ),
                }
            )
        v6.RobuxAmount = v8
        v4.RobuxContainer = createElement_2(View_2, v5, v6)
        local v9 = if not a1.isCompact then
            React.createElement(
                Button,
                {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    text = a1.buyButtonText,
                    size = InputSize.Small,
                    Selectable = v2,
                    onActivated = a1.onBuyActivated,
                    testId = a1.buyButtonTestId,
                }
            )
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "anchor-center-right auto-xy",
                    testId = "buy-robux-button-container",
                    Position = UDim2.new(1, 0, 0.5, 0),
                    sizeConstraint = {MinSize = Vector2.new(84, 0)},
                },
                {
                    Button = React.createElement(
                        Button,
                        {
                            text = a1.buyButtonText,
                            size = InputSize.Small,
                            Selectable = v2,
                            onActivated = a1.onBuyActivated,
                            fillBehavior = FillBehavior.Fill,
                            testId = a1.buyButtonTestId,
                        }
                    ),
                }
            )
        v4.BuyRobuxButton = v9

        return createElement(View, v3, v4)
    end)
)