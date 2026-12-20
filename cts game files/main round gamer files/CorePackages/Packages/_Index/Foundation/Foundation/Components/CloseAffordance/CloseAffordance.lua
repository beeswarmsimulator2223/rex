-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.CloseAffordance.CloseAffordance
-- Decompile time: 5.04 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Icon = require(Foundation.Components.Icon)
local React = require(Parent.React)
local InputSize = require(Foundation.Enums.InputSize)
local IconVariant = BuilderIcons.IconVariant

require(Foundation.Enums.IconSize)

local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
require(Foundation.Enums.Radius)

local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local Constants = require(Foundation.Constants)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useCloseAffordanceVariants = require(script.Parent.useCloseAffordanceVariants)
local u68 = {
    isDisabled = false,
    isCircular = false,
    hasPadding = true,
    testId = "--foundation-close-affordance",
    size = InputSize.Medium,
    variant = CloseAffordanceVariant.OverMedia,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 53
        -- upvalues: withDefaults (val), u68 (val), useTokens (val), usePresentationContext (val)
        -- upvalues: useCloseAffordanceVariants (val), React (val), View (val), withCommonProps (val), Constants (val)
        -- upvalues: Icon (val), BuilderIcons (val), IconVariant (val)
        local v1 = withDefaults(a1, u68)
        local u7 = useTokens()
        local v2 = useCloseAffordanceVariants(u7, v1.size, v1.variant, (usePresentationContext()).colorNamespace, v1.hasPadding, v1.isCircular)
        local u22 = UDim.new(0, v2.container.radius)

        return React.createElement(
            View,
            withCommonProps(
                v1,
                {
                    Size = v2.container.size,
                    onActivated = v1.onActivated,
                    selection = {
                        Selectable = if not v1.isDisabled then v1.Selectable else false,
                        NextSelectionUp = v1.NextSelectionUp,
                        NextSelectionDown = v1.NextSelectionDown,
                        NextSelectionLeft = v1.NextSelectionLeft,
                        NextSelectionRight = v1.NextSelectionRight,
                    },
                    isDisabled = v1.isDisabled,
                    padding = v2.container.padding,
                    cornerRadius = u22,
                    stateLayer = v2.container.stateLayer,
                    cursor = React.useMemo(
                        function() -- Line: 68; upvalues: u22 (val), u7 (val)
                            return {
                                radius = u22,
                                offset = u7.Size.Size_150,
                                borderWidth = u7.Stroke.Thicker,
                            }
                        end,
                        {u7, u22}
                    ),
                    tag = v2.container.tag,
                    GroupTransparency = if not v1.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                    ref = a2,
                }
            ),
            {
                Icon = React.createElement(
                    Icon,
                    {
                        name = BuilderIcons.Icon.X,
                        variant = IconVariant.Regular,
                        size = v2.content.iconSize,
                        style = v2.content.style,
                    }
                ),
            }
        )
    end)
)