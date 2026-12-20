-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.SystemBanner.SystemBanner
-- Decompile time: 9.83 ms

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

local AlertVariant = require(Foundation.Enums.AlertVariant)
local Breakpoint = require(Foundation.Enums.Breakpoint)
local BuilderIcons = require(Parent.BuilderIcons)

require(Foundation.Enums.ButtonVariant)

local CloseAffordance = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local Flags = require(Foundation.Utility.Flags)
local Icon = require(Foundation.Components.Icon)
local IconSize = require(Foundation.Enums.IconSize)
local IconVariant = BuilderIcons.IconVariant
local InputSize = require(Foundation.Enums.InputSize)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useBreakpoint = require(Foundation.Providers.Responsive.Hooks.useBreakpoint)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useSystemBannerVariants = require(script.Parent.useSystemBannerVariants)
local SEVERITY_TO_ICON = AlertConstants.SEVERITY_TO_ICON
local u119 = {testId = "--foundation-system-banner", variant = AlertVariant.Standard}
local u121 = {}
u121[AlertVariant.System] = AlertVariant.Standard
u121[AlertVariant.Feedback] = AlertVariant.Standard

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 72
        -- upvalues: withDefaults (val), u119 (val), useTokens (val), u121 (val), useSystemBannerVariants (val)
        -- upvalues: React (val), ReactUtils (val), useBreakpoint (val), Breakpoint (val), AlertActions (val)
        -- upvalues: View (val), withCommonProps (val), PresentationContext (val), Icon (val), SEVERITY_TO_ICON (val)
        -- upvalues: IconSize (val), IconVariant (val), Text (val), Flags (val), ActionAffordance (val)
        -- upvalues: ActionAffordanceAction (val), InputSize (val), ActionAffordanceVariant (val), CloseAffordance (val)
        -- upvalues: CloseAffordanceVariant (val)
        local u5 = withDefaults(a1, u119)
        local u7 = useTokens()
        local u19 = useSystemBannerVariants(u7, u121[u5.variant] or u5.variant, u5.severity)
        local v1, v2 = React.useState(nil)
        local v3 = ReactUtils.useComposedRef(a2, v2)
        local u37 = useBreakpoint(v1) == Breakpoint.XSmall
        local useMemo = React.useMemo
        local v4 = {u5.actions, u5.testId, u37, u7.Gap.Small}
        local v5 = useMemo(
            function() -- Line: 85; upvalues: React (upval), AlertActions (upval), u5 (val), u37 (val), u7 (val)
                return (React.createElement(
                    AlertActions,
                    {
                        LayoutOrder = 3,
                        actions = u5.actions,
                        testId = ("%*--actions"):format(u5.testId),
                        tag = {
                            ["row gap-small auto-xy"] = true,
                            ["align-x-left"] = u37,
                            ["align-x-right"] = not u37,
                        },
                        padding = if not u37 then nil else {top = UDim.new(0, u7.Gap.Small)},
                    }
                ))
            end,
            v4
        )
        local useMemo_2 = React.useMemo
        local v6 = {u19.container.colorNamespace}
        local v7 = useMemo_2(
            function() -- Line: 99; upvalues: u19 (val)
                return {colorNamespace = u19.container.colorNamespace}
            end,
            v6
        )
        local createElement = React.createElement
        local v8 = {}
        local v9 = {[u19.container.tag] = true}
        local v10 = true

        if u5.title ~= "" then
            v10 = u5.description == nil
        end

        v9["align-y-center"] = v10
        v10 = false

        if u5.title ~= "" then
            v10 = u5.description ~= nil
        end

        v9["align-y-top"] = v10
        v8.tag = v9
        v8.ref = v3

        return createElement(
            View,
            withCommonProps(u5, v8),
            React.createElement(
                PresentationContext.Provider,
                {value = v7},
                {
                    Icon = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            name = SEVERITY_TO_ICON[u5.severity],
                            size = IconSize.Large,
                            variant = IconVariant.Filled,
                            style = u19.icon.style,
                            testId = ("%*--icon"):format(u5.testId),
                        }
                    ),
                    Content = React.createElement(
                        View,
                        {
                            LayoutOrder = 2,
                            tag = {["fill auto-xy"] = true, col = u37, row = not u37},
                            testId = ("%*--content"):format(u5.testId),
                        },
                        {
                            Text = React.createElement(
                                View,
                                {LayoutOrder = 2, tag = "col auto-xy"},
                                {
                                    Title = if u5.title == "" then
                                        nil
                                    else
                                        React.createElement(
                                            Text,
                                            {
                                                LayoutOrder = 1,
                                                Text = u5.title,
                                                textStyle = u19.title.style,
                                                tag = u19.title.tag,
                                                testId = ("%*--title"):format(u5.testId),
                                            }
                                        ),
                                    Description = if not u5.description then
                                        nil
                                    else
                                        React.createElement(
                                            Text,
                                            {
                                                LayoutOrder = 2,
                                                Text = u5.description,
                                                textStyle = u19.description.style,
                                                tag = u19.description.tag,
                                                testId = ("%*--description"):format(u5.testId),
                                            }
                                        ),
                                    Actions = if not u37 then nil else v5,
                                }
                            ),
                        }
                    ),
                    Actions = if u37 then nil else v5,
                    Close = if u5.onClose == nil then
                        nil
                    else
                        if not Flags.FoundationDeprecateCloseAffordance then
                            React.createElement(
                                CloseAffordance,
                                {
                                    LayoutOrder = 4,
                                    onActivated = u5.onClose,
                                    size = InputSize.Small,
                                    variant = CloseAffordanceVariant.Utility,
                                    testId = ("%*--close"):format(u5.testId),
                                }
                            )
                        else
                            React.createElement(
                                ActionAffordance,
                                {
                                    LayoutOrder = 4,
                                    onActivated = u5.onClose,
                                    action = ActionAffordanceAction.Dismiss,
                                    size = InputSize.Small,
                                    variant = ActionAffordanceVariant.Utility,
                                    testId = ("%*--close"):format(u5.testId),
                                }
                            ),
                }
            )
        )
    end)
)