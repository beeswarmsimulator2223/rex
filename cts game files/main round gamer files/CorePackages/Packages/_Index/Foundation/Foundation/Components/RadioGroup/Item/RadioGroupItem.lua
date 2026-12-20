-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.RadioGroup.Item.RadioGroupItem
-- Decompile time: 3.92 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Components = Foundation.Components
local InternalInput = require(Components.InternalInput)

require(Components.Types)

local View = require(Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local useRadioGroupItemVariants = require(script.Parent.useRadioGroupItemVariants)
local InputSize = require(Foundation.Enums.InputSize)
local InputPlacement = require(Foundation.Enums.InputPlacement)
local useInputGroupDefaults = require(Foundation.Components.InternalInputGroup.useInputGroupDefaults)
local useRadioGroup = require(script.Parent.Parent.useRadioGroup)
local u55 = {isDisabled = false, size = InputSize.Medium, placement = InputPlacement.Start}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 50
        -- upvalues: useInputGroupDefaults (val), u55 (val), useRadioGroup (val), useTokens (val), React (val)
        -- upvalues: useRadioGroupItemVariants (val), InternalInput (val), withCommonProps (val), Constants (val)
        -- upvalues: View (val)
        local u5 = useInputGroupDefaults(a1, u55)
        local isDisabled = u5.isDisabled
        local u8 = useRadioGroup()
        local v1 = u8.value == u5.value
        local label = u5.label or u5.value
        local v2 = useTokens()
        local useCallback = React.useCallback
        local v3 = {isDisabled, u5.value, u8.onValueChanged}
        local v4 = useCallback(
            function() -- Line: 60; upvalues: u8 (val), u5 (val)
                u8.onValueChanged(u5.value)
            end,
            v3
        )
        local v5 = useRadioGroupItemVariants(v2, u5.size)
        u5.testId = ("%*--item-%*"):format(u8.testId, u5.value)

        return React.createElement(
            InternalInput,
            withCommonProps(
                u5,
                {
                    isChecked = v1,
                    isDisabled = isDisabled,
                    onActivated = v4,
                    label = {
                        text = label,
                        position = Constants.INPUT_PLACEMENT_TO_LABEL_ALIGNMENT[u5.placement],
                        hint = u5.hint,
                    },
                    customVariantProps = v5.input,
                    size = u5.size,
                    Selectable = u8.Selectable,
                    ref = a2,
                }
            ),
            {
                Center = if not v1 then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = v5.checkmark.tag,
                            backgroundStyle = v5.checkmark.style,
                        }
                    ),
            }
        )
    end)
)