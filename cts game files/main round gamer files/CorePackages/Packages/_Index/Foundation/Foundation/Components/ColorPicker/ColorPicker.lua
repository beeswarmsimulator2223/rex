-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ColorPicker.ColorPicker
-- Decompile time: 11.51 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BrickColorPicker = require(Foundation.Components.ColorPicker.BrickColorPicker)
local ColorInputMode = require(Foundation.Enums.ColorInputMode)
local ColorInputs = require(Foundation.Components.ColorPicker.ColorInputs)
local ColorSlider = require(Foundation.Components.ColorPicker.ColorSlider)
local ColorSliderType = require(Foundation.Enums.ColorSliderType)
local SVPicker = require(Foundation.Components.ColorPicker.SVPicker)
local ColorSlider_2 = require(Foundation.Components.ColorSlider)
local View = require(Foundation.Components.View)
local Flags = require(Foundation.Utility.Flags)
local colorUtils = require(Foundation.Components.ColorPicker.colorUtils)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

require(Foundation.Components.Types)

local u71 = {initialAlpha = 1, testId = "--foundation-color-picker", initialMode = ColorInputMode.RGB}

local function resolveInitialHSV(a1) -- Line: 50
    if type(a1) == "table" then
        return a1.H / 360, (a1.S or 100) / 100, (a1.V or 100) / 100
    end

    return a1:ToHSV()
end

