-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Chip.Chip
-- Decompile time: 6.54 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local IconVariant = (require(Parent.BuilderIcons)).IconVariant
local Constants = require(Foundation.Constants)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local Accessory = require(script.Parent.Accessory)
local IconPosition = require(Foundation.Enums.IconPosition)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local StateLayerMode = require(Foundation.Enums.StateLayerMode)

require(Foundation.Enums.CursorType)

local ChipSize = require(Foundation.Enums.ChipSize)
local ChipVariant = require(Foundation.Enums.ChipVariant)
local useChipVariants = require(script.Parent.useChipVariants)
local u80 = {
    isChecked = false,
    Selectable = true,
    isDisabled = false,
    testId = "--foundation-chip",
    size = ChipSize.Medium,
    variant = ChipVariant.Standard,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 78
        -- upvalues: withDefaults (val), u80 (val), useTokens (val), React (val), IconPosition (val), IconVariant (val)
        -- upvalues: useChipVariants (val), ColorNamespace (val), View (val), withCommonProps (val)
        -- upvalues: StateLayerMode (val), Constants (val), PresentationContext (val), Accessory (val), Text (val)
        local u5 = withDefaults(a1, u80)
        local v1 = useTokens()
        local useMemo = React.useMemo
        local v2 = {u5.leading, u5.icon, u5.trailing}
        local v3, v4 = useMemo(
            function() -- Line: 82; upvalues: u5 (val), IconPosition (upval), IconVariant (upval)
                local leading = u5.leading
                local trailing = u5.trailing

                if u5.icon ~= nil then
                    if typeof(u5.icon) ~= "string" then
                        local v1 = {iconName = u5.icon.name}

                        if u5.icon.position ~= IconPosition.Left then
                            trailing = v1
                        else
                            leading = v1
                        end
                    else
                        leading = {iconName = u5.icon}
                    end
                end

                if typeof(leading) == "table" and leading.isCircular then
                    leading.iconVariant = IconVariant.Filled
                end

                if typeof(trailing) == "table" and trailing.isCircular then
                    trailing.iconVariant = IconVariant.Filled
                end

                return leading, trailing
            end,
            v2
        )
        v2 = false

        if u5.text ~= nil then
            v2 = u5.text ~= ""
        end

        local v5 = not v2 and v3 == nil ~= (v4 == nil)
        local size = u5.size
        local variant = u5.variant
        local isChecked = u5.isChecked
        local v6 = v4 ~= nil
        local v7 = useChipVariants(v1, size, variant, isChecked, v3 ~= nil, v6)
        local v8 = math.floor(v1.Stroke.Thicker)

        return React.createElement(
            View,
            withCommonProps(
                u5,
                {
                    isDisabled = u5.isDisabled,
                    selection = {
                        Selectable = if not u5.isDisabled then u5.Selectable else false,
                        NextSelectionUp = u5.NextSelectionUp,
                        NextSelectionDown = u5.NextSelectionDown,
                        NextSelectionLeft = u5.NextSelectionLeft,
                        NextSelectionRight = u5.NextSelectionRight,
                    },
                    onActivated = u5.onActivated,
                    stateLayer = if not u5.isChecked then nil else {mode = StateLayerMode.Inverse},
                    backgroundStyle = v7.chip.backgroundStyle,
                    padding = v7.chip.padding,
                    cursor = {
                        radius = UDim.new(0, v1.Radius.Circle),
                        offset = v8 * 2,
                        borderWidth = v8,
                    },
                    tag = v7.chip.tag,
                    ref = a2,
                    GroupTransparency = if not u5.isDisabled then 0 else Constants.DISABLED_TRANSPARENCY,
                }
            ),
            React.createElement(
                PresentationContext.Provider,
                {
                    value = React.useMemo(
                        function() -- Line: 120; upvalues: u5 (val), ColorNamespace (upval)
                            local v1 = {isIconSize = true}
                            local Inverse = if not u5.isChecked then
                                ColorNamespace.Color
                            else
                                ColorNamespace.Inverse
                            v1.colorNamespace = Inverse

                            return v1
                        end,
                        {u5.isChecked}
                    ),
                },
                {
                    Leading = if not v3 then
                        nil
                    else
                        React.createElement(
                            Accessory,
                            {
                                isLeading = true,
                                config = v3,
                                size = u5.size,
                                chipBackgroundStyle = v7.chip.backgroundStyle,
                                contentStyle = v7.text.contentStyle,
                                isDisabled = u5.isDisabled,
                                isIconOnly = v5,
                                testId = ("%*--leading-accessory"):format(u5.testId),
                            }
                        ),
                    Text = if not v2 then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                Text = u5.text,
                                textStyle = v7.text.contentStyle,
                                tag = v7.text.tag,
                                padding = v7.text.padding,
                                testId = ("%*--text"):format(u5.testId),
                            }
                        ),
                    Trailing = if not v4 then
                        nil
                    else
                        React.createElement(
                            Accessory,
                            {
                                isLeading = false,
                                config = v4,
                                size = u5.size,
                                chipBackgroundStyle = v7.chip.backgroundStyle,
                                contentStyle = v7.text.contentStyle,
                                isDisabled = u5.isDisabled,
                                isIconOnly = v5,
                                testId = ("%*--trailing-accessory"):format(u5.testId),
                            }
                        ),
                }
            )
        )
    end)
)