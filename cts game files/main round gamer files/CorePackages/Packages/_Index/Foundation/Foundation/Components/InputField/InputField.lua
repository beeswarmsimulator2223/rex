-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputField.InputField
-- Decompile time: 3.85 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Components = Foundation.Components
local HintText = require(Components.HintText)
local InputLabel = require(Components.InputLabel)

require(Components.Types)

local View = require(Components.View)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local Constants = require(Foundation.Constants)
local u41 = {
    testId = "--foundation-input-field",
    size = (require(Foundation.Enums.InputLabelSize)).Small,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 45
        -- upvalues: withDefaults (val), u41 (val), useScaledValue (val), Constants (val), React (val), View (val)
        -- upvalues: withCommonProps (val), InputLabel (val), HintText (val)
        local v1 = withDefaults(a1, u41)
        local v2 = useScaledValue(Constants.DEFAULT_INPUT_FIELD_WIDTH_PIXELS)
        local u13 = React.useRef(nil)
        local v3 = React.useCallback(
            function() -- Line: 50; upvalues: u13 (val)
                if u13.current and not u13.current.getIsFocused() then
                    u13.current.focus()
                end
            end,
            {}
        )

        React.useImperativeHandle(
            v1.textBoxRef,
            function() -- Line: 56; upvalues: u13 (val)
                if not u13.current then
                    return nil
                end

                return {
                    focus = u13.current.focus,
                    releaseFocus = u13.current.releaseFocus,
                    getIsFocused = u13.current.getIsFocused,
                    getCursorPosition = u13.current.getCursorPosition,
                    getSelectionStart = u13.current.getSelectionStart,
                    setCursorPosition = u13.current.setCursorPosition,
                    setSelectionStart = u13.current.setSelectionStart,
                }
            end,
            {}
        )

        local createElement = React.createElement
        local v4 = {tag = "col gap-small auto-y"}
        local v5 = if v1.width then
            UDim2.new(v1.width, UDim.new(0, 0))
        else
            UDim2.fromOffset(v2, 0)
        v4.Size = v5
        v4.ref = a2

        return createElement(
            View,
            withCommonProps(v1, v4),
            {
                Label = if not (#v1.label > 0) then
                    nil
                else
                    React.createElement(
                        InputLabel,
                        {
                            LayoutOrder = 1,
                            Text = v1.label,
                            size = v1.size,
                            isRequired = v1.isRequired,
                            isDisabled = v1.isDisabled,
                            onActivated = v3,
                            testId = ("%*--label"):format(v1.testId),
                        }
                    ),
                InputWrapper = React.createElement(
                    View,
                    {
                        tag = "size-full-0 auto-y",
                        LayoutOrder = 2,
                        testId = ("%*--input-wrapper"):format(v1.testId),
                    },
                    {Input = v1.input(u13)}
                ),
                Hint = if not v1.hint then
                    nil
                else
                    React.createElement(
                        HintText,
                        {
                            LayoutOrder = 3,
                            text = v1.hint,
                            hasError = v1.hasError,
                            isDisabled = v1.isDisabled,
                            testId = ("%*--hint"):format(v1.testId),
                        }
                    ),
            }
        )
    end)
)