return function(a1)
    -- Line: 58
    -- upvalues: ColorInputMode (val), withDefaults (val), u71 (val), useTokens (val), React (val), colorUtils (val)
    -- upvalues: View (val), withCommonProps (val), ColorInputs (val), BrickColorPicker (val), SVPicker (val)
    -- upvalues: Flags (val), ColorSlider_2 (val), ColorSliderType (val), ColorSlider (val)
    local v1, v2, v3
    local availableModes = a1.availableModes

    if not availableModes then
        availableModes = {
            ColorInputMode.RGB,
            ColorInputMode.HSV,
            ColorInputMode.Hex,
            ColorInputMode.Brick,
        }
    end

    local u15 = withDefaults(a1, u71)
    local Color3 = (useTokens()).Color.Extended.Magenta.Magenta_700.Color3
    local v4 = u15.initialColor or Color3
    local v5, u29 = React.useBinding(v4)

    if type(v4) ~= "table" then
        local v6, v7, v8 = v4:ToHSV()
        v2 = v6
        v3 = v7
        v1 = v8
    else
        v2 = v4.H / 360
        v3 = (v4.S or 100) / 100
        v1 = (v4.V or 100) / 100
    end

    local u53, u54 = React.useBinding(v2)
    local u59, u60 = React.useBinding(v3)
    local u65, u66 = React.useBinding(v1)
    local v9, u73 = React.useBinding(u15.initialAlpha or 1)
    local v10, u82 = React.useState(u15.initialMode or ColorInputMode.RGB)
    local u89 = v5:map(colorUtils.toColor3)
    local v11 = v5:map(function(a1) -- Line: 80; upvalues: colorUtils (upval)
        return not colorUtils.isPartialHSV(a1)
    end)
    local v12 = React.useRef(false)
    local useEffect = React.useEffect
    local v13 = {u15.initialMode}

    useEffect(
        function() -- Line: 87; upvalues: u15 (val), availableModes (val), u82 (val)
            local initialMode = u15.initialMode

            if initialMode then
                local v1 = false

                for i, j in availableModes do
                    if j == initialMode then
                        v1 = true
                        break
                    end
                end

                if not v1 then
                    warn((("ColorPicker: initialMode %* is not in availableModes. Using first available mode."):format(initialMode)))
                    u82(availableModes[1])
                end
            end
        end,
        v13
    )

    local useCallback = React.useCallback
    v13 = {u15.onColorChanged}
    local u115 = useCallback(
        function(a1, a2) -- Line: 106; upvalues: u29 (val), u15 (val); types: a1: userdata
            u29(a1)
            u15.onColorChanged(a1, a2)
        end,
        v13
    )
    local useCallback_2 = React.useCallback
    local v14 = {u15.onAlphaChanged}
    local v15 = useCallback_2(
        function(a1) -- Line: 111; upvalues: u73 (val), u15 (val)
            u73(a1)

            if u15.onAlphaChanged then
                u15.onAlphaChanged(a1)
            end
        end,
        v14
    )
    local v16 = {u115}
    v13 = React.useCallback(
        function(a1) -- Line: 118; upvalues: u115 (val); types: a1: userdata
            u115(a1.Color, a1)
        end,
        v16
    )
    v14 = u15.onAlphaChanged ~= nil
    local v17 = {u115}
    v16 = React.useCallback(
        function(a1) -- Line: 124; upvalues: u115 (val)
            u115(a1, nil)
        end,
        v17
    )
    local u163 = React.useCallback(
        colorUtils.createHSVUpdateHandler(u54, u60, u66, v16, v12),
        {v16, u54, u60, u66, u29}
    )
    v17 = React.useCallback(
        colorUtils.createColorInputChangeHandler(v16, v12, u54, u60, u66),
        {v16, v12, u54, u60, u66}
    )

    React.useEffect(
        function() -- Line: 150; upvalues: u89 (val), u54 (val), u60 (val), u66 (val)
            local v1, v2, v3 = u89:getValue():ToHSV()
            u54(v1)
            u60(v2)
            u66(v3)
        end,
        {}
    )

    return React.createElement(
        View,
        withCommonProps(
            u15,
            {tag = "col gap-small size-full-0 auto-y padding-small"}
        ),
        {
            ColorInputs = React.createElement(
                ColorInputs,
                {
                    LayoutOrder = 1,
                    color = v5,
                    alpha = v9,
                    onColorChanged = v17,
                    onAlphaChanged = if not v14 then nil else v15,
                    mode = v10,
                    onModeChanged = u82,
                    availableModes = availableModes,
                    testId = ("%*--input"):format(u15.testId),
                }
            ),
            BrickPicker = if v10 ~= ColorInputMode.Brick then
                nil
            else
                React.createElement(
                    BrickColorPicker,
                    {
                        LayoutOrder = 2,
                        selectedColor = u89,
                        onBrickColorChanged = v13,
                        testId = ("%*--brick-picker"):format(u15.testId),
                    }
                ),
            SVPickerContainer = if v10 == ColorInputMode.Brick then
                nil
            else
                React.createElement(
                    View,
                    {LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 156)},
                    {
                        SVPicker = React.createElement(
                            SVPicker,
                            {
                                hue = u53,
                                saturation = u59,
                                value = u65,
                                onChanged = function(a1, a2) -- Line: 193; upvalues: u163 (val), u53 (val)
                                    u163(u53:getValue(), a1, a2)
                                end,
                                onDragStarted = u15.onDragStarted,
                                onDragEnded = u15.onDragEnded,
                                showSelectionKnob = v11:getValue(),
                                testId = ("%*--sv-picker"):format(u15.testId),
                            }
                        ),
                    }
                ),
            HueSlider = if v10 == ColorInputMode.Brick then
                nil
            else
                if not Flags.FoundationColorPickerSliderRebuild then
                    React.createElement(
                        ColorSlider,
                        {
                            LayoutOrder = 3,
                            sliderType = ColorSliderType.Hue,
                            value = u53,
                            onValueChanged = function(a1) -- Line: 220; upvalues: u163 (val), u59 (val), u65 (val)
                                u163(a1, u59:getValue(), u65:getValue())
                            end,
                            onDragStarted = u15.onDragStarted,
                            onDragEnded = u15.onDragEnded,
                            testId = ("%*--hue-slider"):format(u15.testId),
                        }
                    )
                else
                    React.createElement(
                        ColorSlider_2,
                        {
                            LayoutOrder = 3,
                            type = ColorSliderType.Hue,
                            value = u53,
                            onValueChanged = function(a1) -- Line: 209; upvalues: u163 (val), u59 (val), u65 (val)
                                u163(a1, u59:getValue(), u65:getValue())
                            end,
                            onDragStarted = u15.onDragStarted,
                            onDragEnded = u15.onDragEnded,
                            testId = ("%*--hue-slider"):format(u15.testId),
                        }
                    ),
            AlphaSlider = if not v14 then
                nil
            else
                if not Flags.FoundationColorPickerSliderRebuild then
                    React.createElement(
                        ColorSlider,
                        {
                            LayoutOrder = 4,
                            sliderType = ColorSliderType.Alpha,
                            value = v9,
                            baseColor = u89,
                            onValueChanged = v15,
                            onDragStarted = u15.onDragStarted,
                            onDragEnded = u15.onDragEnded,
                            testId = ("%*--alpha-slider"):format(u15.testId),
                        }
                    )
                else
                    React.createElement(
                        ColorSlider_2,
                        {
                            LayoutOrder = 4,
                            type = ColorSliderType.Alpha,
                            value = v9,
                            baseColor = u89,
                            onValueChanged = v15,
                            onDragStarted = u15.onDragStarted,
                            onDragEnded = u15.onDragEnded,
                            testId = ("%*--alpha-slider"):format(u15.testId),
                        }
                    ),
        }
    )
end