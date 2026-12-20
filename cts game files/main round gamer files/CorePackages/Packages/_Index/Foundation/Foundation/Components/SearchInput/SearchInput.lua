-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.SearchInput.SearchInput
-- Decompile time: 4.90 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Components = Foundation.Components
local Icon = require(Components.Icon)
local InternalTextInput = require(Components.InternalTextInput)

require(Components.Types)

local View = require(Components.View)
local Constants = require(Foundation.Constants)
local Translator = require(Foundation.Utility.Localization.Translator)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTextInputVariants = require(Foundation.Components.TextInput.useTextInputVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local InputSize = require(Foundation.Enums.InputSize)
local InputVariant = require(Foundation.Enums.InputVariant)
local Radius = require(Foundation.Enums.Radius)
local SearchInputShape = require(Foundation.Enums.SearchInputShape)
local u71 = {}
u71[SearchInputShape.Pill] = Radius.Circle
u71[SearchInputShape.Box] = Radius.None
local u76 = {
    hasClearButton = true,
    testId = "--foundation-search-input",
    size = InputSize.Medium,
    variant = InputVariant.Standard,
    shape = SearchInputShape.Pill,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 75
        -- upvalues: withDefaults (val), u76 (val), useTokens (val), useTextInputVariants (val), useScaledValue (val)
        -- upvalues: Constants (val), React (val), View (val), withCommonProps (val), InternalTextInput (val), u71 (val)
        -- upvalues: Translator (val), Icon (val), BuilderIcons (val)
        local v1 = withDefaults(a1, u76)
        local u7 = useTokens()
        local u12 = useTextInputVariants(u7, v1.size, v1.variant)
        local v2 = useScaledValue(Constants.DEFAULT_INPUT_FIELD_WIDTH_PIXELS)
        local useMemo = React.useMemo
        local v3 = {u12.container.minHeight, u7.Stroke.Standard}
        local v4 = useMemo(
            function() -- Line: 83; upvalues: u12 (val), u7 (val)
                return UDim2.fromOffset(0, (u12.container.minHeight - u7.Stroke.Standard) / 2)
            end,
            v3
        )
        local createElement = React.createElement
        local v5 = {tag = "auto-y"}
        local v6 = if not v1.width then
            UDim2.new(UDim.new(0, v2), UDim.new(0, 0))
        else
            UDim2.new(v1.width, UDim.new(0, 0))
        v5.Size = v6
        local v7 = withCommonProps(v1, v5)
        local v8 = {}
        local createElement_2 = React.createElement
        local v9 = {
            ref = a2,
            hasError = v1.hasError,
            isDisabled = v1.isDisabled,
            hasClearButton = v1.hasClearButton,
            text = v1.text,
            size = v1.size,
            radius = u71[v1.shape],
            variant = v1.variant,
            horizontalPadding = {
                left = u12.container.horizontalPadding,
                right = u12.container.horizontalPadding,
            },
            onChanged = v1.onChanged,
            onFocus = v1.onFocusGained,
            onFocusLost = v1.onFocusLost,
        }
        local placeholder = if not v1.placeholder then
            Translator:FormatByKey("CommonUI.Controls.Action.Search")
        else
            v1.placeholder
        v9.placeholder = placeholder
        v9.leadingElement = React.createElement(
            View,
            {tag = "anchor-center-left auto-xy", Position = v4},
            {
                Icon = React.createElement(
                    Icon,
                    {
                        name = BuilderIcons.Icon.MagnifyingGlass,
                        size = v1.size,
                        testId = ("%*--search-icon"):format(v1.testId),
                    }
                ),
            }
        )
        v9.testId = ("%*--input"):format(v1.testId)
        v8.Input = createElement_2(InternalTextInput, v9)

        return createElement(View, v7, v8)
    end)
)