-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.FeedbackAlert.FeedbackAlert
-- Decompile time: 7.78 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local AlertActions = require(Foundation.Components.AlertActions)
local AlertConstants = require(Foundation.Components.AlertActions.AlertConstants)

require(Foundation.Enums.AlertSeverity)

local BuilderIcons = require(Parent.BuilderIcons)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local ControlState = require(Foundation.Enums.ControlState)
local Flags = require(Foundation.Utility.Flags)
local Icon = require(Foundation.Components.Icon)
local IconSize = require(Foundation.Enums.IconSize)
local InputSize = require(Foundation.Enums.InputSize)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local escapeRichText = require(Foundation.Utility.escapeRichText)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local IconVariant = BuilderIcons.IconVariant
local useFeedbackAlertVariants = require(script.Parent.useFeedbackAlertVariants)
local u107 = {testId = "--foundation-feedback-alert"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 63
        -- upvalues: withDefaults (val), u107 (val), useTokens (val), useFeedbackAlertVariants (val), ReactUtils (val)
        -- upvalues: escapeRichText (val), React (val), ControlState (val), View (val), withCommonProps (val)
        -- upvalues: Icon (val), AlertConstants (val), IconSize (val), IconVariant (val), Text (val)
        -- upvalues: StateLayerAffordance (val), Flags (val), ActionAffordance (val), ActionAffordanceAction (val)
        -- upvalues: InputSize (val), ActionAffordanceVariant (val), CloseAffordance (val), CloseAffordanceVariant (val)
        -- upvalues: AlertActions (val)
        local v1 = withDefaults(a1, u107)
        local v2 = useFeedbackAlertVariants(useTokens(), v1.severity)
        local v3 = ReactUtils.useComposedRef(a2)
        local v4 = if not v1.link then nil else escapeRichText(v1.link.text)
        local v5, u26 = React.useState(false)
        local v6 = React.useCallback(
            function(a1) -- Line: 73; upvalues: u26 (val), ControlState (upval)
                u26(a1 == ControlState.Hover)
            end,
            {}
        )
        local createElement = React.createElement
        local v7 = withCommonProps(
            v1,
            {
                tag = v2.container.tag,
                stroke = v2.stroke,
                backgroundStyle = v2.backgroundStyle,
                ref = v3,
            }
        )
        local v8 = {}
        local createElement_2 = React.createElement
        local v9 = {LayoutOrder = 1, tag = v2.headerRow.tag}
        v9.testId = ("%*--header"):format(v1.testId)
        local v10 = {
            Icon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = AlertConstants.SEVERITY_TO_ICON[v1.severity],
                    size = IconSize.Large,
                    variant = IconVariant.Filled,
                    style = v2.icon.style,
                    testId = ("%*--icon"):format(v1.testId),
                }
            ),
        }
        local createElement_4 = React.createElement
        local v11 = {
            LayoutOrder = 2,
            tag = "row align-y-center fill gap-xsmall auto-y",
            testId = ("%*--content"):format(v1.testId),
        }
        local v12 = {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    Text = v1.title,
                    tag = v2.title.tag,
                    testId = ("%*--title"):format(v1.testId),
                }
            ),
        }
        v12.Subtitle = if not v1.subtitle then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = v1.subtitle,
                    tag = v2.subtitle.tag,
                    testId = ("%*--subtitle"):format(v1.testId),
                }
            )
        v12.Separator = if not v1.link then
            nil
        else
            React.createElement(
                Text,
                {
                    Text = "·",
                    tag = "auto-xy text-body-medium content-default",
                    LayoutOrder = 3,
                    testId = ("%*--separator"):format(v1.testId),
                }
            )
        v12.Link = if not v1.link then
            nil
        else
            React.createElement(
                Text,
                {
                    RichText = true,
                    LayoutOrder = 4,
                    Text = if not v5 then v4 else ("<u>%*</u>"):format(v4),
                    tag = v2.link.tag,
                    stateLayer = {affordance = StateLayerAffordance.None},
                    onStateChanged = v6,
                    onActivated = v1.link.onActivated,
                    testId = ("%*--link"):format(v1.testId),
                }
            )
        v10.Content = createElement_4(View, v11, v12)
        v10.Close = if v1.onClose == nil then
            nil
        else
            if not Flags.FoundationDeprecateCloseAffordance then
                React.createElement(
                    CloseAffordance,
                    {
                        LayoutOrder = 3,
                        onActivated = v1.onClose,
                        size = InputSize.XSmall,
                        variant = CloseAffordanceVariant.Utility,
                        testId = ("%*--close"):format(v1.testId),
                    }
                )
            else
                React.createElement(
                    ActionAffordance,
                    {
                        LayoutOrder = 3,
                        onActivated = v1.onClose,
                        action = ActionAffordanceAction.Dismiss,
                        size = InputSize.XSmall,
                        variant = ActionAffordanceVariant.Utility,
                        testId = ("%*--close"):format(v1.testId),
                    }
                )
        v8.HeaderRow = createElement_2(View, v9, v10)
        v8.Description = if not v1.description then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = v1.description,
                    tag = v2.description.tag,
                    testId = ("%*--description"):format(v1.testId),
                }
            )
        v8.Actions = React.createElement(
            AlertActions,
            {
                LayoutOrder = 3,
                actions = v1.actions,
                testId = ("%*--actions"):format(v1.testId),
            }
        )

        return createElement(View, v7, v8)
    end)
)