-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Checkbox.Checkbox
-- Decompile time: 4.14 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Components = Foundation.Components
local InternalInput = require(Components.InternalInput)
local Text = require(Components.Text)

require(Components.Types)

local useUncontrolledState = require(Components.InternalInput.useUncontrolledState)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local useCheckboxVariants = require(script.Parent.useCheckboxVariants)
local InputSize = require(Foundation.Enums.InputSize)
local InputPlacement = require(Foundation.Enums.InputPlacement)
local useInputGroupDefaults = require(Components.InternalInputGroup.useInputGroupDefaults)
local u55 = {
    Selectable = true,
    testId = "--foundation-checkbox",
    size = InputSize.Medium,
    placement = InputPlacement.Start,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 58
        -- upvalues: useInputGroupDefaults (val), u55 (val), useTokens (val), useCheckboxVariants (val)
        -- upvalues: useUncontrolledState (val), React (val), InternalInput (val), withCommonProps (val)
        -- upvalues: Constants (val), Text (val), BuilderIcons (val)
        local Minus, createElement_2, v1
        local v2 = useInputGroupDefaults(a1, u55)
        local v3 = useCheckboxVariants(useTokens(), v2.size)
        local v4, v5 = useUncontrolledState(v2.isChecked, v2.onActivated)
        local v6 = v2.isIndeterminate or false
        local createElement = React.createElement
        local v7 = {
            isChecked = v4,
            isIndeterminate = v6,
            isDisabled = v2.isDisabled,
            onActivated = v5,
            label = {
                text = v2.label,
                position = Constants.INPUT_PLACEMENT_TO_LABEL_ALIGNMENT[v2.placement],
                hint = v2.hint,
            },
            customVariantProps = v3.input,
            size = v2.size,
            Selectable = v2.Selectable,
            NextSelectionUp = v2.NextSelectionUp,
            NextSelectionDown = v2.NextSelectionDown,
            NextSelectionLeft = v2.NextSelectionLeft,
            NextSelectionRight = v2.NextSelectionRight,
            ref = a2,
        }
        local v8 = withCommonProps(v2, v7)
        local v9 = {}

        if v4 then
            createElement_2 = React.createElement
            v1 = {TextScaled = true}
            Minus = if not v6 then BuilderIcons.Icon.Check else BuilderIcons.Icon.Minus
            v1.Text = Minus
            v1.fontStyle = {Font = BuilderIcons.Font[BuilderIcons.IconVariant.Filled]}
            v1.tag = v3.checkmark.tag
            v1.testId = ("%*--checkmark"):format(v2.testId)
            v7 = createElement_2(Text, v1)
        elseif not v6 then
            v7 = nil
        else
            createElement_2 = React.createElement
            v1 = {TextScaled = true}
            Minus = if not v6 then BuilderIcons.Icon.Check else BuilderIcons.Icon.Minus
            v1.Text = Minus
            v1.fontStyle = {Font = BuilderIcons.Font[BuilderIcons.IconVariant.Filled]}
            v1.tag = v3.checkmark.tag
            v1.testId = ("%*--checkmark"):format(v2.testId)
            v7 = createElement_2(Text, v1)
        end

        v9.Checkmark = v7

        return createElement(InternalInput, v8, v9)
    end)
)