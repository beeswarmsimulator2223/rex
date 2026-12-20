-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.TextArea.ChatTextArea
-- Decompile time: 8.18 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local React = require(Parent.React)
local Components = Foundation.Components
local InputField = require(Components.InputField)

require(Foundation.Components.Types)

local ChatInternalTextInput = require(script.Parent.ChatInternalTextInput)
local useTextInputVariants = require(Components.TextInput.useTextInputVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u47 = {
    maxLines = 5,
    testId = "--build-experience-chat-text-area",
    size = (require(Foundation.Enums.InputSize)).Large,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 38
        -- upvalues: withDefaults (val), u47 (val), useTokens (val), useTextInputVariants (val), React (val)
        -- upvalues: InputField (val), withCommonProps (val), ChatInternalTextInput (val)
        local u5 = withDefaults(a1, u47)
        local u7 = useTokens()
        local u12 = useTextInputVariants(u7, u5.size, u5.variant)
        local createElement = React.createElement
        local v1 = {
            width = if not u5.width then nil else u5.width,
            label = u5.label,
            hint = u5.hint,
            hasError = u5.hasError,
        }
        v1.isDisabled = if u5.leadingElement ~= nil then
            false
        else
            if u5.trailingElement == nil then u5.isDisabled else false
        v1.isRequired = u5.isRequired

        function v1.input(a1)
            -- Line: 55
            -- upvalues: React (upval), ChatInternalTextInput (upval), u5 (val), u7 (val), u12 (val)
            local createElement = React.createElement
            local v1 = ChatInternalTextInput
            local v2 = {
                alwaysMultiLine = true,
                manualFocusRelease = true,
                textPaddingOnParent = true,
                LayoutOrder = 2,
                size = u5.size,
                variant = u5.variant,
                maxLines = u5.maxLines,
                trailingAlignBottom = u5.trailingElement ~= nil,
                composerDebug = u5.composerDebug,
                focusBehavior = u5.focusBehavior,
                onFocus = u5.onFocusGained,
                onFocusLost = u5.onFocusLost,
                onReturnPressed = u5.onReturnPressed,
                onChanged = u5.onChanged,
                text = u5.text,
                hasError = u5.hasError,
                isDisabled = u5.isDisabled,
                hasClearButton = u5.hasClearButton,
                placeholder = u5.placeholder,
            }
            local v3 = {}
            local v4 = if not u5.leadingElement then
                UDim.new(0, u7.Padding.Large)
            else
                UDim.new(0, u7.Padding.XSmall)
            v3.left = v4
            local horizontalPadding = if not u5.trailingElement then
                u12.container.horizontalPadding
            else
                UDim.new(0, u7.Padding.XSmall)
            v3.right = horizontalPadding
            v2.horizontalPadding = v3
            v2.leadingElement = u5.leadingElement
            v2.trailingElement = u5.trailingElement
            v2.ref = a1
            v2.testId = ("%*--input"):format(u5.testId)

            return createElement(v1, v2)
        end

        v1.textBoxRef = u5.textBoxRef
        v1.ref = a2

        return createElement(InputField, withCommonProps(u5, v1))
    end)
)