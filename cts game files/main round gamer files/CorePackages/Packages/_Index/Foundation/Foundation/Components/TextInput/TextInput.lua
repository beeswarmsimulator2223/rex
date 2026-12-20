-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.TextInput.TextInput
-- Decompile time: 4.68 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Components = Foundation.Components
local Icon = require(Components.Icon)
local IconButton = require(Components.IconButton)
local InputField = require(Components.InputField)
local InternalTextInput = require(Components.InternalTextInput)

require(Foundation.Components.Types)

local View = require(Components.View)
local useTextInputVariants = require(Foundation.Components.TextInput.useTextInputVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Enums.InputVariant)

local getInputTextSize = require(Foundation.Utility.getInputTextSize)
require(Foundation.Enums.ControlState)

local u63 = {testId = "--foundation-text-input", size = InputSize.Large}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 51
        -- upvalues: withDefaults (val), u63 (val), useTokens (val), useTextInputVariants (val), React (val)
        -- upvalues: InputField (val), withCommonProps (val), getInputTextSize (val), InternalTextInput (val)
        -- upvalues: View (val), Icon (val), IconButton (val)
        local u5 = withDefaults(a1, u63)
        local u12 = useTextInputVariants(useTokens(), u5.size, u5.variant)

        return React.createElement(
            InputField,
            withCommonProps(
                u5,
                {
                    width = u5.width,
                    ref = a2,
                    label = u5.label,
                    size = getInputTextSize(u5.size),
                    isRequired = u5.isRequired,
                    isDisabled = u5.isDisabled,
                    hasError = u5.hasError,
                    hint = u5.hint,
                    textBoxRef = u5.textBoxRef,
                    input = function(a1)
                        -- Line: 69
                        -- upvalues: React (upval), InternalTextInput (upval), u5 (val), u12 (val), View (upval)
                        -- upvalues: Icon (upval), IconButton (upval)
                        local v1
                        local createElement = React.createElement
                        local v2 = InternalTextInput
                        local v3 = {
                            ref = a1,
                            inputRef = u5.inputRef,
                            hasError = u5.hasError,
                            isDisabled = u5.isDisabled,
                            hasClearButton = u5.hasClearButton,
                            text = u5.text,
                            textInputType = u5.textInputType,
                            focusBehavior = u5.focusBehavior,
                            size = u5.size,
                            variant = u5.variant,
                            Selectable = u5.Selectable,
                            NextSelectionUp = u5.NextSelectionUp,
                            NextSelectionDown = u5.NextSelectionDown,
                            NextSelectionLeft = u5.NextSelectionLeft,
                            NextSelectionRight = u5.NextSelectionRight,
                        }
                        v3.horizontalPadding = {
                            left = u12.container.horizontalPadding,
                            right = u12.container.horizontalPadding,
                        }
                        v3.onChanged = u5.onChanged
                        v3.onFocus = u5.onFocusGained
                        v3.onFocusLost = u5.onFocusLost
                        v3.onReturnPressed = u5.onReturnPressed
                        v3.placeholder = u5.placeholder
                        v3.leadingElement = if not u5.leadingIcon then
                            nil
                        else
                            React.createElement(
                                View,
                                {tag = "row align-y-center size-0-full auto-x"},
                                React.createElement(
                                    Icon,
                                    {
                                        name = u5.leadingIcon,
                                        style = u12.icon.style,
                                        size = u12.icon.size,
                                    }
                                )
                            )

                        if not u5.iconTrailing then
                            v1 = nil
                        else
                            local v4
                            local createElement_4 = React.createElement

                            if type(u5.iconTrailing) ~= "table"
                                or not u5.iconTrailing.onActivated then
                                local createElement_6 = React.createElement
                                local v5 = {}
                                local name = if type(u5.iconTrailing) ~= "table" then
                                    u5.iconTrailing
                                else
                                    u5.iconTrailing.name
                                v5.name = name
                                v5.style = u12.icon.style
                                v5.size = u12.icon.size
                                v4 = createElement_6(Icon, v5)
                            else
                                v4 = React.createElement(
                                    IconButton,
                                    {
                                        onActivated = u5.iconTrailing.onActivated,
                                        isDisabled = u5.isDisabled,
                                        size = u12.icon.size,
                                        icon = u5.iconTrailing.name,
                                        testId = ("%*--trailing-icon-button"):format(u5.testId),
                                    }
                                )
                            end

                            v1 = createElement_4(
                                View,
                                {tag = "row align-y-center size-0-full auto-x"},
                                v4
                            )
                        end

                        v3.trailingElement = v1
                        v3.testId = ("%*--internal-text-input"):format(u5.testId)

                        return createElement(v2, v3)
                    end,
                }
            )
        )
    end)
)