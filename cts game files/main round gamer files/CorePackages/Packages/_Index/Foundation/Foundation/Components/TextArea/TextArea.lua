-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.TextArea.TextArea
-- Decompile time: 3.45 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Components = Foundation.Components
local InputField = require(Components.InputField)
local InternalTextInput = require(Components.InternalTextInput)

require(Foundation.Components.Types)

local getInputTextSize = require(Foundation.Utility.getInputTextSize)
local useTextInputVariants = require(Components.TextInput.useTextInputVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Enums.InputVariant)
require(Foundation.Enums.ControlState)

local u53 = {numLines = 3, testId = "--foundation-text-area", size = InputSize.Medium}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 39
        -- upvalues: withDefaults (val), u53 (val), useTokens (val), useTextInputVariants (val), React (val)
        -- upvalues: InputField (val), withCommonProps (val), getInputTextSize (val), InternalTextInput (val)
        local u5 = withDefaults(a1, u53)
        local u7 = useTokens()
        local u12 = useTextInputVariants(u7, u5.size, u5.variant)

        return React.createElement(
            InputField,
            withCommonProps(
                u5,
                {
                    width = if not u5.width then nil else u5.width,
                    label = u5.label,
                    size = getInputTextSize(u5.size),
                    hint = u5.hint,
                    hasError = u5.hasError,
                    isDisabled = u5.isDisabled,
                    isRequired = u5.isRequired,
                    input = function(a1)
                        -- Line: 55
                        -- upvalues: React (upval), InternalTextInput (upval), u5 (val), u12 (val), u7 (val)
                        return React.createElement(
                            InternalTextInput,
                            {
                                LayoutOrder = 2,
                                inputRef = u5.inputRef,
                                size = u5.size,
                                variant = u5.variant,
                                numLines = u5.numLines,
                                focusBehavior = u5.focusBehavior,
                                onFocus = u5.onFocusGained,
                                onFocusLost = u5.onFocusLost,
                                onChanged = u5.onChanged,
                                text = u5.text,
                                hasError = u5.hasError,
                                isDisabled = u5.isDisabled,
                                hasClearButton = u5.hasClearButton,
                                placeholder = u5.placeholder,
                                horizontalPadding = {
                                    left = u12.container.horizontalPadding,
                                    right = u12.container.horizontalPadding
                                        - UDim.new(0, u7.Size.Size_150),
                                },
                                ref = a1,
                                testId = ("%*--input"):format(u5.testId),
                            }
                        )
                    end,
                    textBoxRef = u5.textBoxRef,
                    ref = a2,
                }
            )
        )
    end)
)