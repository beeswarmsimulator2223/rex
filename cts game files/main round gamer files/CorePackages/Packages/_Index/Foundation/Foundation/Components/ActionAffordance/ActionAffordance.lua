-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ActionAffordance.ActionAffordance
-- Decompile time: 4.78 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Icon = require(Foundation.Components.Icon)
local React = require(Parent.React)
local InputSize = require(Foundation.Enums.InputSize)
local Icon_2 = BuilderIcons.Icon
local IconVariant = BuilderIcons.IconVariant
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local Constants = require(Foundation.Constants)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useActionAffordanceVariants = require(script.Parent.useActionAffordanceVariants)
local u65 = {
    isDisabled = false,
    isCircular = false,
    testId = "--foundation-action-affordance",
    size = InputSize.Medium,
    variant = ActionAffordanceVariant.OverMedia,
    action = ActionAffordanceAction.Dismiss,
}
local u69 = {}
u69[ActionAffordanceAction.Dismiss] = Icon_2.X
u69[ActionAffordanceAction.Overflow] = Icon_2.ThreeDotsHorizontal

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 57
        -- upvalues: withDefaults (val), u65 (val), useTokens (val), usePresentationContext (val)
        -- upvalues: useActionAffordanceVariants (val), React (val), View (val), withCommonProps (val), Constants (val)
        -- upvalues: Icon (val), u69 (val), IconVariant (val)
        local v1 = withDefaults(a1, u65)
        local u7 = useTokens()
        local v2 = useActionAffordanceVariants(u7, v1.size, v1.variant, (usePresentationContext()).colorNamespace, v1.isCircular)
        local u21 = UDim.new(0, v2.container.radius)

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
                    cornerRadius = u21,
                    stateLayer = v2.container.stateLayer,
                    cursor = React.useMemo(
                        function() -- Line: 71; upvalues: u21 (val), u7 (val)
                            return {
                                radius = u21,
                                offset = u7.Size.Size_150,
                                borderWidth = u7.Stroke.Thicker,
                            }
                        end,
                        {u7, u21}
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
                        name = u69[v1.action],
                        variant = IconVariant.Regular,
                        size = v2.content.iconSize,
                        style = v2.content.style,
                        testId = ("%*--icon"):format(v1.testId),
                    }
                ),
            }
        )
    end)
)