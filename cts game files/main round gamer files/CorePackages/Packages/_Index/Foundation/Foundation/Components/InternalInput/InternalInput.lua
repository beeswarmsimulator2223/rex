-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInput.InternalInput
-- Decompile time: 6.79 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local useMotion = (require(Parent.Motion)).useMotion
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local Components = Foundation.Components
local InputLabel = require(Components.InputLabel)

require(Components.Types)

local View = require(Components.View)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local InputHint = require(script.Parent.InputHint)
local useInputMotionStates = require(script.Parent.useInputMotionStates)
local useInputVariants = require(script.Parent.useInputVariants)
local getInputTextSize = require(Foundation.Utility.getInputTextSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local Constants = require(Foundation.Constants)
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Enums.CursorType)
require(Foundation.Providers.Style.Tokens)

local u78 = {Selectable = true, testId = "--foundation-internal-input", size = InputSize.Medium}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 81
        -- upvalues: withDefaults (val), u78 (val), useTokens (val), useInputVariants (val), React (val)
        -- upvalues: useInputMotionStates (val), useMotion (val), Constants (val), StateLayerAffordance (val)
        -- upvalues: View (val), withCommonProps (val), Dash (val), InputLabel (val), getInputTextSize (val)
        -- upvalues: InputHint (val)
        local u59
        local u5 = withDefaults(a1, u78)
        local text = u5.label.text
        local position = u5.label.position or Enum.HorizontalAlignment.Right
        local u18 = if typeof(text) ~= "string" then text ~= nil else #text > 0
        local u22 = useTokens()
        local isChecked = u5.isChecked

        if not isChecked then
            isChecked = u5.isIndeterminate
        end

        local v1 = useInputVariants(u22, u5.size, position)
        local useMemo = React.useMemo
        local v2 = {u22, u18, u5.customVariantProps.cursorRadius}
        local v3 = useMemo(
            function() -- Line: 93; upvalues: u5 (val), u22 (val)
                local v1 = {}
                local cursorRadius = u5.customVariantProps.cursorRadius or UDim.new(0, 0)
                v1.radius = cursorRadius
                v1.offset = u22.Size.Size_200
                v1.borderWidth = u22.Stroke.Thicker

                return v1
            end,
            v2
        )
        local u55 = useInputMotionStates(u22, u5.customVariantProps.colors)
        v2, u59 = useMotion(u55.Default)
        local v4 = {isChecked, u55}

        React.useEffect(
            function() -- Line: 106; upvalues: isChecked (val), u59 (val), u55 (val)
                if isChecked then
                    u59(u55.Checked)
                    return
                end

                u59(u55.Default)
            end,
            v4
        )

        local useCallback = React.useCallback
        v4 = {u5.isDisabled, u5.isChecked, u5.onActivated}
        local v5 = useCallback(
            function() -- Line: 114; upvalues: u5 (val)
                if u5.isDisabled then
                    return
                end

                u5.onActivated(not u5.isChecked)
            end,
            v4
        )
        local v6 = {
            Selectable = if not u5.isDisabled then u5.Selectable else false,
            NextSelectionUp = u5.NextSelectionUp,
            NextSelectionDown = u5.NextSelectionDown,
            NextSelectionLeft = u5.NextSelectionLeft,
            NextSelectionRight = u5.NextSelectionRight,
        }
        v4 = {Active = not u5.isDisabled}
        v4.GroupTransparency = if not u5.isDisabled then 0 else Constants.DISABLED_TRANSPARENCY
        v4.onActivated = v5
        v4.stateLayer = {affordance = StateLayerAffordance.None}
        v4.selection = if not u18 then v6 else {Selectable = false}
        v4.cursor = if not u18 then v3 else nil
        v4.isDisabled = u5.isDisabled
        v4.ref = a2
        local thickness = if not u5.customVariantProps.stroke then
            v1.input.stroke.thickness
        else
            if u5.customVariantProps.stroke.thickness == nil then
                v1.input.stroke.thickness
            else
                u5.customVariantProps.stroke.thickness
        local v7 = React.useMemo(
            function() -- Line: 145; upvalues: StateLayerAffordance (upval)
                return {affordance = StateLayerAffordance.None}
            end,
            {}
        )
        local v8 = {
            tag = u5.customVariantProps.tag,
            Size = u5.customVariantProps.size - UDim2.fromOffset(thickness, thickness),
            backgroundStyle = v2.backgroundStyle,
            onActivated = v5,
            stateLayer = v7,
            stroke = {
                Color = v2.strokeStyle:map(function(a1) -- Line: 157
                    return a1.Color3
                end),
                Transparency = v2.strokeStyle:map(function(a1) -- Line: 160; upvalues: u5 (val), u18 (val), Constants (upval)
                    if u5.isDisabled and not u18 then
                        return Constants.DISABLED_TRANSPARENCY
                    end

                    return a1.Transparency
                end),
                Thickness = thickness,
                BorderStrokePosition = Enum.BorderStrokePosition.Inner,
            },
            selection = v6,
            cursor = if not u18 then nil else v3,
            LayoutOrder = if not u18 then nil else if position ~= Enum.HorizontalAlignment.Left then -1 else 1,
            testId = ("%*--container"):format(u5.testId),
        }

        if not u18 then
            return React.createElement(View, withCommonProps(u5, Dash.union(v4, v8)), u5.children)
        end

        local v9 = {
            tag = v1.container.tag,
            padding = {
                top = v1.container.padding,
                bottom = v1.container.padding,
                left = if position ~= Enum.HorizontalAlignment.Right then
                    nil
                else
                    v1.container.padding,
                right = if position ~= Enum.HorizontalAlignment.Left then
                    nil
                else
                    v1.container.padding,
            },
        }
        local v10 = if typeof(text) ~= "string" then
            text
        else
            React.createElement(
                InputLabel,
                {
                    Text = text,
                    textStyle = v2.labelStyle,
                    size = getInputTextSize(u5.size),
                    testId = ("%*--label"):format(u5.testId),
                }
            )
        local createElement_3 = React.createElement
        local v11 = withCommonProps(u5, Dash.union(v9, v4))
        local v12 = {Input = React.createElement(View, v8, u5.children)}
        v12.InputLabel = if u5.label.hint == nil or u5.label.hint == "" then
            v10
        else
            React.createElement(
                View,
                {tag = "col gap-xxsmall auto-xy"},
                {
                    InputLabel = v10,
                    Hint = React.createElement(
                        InputHint,
                        {
                            LayoutOrder = 2,
                            text = u5.label.hint,
                            size = getInputTextSize(u5.size),
                            testId = ("%*--hint"):format(u5.testId),
                        }
                    ),
                }
            )

        return createElement_3(View, v11, v12)
    end)
)