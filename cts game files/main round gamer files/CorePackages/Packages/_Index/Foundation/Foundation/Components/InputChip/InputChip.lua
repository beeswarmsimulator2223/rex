-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputChip.InputChip
-- Decompile time: 4.60 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local Flags = require(Foundation.Utility.Flags)
local InputSize = require(Foundation.Enums.InputSize)
local Constants = require(Foundation.Constants)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useInputChipVariants = require(script.Parent.useInputChipVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u70 = {isDisabled = false, testId = "--foundation-input-chip", size = InputSize.Medium}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 40
        -- upvalues: withDefaults (val), u70 (val), useTokens (val), useInputChipVariants (val), React (val), View (val)
        -- upvalues: withCommonProps (val), Constants (val), Text (val), Flags (val), ActionAffordance (val)
        -- upvalues: ActionAffordanceAction (val), InputSize (val), ActionAffordanceVariant (val), CloseAffordance (val)
        -- upvalues: CloseAffordanceVariant (val)
        local v1 = withDefaults(a1, u70)
        local v2 = useInputChipVariants(useTokens(), v1.size)
        local createElement = React.createElement
        local v3 = withCommonProps(
            v1,
            {
                tag = v2.container.tag,
                GroupTransparency = if not v1.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                ref = a2,
            }
        )
        local v4 = {
            Text = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    Text = v1.text,
                    textStyle = v2.text.contentStyle,
                    tag = v2.text.tag,
                    padding = v2.text.padding,
                    testId = ("%*--text"):format(v1.testId),
                }
            ),
        }
        local createElement_3 = React.createElement
        local v5 = {LayoutOrder = 2, tag = v2.close.tag, padding = v2.close.padding}
        v5.testId = ("%*--close-container"):format(v1.testId)
        local v6 = {}
        local v7 = if not Flags.FoundationDeprecateCloseAffordance then
            React.createElement(
                CloseAffordance,
                {
                    hasPadding = false,
                    LayoutOrder = 1,
                    onActivated = if not v1.isDisabled then v1.onClose else nil,
                    size = InputSize.XSmall,
                    variant = CloseAffordanceVariant.Utility,
                    Selectable = if not v1.isDisabled then nil else false,
                    testId = ("%*--close"):format(v1.testId),
                }
            )
        else
            React.createElement(
                ActionAffordance,
                {
                    LayoutOrder = 1,
                    onActivated = if not v1.isDisabled then v1.onClose else nil,
                    action = ActionAffordanceAction.Dismiss,
                    size = InputSize.XSmall,
                    variant = ActionAffordanceVariant.UtilityCompact,
                    Selectable = if not v1.isDisabled then nil else false,
                    testId = ("%*--close"):format(v1.testId),
                }
            )
        v6.CloseAffordance = v7
        v4.Close = createElement_3(View, v5, v6)

        return createElement(View, v3, v4)
    end)
)