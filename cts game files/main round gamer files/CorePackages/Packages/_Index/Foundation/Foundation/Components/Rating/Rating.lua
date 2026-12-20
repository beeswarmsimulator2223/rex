-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Rating.Rating
-- Decompile time: 7.36 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local ChipSize = require(Foundation.Enums.ChipSize)
local Divider = require(Foundation.Components.Divider)
local Icon = require(Foundation.Components.Icon)
local Orientation = require(Foundation.Enums.Orientation)
local RatingValue = require(Foundation.Enums.RatingValue)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useRatingVariants = require(script.Parent.useRatingVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local Icon_2 = BuilderIcons.Icon
local IconVariant = BuilderIcons.IconVariant
local u64 = {
    Selectable = true,
    testId = "--foundation-rating",
    size = ChipSize.Medium,
    value = RatingValue.None,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 46
        -- upvalues: withDefaults (val), u64 (val), useTokens (val), useRatingVariants (val), React (val)
        -- upvalues: RatingValue (val), View (val), withCommonProps (val), Icon (val), Icon_2 (val), IconVariant (val)
        -- upvalues: Text (val), Divider (val), Orientation (val)
        local v1 = withDefaults(a1, u64)
        local u7 = useTokens()
        local v2 = useRatingVariants(u7, v1.size)
        local v3 = React.useRef(nil)
        local v4 = React.useRef(nil)
        local v5 = {u7}
        local v6 = React.useMemo(
            function() -- Line: 54; upvalues: u7 (val)
                local v1 = math.floor(u7.Stroke.Thicker)
                return {
                    radius = UDim.new(0, u7.Radius.Circle),
                    offset = v1 * 2,
                    borderWidth = v1,
                }
            end,
            v5
        )
        local v7 = v1.value == RatingValue.ThumbUp
        v5 = v1.value == RatingValue.ThumbDown
        local createElement = React.createElement
        local v8 = withCommonProps(
            v1,
            {
                tag = v2.container.tag,
                backgroundStyle = v2.container.backgroundStyle,
                ref = a2,
            }
        )
        local v9 = {}
        local createElement_2 = React.createElement
        local v10 = {
            LayoutOrder = 1,
            tag = v2.thumbUpSegment.tag,
            ref = v3,
            onActivated = v1.onThumbUp,
            cursor = v6,
            selection = {
                Selectable = v1.Selectable,
                NextSelectionUp = v1.NextSelectionUp,
                NextSelectionDown = v1.NextSelectionDown,
                NextSelectionLeft = v1.NextSelectionLeft,
                NextSelectionRight = v4,
            },
            testId = ("%*--thumb-up"):format(v1.testId),
        }
        local v11 = {}
        local createElement_3 = React.createElement
        local v12 = {LayoutOrder = 1, tag = v2.thumbUpIcon.tag}
        local v13 = {}
        local createElement_4 = React.createElement
        local v14 = {name = Icon_2.ThumbUp}
        local Filled = if not v7 then IconVariant.Regular else IconVariant.Filled
        v14.variant = Filled
        v14.size = v2.iconSize
        v14.style = v2.text.contentStyle
        v14.testId = ("%*--thumb-up-icon"):format(v1.testId)
        v13.Icon = createElement_4(Icon, v14)
        v11.Icon = createElement_3(View, v12, v13)
        v11.Text = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                Text = v1.text,
                textStyle = v2.text.contentStyle,
                tag = v2.text.tag,
                testId = ("%*--text"):format(v1.testId),
            }
        )
        v9.ThumbUp = createElement_2(View, v10, v11)
        v9.Divider = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = v2.dividerContainer.tag,
                testId = ("%*--divider"):format(v1.testId),
            },
            {
                Line = React.createElement(
                    Divider,
                    {orientation = Orientation.Vertical}
                ),
            }
        )
        local createElement_8 = React.createElement
        v10 = {
            LayoutOrder = 3,
            tag = v2.thumbDownSegment.tag,
            ref = v4,
            onActivated = v1.onThumbDown,
            cursor = v6,
            selection = {
                Selectable = v1.Selectable,
                NextSelectionUp = v1.NextSelectionUp,
                NextSelectionDown = v1.NextSelectionDown,
                NextSelectionLeft = v3,
                NextSelectionRight = v1.NextSelectionRight,
            },
            testId = ("%*--thumb-down"):format(v1.testId),
        }
        v11 = {}
        local createElement_9 = React.createElement
        v12 = {LayoutOrder = 1, tag = v2.thumbDownIcon.tag}
        v13 = {}
        local createElement_10 = React.createElement
        v14 = {name = Icon_2.ThumbDown}
        local Filled_2 = if not v5 then IconVariant.Regular else IconVariant.Filled
        v14.variant = Filled_2
        v14.size = v2.iconSize
        v14.style = v2.text.contentStyle
        v14.testId = ("%*--thumb-down-icon"):format(v1.testId)
        v13.Icon = createElement_10(Icon, v14)
        v11.Icon = createElement_9(View, v12, v13)
        v9.ThumbDown = createElement_8(View, v10, v11)

        return createElement(View, v8, v9)
    end)
)