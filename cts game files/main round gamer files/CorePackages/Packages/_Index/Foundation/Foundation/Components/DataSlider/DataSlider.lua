-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DataSlider.DataSlider
-- Decompile time: 14.41 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local InternalSlider = require(Foundation.Components.InternalSlider)
local SliderKnob = require(Foundation.Components.InternalSlider.SliderKnob)
local SliderTrack = require(Foundation.Components.InternalSlider.SliderTrack)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local getKnobSize = require(Foundation.Components.Knob.getKnobSize)
local useIconSize = require(Foundation.Utility.useIconSize)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useSliderValue = require(Foundation.Components.InternalSlider.useSliderValue)
local useSliderVariants = require(Foundation.Components.InternalSlider.useSliderVariants)
local useTextSize = require(Foundation.Utility.useTextSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local DataSliderAccessory = require(script.Parent.DataSliderAccessory)
local getDataSliderAccessoryForm = require(script.Parent.getDataSliderAccessoryForm)
local IconSize = require(Foundation.Enums.IconSize)
local DataSliderAccessoryPlacement = require(Foundation.Enums.DataSliderAccessoryPlacement)
local InputSize = require(Foundation.Enums.InputSize)
local SliderType = require(Foundation.Enums.SliderType)
local SliderVariant = require(Foundation.Enums.SliderVariant)
local Visibility = require(Foundation.Enums.Visibility)

local function hasContent(a1) -- Line: 107; types: a1: table?
    local v1 = false

    if a1 ~= nil then
        v1 = true

        if a1.text == nil then
            v1 = a1.icon ~= nil
        end
    end

    return v1
end

local u113 = {
    isDisabled = false,
    isContained = false,
    testId = "--foundation-data-slider",
    accessoryPlacement = DataSliderAccessoryPlacement.Bottom,
}
u113.range = NumberRange.new(0, 1)
u113.size = InputSize.Medium
u113.width = UDim.new(1, 0)
u113.knobVisibility = Visibility.Auto

return React.forwardRef(function(a1, a2)
    -- Line: 122
    -- upvalues: withDefaults (val), u113 (val), SliderType (val), DataSliderAccessoryPlacement (val), useTokens (val)
    -- upvalues: useSliderVariants (val), SliderVariant (val), useSliderValue (val), useTextSize (val)
    -- upvalues: useIconSize (val), IconSize (val), useScaledValue (val), React (val), getDataSliderAccessoryForm (val)
    -- upvalues: getKnobSize (val), SliderKnob (val), SliderTrack (val), InternalSlider (val), DataSliderAccessory (val)
    -- upvalues: withCommonProps (val), View (val), Constants (val), Text (val)
    local v1, v2, v3, v4
    local u532 = withDefaults(a1, u113)
    local u377 = a1.type == SliderType.Range
    local accessoryPlacement = u532.accessoryPlacement
    local v5 = accessoryPlacement == DataSliderAccessoryPlacement.Sides
    local v6 = useTokens()
    local u335 = useSliderVariants(v6, u532.size, SliderVariant.Standard, false)
    local u351 = useSliderValue(a1, u532.range, u532.testId)
    local v7 = useTextSize(if not v5 then nil else if not u532.leading then nil else u532.leading.text, v6.Typography.LabelMedium)
    local v8 = useTextSize(if not v5 then nil else if not u532.trailing then nil else u532.trailing.text, v6.Typography.LabelMedium)
    local v9 = useIconSize(IconSize.Medium, true)
    local v10 = useScaledValue(200)
    local v11, u278 = React.useState(nil)
    local v12, u313 = React.useState(1)
    local leading = u532.leading
    local v13 = false

    if leading ~= nil then
        v13 = true

        if leading.text == nil then
            v13 = leading.icon ~= nil
        end
    end

    local leading_2 = if not v13 then nil else u532.leading
    local trailing = u532.trailing
    local v14 = false

    if trailing ~= nil then
        v14 = true

        if trailing.text == nil then
            v14 = trailing.icon ~= nil
        end
    end

    local trailing_2 = if not v14 then nil else u532.trailing
    v14 = {}
    local v15 = {leading_2, trailing_2}
    local v16 = {v7, v8}

    for i = 1, 2 do
        v1 = v15[i]

        if v1 then
            v2 = v16[i]
            table.insert(
                v14,
                {
                    hasText = v1.text ~= nil,
                    hasIcon = v1.icon ~= nil,
                    textWidth = if not v2 then nil else v2.X,
                }
            )
        end
    end

    local v17 = if not v11 or not (#v14 > 0) then
        "Text"
    else
        getDataSliderAccessoryForm({
            width = v11 / v12,
            textMinTrackWidth = v10,
            accessoryMinTrackWidth = v6.Size.Size_3000,
            isSides = v5,
            gap = v6.Gap.Small,
            iconWidth = v9.X.Offset,
            accessories = v14,
        })
    local useCallback = React.useCallback
    v1 = {u532.onAbsoluteSizeChanged}
    local v18 = useCallback(
        function(a1) -- Line: 179; upvalues: u278 (val), u532 (val); types: a1: userdata
            u278(a1.AbsoluteSize.X)

            if u532.onAbsoluteSizeChanged then
                u532.onAbsoluteSizeChanged(a1)
            end
        end,
        v1
    )
    local Offset = getKnobSize(v6, u532.size).Y.Offset
    local v19 = {Offset}
    v1 = React.useCallback(
        function(a1) -- Line: 187; upvalues: Offset (val), u313 (val); types: a1: userdata
            if Offset > 0 and 0 < a1.AbsoluteSize.Y then
                u313(a1.AbsoluteSize.Y / Offset)
            end
        end,
        v19
    )
    local useCallback_3 = React.useCallback
    local v20 = {u532.size, u335, u351.thumbs}
    v2 = useCallback_3(
        function(a1, a2)
            -- Line: 194
            -- upvalues: React (upval), SliderKnob (upval), u532 (val), u335 (val), u351 (val)
            -- types: a1: number
            return React.createElement(
                SliderKnob,
                {
                    size = u532.size,
                    variant = u335.knob,
                    isVisible = a2.isVisible,
                    isDragging = a2.isDragging,
                    testId = ("%*--knob"):format(u351.thumbs[a1].testId),
                }
            )
        end,
        v20
    )
    local useCallback_4 = React.useCallback
    local v21 = {u532.range, u532.testId, u377, u351.singleValue, u335}
    v19 = useCallback_4(
        function(a1)
            -- Line: 207
            -- upvalues: React (upval), SliderTrack (upval), u335 (val), u377 (val), u351 (val), u532 (val)
            return React.createElement(
                SliderTrack,
                {
                    isVertical = false,
                    bar = u335.bar,
                    fill = u335.fill,
                    isRange = u377,
                    thumbSpan = a1,
                    singleValue = u351.singleValue,
                    range = u532.range,
                    testId = u532.testId,
                }
            )
        end,
        v21
    )
    local createElement = React.createElement
    local v22 = {
        LayoutOrder = 2,
        thumbs = u351.thumbs,
        onValueChanged = u351.onValueChanged,
        renderThumb = v2,
        renderTrack = v19,
        range = u532.range,
        step = u532.step,
        size = u532.size,
        isDisabled = u532.isDisabled,
        isContained = u532.isContained,
        knobVisibility = u532.knobVisibility,
        onDragStarted = u532.onDragStarted,
        onDragEnded = u532.onDragEnded,
        onAbsoluteSizeChanged = v1,
        testId = ("%*--slider"):format(u532.testId),
    }
    v20 = createElement(InternalSlider, v22)

    if not leading_2 or v17 == "Hidden" then
        v21 = nil
    else
        local createElement_2 = React.createElement
        v3 = {position = "Leading", LayoutOrder = 1, text = leading_2.text}
        local name = if typeof(leading_2.icon) ~= "table" then
            leading_2.icon
        else
            leading_2.icon.name
        v3.icon = name
        v3.iconVariant = if typeof(leading_2.icon) ~= "table" then
            nil
        else
            leading_2.icon.variant
        v3.form = v17
        v3.placement = accessoryPlacement
        v3.isDisabled = u532.isDisabled
        v3.testId = ("%*--leading"):format(u532.testId)
        v21 = createElement_2(DataSliderAccessory, v3)
    end

    if not trailing_2 or v17 == "Hidden" then
        v22 = nil
    else
        local createElement_3 = React.createElement
        v4 = {position = "Trailing", LayoutOrder = 3, text = trailing_2.text}
        local name_2 = if typeof(trailing_2.icon) ~= "table" then
            trailing_2.icon
        else
            trailing_2.icon.name
        v4.icon = name_2
        v4.iconVariant = if typeof(trailing_2.icon) ~= "table" then
            nil
        else
            trailing_2.icon.variant
        v4.form = v17
        v4.placement = accessoryPlacement
        v4.isDisabled = u532.isDisabled
        v4.testId = ("%*--trailing"):format(u532.testId)
        v22 = createElement_3(DataSliderAccessory, v4)
    end

    v3 = false

    if u532.label ~= nil then
        v3 = false

        if u532.label ~= "" then
            v3 = accessoryPlacement ~= DataSliderAccessoryPlacement.Top
        end
    end

    v4 = not v5

    if v4 then
        v4 = true

        if v21 == nil then
            v4 = v22 ~= nil
        end
    end

    local v23 = withCommonProps(
        u532,
        {
            tag = "col gap-xsmall auto-y",
            Size = UDim2.new(u532.width, UDim.new()),
            ref = a2,
        }
    )
    v23.onAbsoluteSizeChanged = v18
    local createElement_4 = React.createElement
    local v24 = {
        Label = if not v3 then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y padding-bottom-small",
                    LayoutOrder = 1,
                    GroupTransparency = if not u532.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                    testId = ("%*--label-container"):format(u532.testId),
                },
                {
                    Text = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis",
                            Text = u532.label,
                            testId = ("%*--label"):format(u532.testId),
                        }
                    ),
                }
            ),
    }
    v24.Track = if not v5 then
        v20
    else
        React.createElement(
            View,
            {tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 2},
            {
                Leading = v21,
                Slider = React.createElement(
                    View,
                    {tag = "fill auto-y", LayoutOrder = 2},
                    {Slider = v20}
                ),
                Trailing = v22,
            }
        )
    v24.Accessories = if not v4 then
        nil
    else
        React.createElement(
            View,
            {
                tag = "row gap-xsmall size-full-0 auto-y",
                LayoutOrder = if accessoryPlacement ~= DataSliderAccessoryPlacement.Top then 3 else 1,
            },
            {Leading = v21, Trailing = v22}
        )

    return createElement_4(View, v23, v24)
end)