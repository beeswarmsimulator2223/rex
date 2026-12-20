-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.Composer.Composer
-- Decompile time: 6.74 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local React = require(Parent.React)
local Components = Foundation.Components
local InputField = require(Components.InputField)

require(Foundation.Components.Types)

local ComposerTextInput = require(script.Parent.ComposerTextInput)
local AppBlox = script:FindFirstAncestor("AppBlox")
local FFlagComposerHeader = require(AppBlox.Parent.SharedFlags).FFlagComposerHeader
local useTextInputVariants = require(Components.TextInput.useTextInputVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u57 = {
    minLines = 1,
    maxLines = 5,
    testId = "--app-blox-composer",
    size = (require(Foundation.Enums.InputSize)).Large,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 46
        -- upvalues: withDefaults (val), u57 (val), useTokens (val), useTextInputVariants (val)
        -- upvalues: FFlagComposerHeader (val), React (val), InputField (val), withCommonProps (val)
        -- upvalues: ComposerTextInput (val)
        local u5 = withDefaults(a1, u57)
        local u7 = useTokens()
        local u12 = useTextInputVariants(u7, u5.size, u5.variant)

        return React.createElement(
            InputField,
            withCommonProps(
                u5,
                {
                    width = if not u5.width then nil else u5.width,
                    label = u5.label,
                    hint = u5.hint,
                    hasError = u5.hasError,
                    isDisabled = if u5.leadingElement ~= nil then
                        false
                    else
                        if u5.trailingElement ~= nil then
                            false
                        else
                            if u5.footerElement ~= nil then
                                false
                            else
                                if not FFlagComposerHeader then
                                    u5.isDisabled
                                else
                                    if u5.headerElement == nil then u5.isDisabled else false,
                    isRequired = u5.isRequired,
                    input = function(a1)
                        -- Line: 67
                        -- upvalues: React (upval), ComposerTextInput (upval), u5 (val), u7 (val), u12 (val)
                        -- upvalues: FFlagComposerHeader (upval)
                        local createElement = React.createElement
                        local v1 = ComposerTextInput
                        local v2 = {
                            alwaysMultiLine = true,
                            manualFocusRelease = true,
                            textPaddingOnParent = true,
                            LayoutOrder = 2,
                            size = u5.size,
                            variant = u5.variant,
                            minLines = u5.minLines,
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
                        v2.footerElement = u5.footerElement
                        v2.headerElement = if not FFlagComposerHeader then nil else u5.headerElement
                        v2.ref = a1
                        v2.testId = ("%*--input"):format(u5.testId)

                        return createElement(v1, v2)
                    end,
                    textBoxRef = u5.textBoxRef,
                    ref = a2,
                }
            )
        )
    end)
)