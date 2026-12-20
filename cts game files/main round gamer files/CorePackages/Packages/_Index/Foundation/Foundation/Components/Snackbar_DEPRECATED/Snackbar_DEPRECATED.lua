-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Snackbar_DEPRECATED.Snackbar_DEPRECATED
-- Decompile time: 6.79 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local IconVariant = BuilderIcons.IconVariant
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local Flags = require(Foundation.Utility.Flags)
local Icon = require(Foundation.Components.Icon)
local InputSize = require(Foundation.Enums.InputSize)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
local StateLayerMode = require(Foundation.Enums.StateLayerMode)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u90 = {testId = "--foundation-snackbar"}
local u91 = {colorNamespace = ColorNamespace.Inverse}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 66
        -- upvalues: withDefaults (val), u90 (val), useTokens (val), useScaledValue (val), IconVariant (val)
        -- upvalues: React (val), View (val), withCommonProps (val), PresentationContext (val), u91 (val), Icon (val)
        -- upvalues: Dash (val), Text (val), StateLayerMode (val), Flags (val), ActionAffordance (val)
        -- upvalues: ActionAffordanceAction (val), InputSize (val), ActionAffordanceVariant (val), CloseAffordance (val)
        -- upvalues: CloseAffordanceVariant (val)
        local v1
        local v2 = withDefaults(a1, u90)
        local v3 = useTokens()
        local icon = v2.icon and v2.icon ~= ""
        local v4 = false

        if v2.action ~= nil then
            v4 = v2.action.text ~= ""
        end

        local v5 = v4 or v2.onClose ~= nil
        local v6 = icon or v5
        local v7 = useScaledValue(371)
        local v8 = useScaledValue(if not icon then 272 else 304)
        local icon_3 = if typeof(v2.icon) ~= "string" then
            v2.icon
        else
            {name = v2.icon, variant = IconVariant.Regular}
        local v9 = v3.Typography.CaptionLarge.FontSize
            * v3.Typography.CaptionLarge.LineHeight
            * 2
        local action = v2.action
        local createElement = React.createElement
        local v10 = {}
        local v11 = if not v5 then UDim2.fromOffset(0, 0) else UDim2.fromOffset(v7, 0)
        v10.Size = v11
        v10.sizeConstraint = if not v5 then
            {MinSize = Vector2.new(0, 0), MaxSize = Vector2.new(v8, (1 / 0))}
        else
            nil
        v10.tag = {
            ["row align-y-center gap-large padding-y-xsmall radius-medium bg-system-contrast"] = true,
            ["padding-left-large"] = not v6,
            ["padding-left-medium"] = v6,
            ["auto-xy padding-right-large"] = not v5,
            ["auto-y padding-right-small"] = v5,
        }
        v10.ref = a2
        local v12 = withCommonProps(v2, v10)
        local createElement_2 = React.createElement
        local Provider = PresentationContext.Provider
        local v13 = {
            Content = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "row align-y-center fill gap-small auto-xy padding-y-small",
                    testId = ("%*--content"):format(v2.testId),
                },
                {
                    Icon = if not icon then
                        nil
                    else
                        React.createElement(
                            Icon,
                            Dash.join(
                                icon_3,
                                {
                                    LayoutOrder = 1,
                                    style = v3.Inverse.Content.Emphasis,
                                    testId = ("%*--icon"):format(v2.testId),
                                }
                            )
                        ),
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "fill auto-xy text-caption-large text-wrap text-align-x-left text-truncate-split content-inverse-emphasis",
                            Text = v2.title,
                            sizeConstraint = {
                                MinSize = Vector2.new(0, 0),
                                MaxSize = Vector2.new((1 / 0), v9),
                            },
                            testId = ("%*--title"):format(v2.testId),
                        }
                    ),
                }
            ),
        }

        if not v5 then
            v1 = nil
        else
            v1 = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "row align-y-center gap-xsmall auto-xy",
                    testId = ("%*--buttons"):format(v2.testId),
                },
                {
                    Action = if not v4 then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "auto-xy padding-small text-label-medium radius-medium content-inverse-link",
                                onActivated = action.onActivated,
                                stateLayer = {mode = StateLayerMode.Inverse},
                                Text = action.text,
                                testId = ("%*--action"):format(v2.testId),
                            }
                        ),
                    CloseAffordance = if v2.onClose == nil then
                        nil
                    else
                        if not Flags.FoundationDeprecateCloseAffordance then
                            React.createElement(
                                CloseAffordance,
                                {
                                    LayoutOrder = 2,
                                    onActivated = v2.onClose,
                                    size = InputSize.Small,
                                    variant = CloseAffordanceVariant.Utility,
                                    testId = ("%*--close-affordance"):format(v2.testId),
                                }
                            )
                        else
                            React.createElement(
                                ActionAffordance,
                                {
                                    LayoutOrder = 2,
                                    onActivated = v2.onClose,
                                    action = ActionAffordanceAction.Dismiss,
                                    size = InputSize.Small,
                                    variant = ActionAffordanceVariant.Utility,
                                    testId = ("%*--close-affordance"):format(v2.testId),
                                }
                            ),
                }
            )
        end

        v13.Buttons = v1

        return createElement(
            View,
            v12,
            createElement_2(
                Provider,
                {value = u91},
                v13
            )
        )
    end)
)