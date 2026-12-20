-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Alert.Alert
-- Decompile time: 16.09 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local AlertConstants = require(Foundation.Components.AlertActions.AlertConstants)
local AlertSeverity = require(Foundation.Enums.AlertSeverity)
local AlertVariant = require(Foundation.Enums.AlertVariant)
local Breakpoint = require(Foundation.Enums.Breakpoint)
local BreakpointConfig = require(Foundation.Utility.Responsive.BreakpointConfig)
local ButtonGroup = require(Foundation.Components.ButtonGroup)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local Flags = require(Foundation.Utility.Flags)
local Icon = require(Foundation.Components.Icon)
local IconSize = require(Foundation.Enums.IconSize)
local InputSize = require(Foundation.Enums.InputSize)
local Link = require(Foundation.Components.Link)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local Text = require(Foundation.Components.Text)
local TextOverflow = require(Foundation.Enums.TextOverflow)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local escapeRichText = require(Foundation.Utility.escapeRichText)
local isBuilderIcon = require(Foundation.Utility.isBuilderIcon)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useAlertVariants = require(script.Parent.useAlertVariants)
local IconVariant = BuilderIcons.IconVariant
local u129 = {
    testId = "--foundation-alert",
    variant = AlertVariant.Feedback,
    severity = AlertSeverity.Info,
}
local u132 = {}
u132[AlertVariant.Standard] = AlertVariant.Feedback
u132[AlertVariant.Emphasis] = AlertVariant.Feedback
local u139 = BreakpointConfig.widths[Breakpoint.XSmall]

local function getTrailingLabels(a1, a2) -- Line: 106; types: a1: table?, a2: table?
    if a1 then
        return a1.text
    end

    if not a2 then
        return ""
    end

    local text = a2.primary.text

    return (("%*|%*"):format(text, if not a2.secondary then "" else a2.secondary.text))
end

local function WrappingRichText(a1) -- Line: 118; upvalues: React (val), Text (val), View (val); types: a1: table
    local v1, u5 = React.useState(0)
    local alertWidth = a1.alertWidth
    local v2 = {alertWidth}
    local v3 = React.useCallback(
        function(a1) -- Line: 129; upvalues: alertWidth (val), u5 (val); types: a1: userdata
            local X = a1.AbsoluteSize.X

            if alertWidth <= 0 or X <= alertWidth then
                u5(X)
            end
        end,
        v2
    )
    local v4 = {}
    v2 = ("Label-%*"):format((math.floor(v1)))
    v4[v2] = (React.createElement(
        Text,
        {
            RichText = true,
            Text = a1.text,
            tag = {["size-full-0"] = true, [a1.slot.tag] = true},
            padding = a1.slot.padding,
            sizeConstraint = if not (v1 > 0) then nil else {MaxSize = Vector2.new(v1, (1 / 0))},
            stateLayer = a1.stateLayer,
            onActivated = a1.onActivated,
            testId = a1.testId,
        }
    ))

    return React.createElement(
        View,
        {
            tag = a1.slot.tag,
            LayoutOrder = a1.LayoutOrder,
            onAbsoluteSizeChanged = v3,
        },
        v4
    )
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 167
        -- upvalues: withDefaults (val), u129 (val), useTokens (val), u132 (val), React (val), u139 (val)
        -- upvalues: useAlertVariants (val), ButtonVariant (val), AlertConstants (val), IconVariant (val)
        -- upvalues: AlertSeverity (val), isBuilderIcon (val), Icon (val), IconSize (val), View (val)
        -- upvalues: WrappingRichText (val), Text (val), Flags (val), Link (val), TextOverflow (val)
        -- upvalues: escapeRichText (val), StateLayerAffordance (val), ButtonGroup (val), InputSize (val)
        -- upvalues: ActionAffordance (val), ActionAffordanceAction (val), ActionAffordanceVariant (val)
        -- upvalues: CloseAffordance (val), CloseAffordanceVariant (val), withCommonProps (val), AlertVariant (val)
        local v1, v2, v3
        local u5 = withDefaults(a1, u129)
        local v4 = useTokens()
        local variant = u132[u5.variant] or u5.variant
        local v5, u16 = React.useState(Vector2.zero)
        local useCallback = React.useCallback
        local v6 = {u5.onAbsoluteSizeChanged}
        local v7 = useCallback(
            function(a1) -- Line: 174; upvalues: u16 (val), u5 (val); types: a1: userdata
                u16(a1.AbsoluteSize)

                if u5.onAbsoluteSizeChanged then
                    u5.onAbsoluteSizeChanged(a1)
                end
            end,
            v6
        )
        local v8, u28 = React.useState(0)
        local v9 = React.useCallback(
            function(a1) -- Line: 182; upvalues: u28 (val); types: a1: userdata
                u28(a1.AbsoluteSize.X)
            end,
            {}
        )
        local link = u5.link
        local actions = u5.actions
        local text = if link then
            link.text
        else
            if not actions then
                ""
            else
                ("%*|%*"):format(actions.primary.text, if not actions.secondary then "" else actions.secondary.text)
        local u55 = React.useRef(false)
        local v10 = {text}

        React.useEffect(
            function() -- Line: 189; upvalues: u55 (val), u28 (val)
                if u55.current then
                    u28(0)
                end

                u55.current = true
            end,
            v10
        )

        local v11 = false

        if 0 < v5.X then
            v11 = v5.X <= u139
        end

        local v12 = v5.X * 0.3
        v10 = v11

        if not v10 then
            v10 = false

            if v12 > 0 then
                v10 = v12 < v8
            end
        end

        local v13 = useAlertVariants(v4, u5.severity, variant, v10)
        local useMemo = React.useMemo
        local v14 = {u5.actions}
        local v15 = useMemo(
            function() -- Line: 203; upvalues: u5 (val), ButtonVariant (upval)
                if not u5.actions then
                    return nil
                end

                local v1 = {
                    {
                        text = u5.actions.primary.text,
                        onActivated = u5.actions.primary.onActivated,
                        variant = ButtonVariant.Standard,
                    },
                }

                if u5.actions.secondary then
                    table.insert(
                        v1,
                        {
                            text = u5.actions.secondary.text,
                            onActivated = u5.actions.secondary.onActivated,
                            variant = ButtonVariant.Utility,
                        }
                    )
                end

                return v1
            end,
            v14
        )
        local v16 = AlertConstants.SEVERITY_TO_ICON[u5.severity]
        local Filled = IconVariant.Filled
        local iconBackplate = v13.iconBackplate
        local icon = u5.icon

        if icon ~= nil and u5.severity == AlertSeverity.Info then
            local name = if typeof(icon) ~= "string" then icon.name else icon

            if isBuilderIcon(name) then
                v16 = name
                Filled = if typeof(icon) ~= "table" then
                    IconVariant.Filled
                else
                    if not icon.variant then IconVariant.Filled else icon.variant
                iconBackplate = nil
            end
        end

        local v17 = React.createElement(
            Icon,
            {
                LayoutOrder = 2,
                ZIndex = 2,
                name = v16,
                size = IconSize.Medium,
                variant = Filled,
                style = v13.icon.style,
                testId = ("%*--icon"):format(u5.testId),
            }
        )
        local createElement_2 = React.createElement
        local v18 = {
            Content = if not iconBackplate then
                v17
            else
                React.createElement(
                    View,
                    {LayoutOrder = 1, Size = v13.iconFrame.Size},
                    {
                        Backplate = React.createElement(
                            View,
                            {
                                LayoutOrder = 1,
                                ZIndex = 1,
                                Size = iconBackplate.Size,
                                Position = iconBackplate.Position,
                                tag = iconBackplate.tag,
                                backgroundStyle = iconBackplate.backgroundStyle,
                                testId = ("%*--icon-backplate"):format(u5.testId),
                            }
                        ),
                        Icon = v17,
                    }
                ),
        }
        local v19 = createElement_2(
            View,
            {tag = "align-y-center size-0-800 auto-x", LayoutOrder = 1},
            v18
        )
        local v20 = if not u5.richText then
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = u5.text,
                    tag = v13.message.tag,
                    padding = v13.message.padding,
                    testId = ("%*--message"):format(u5.testId),
                }
            )
        else
            React.createElement(
                WrappingRichText,
                {
                    LayoutOrder = 2,
                    slot = v13.message,
                    text = u5.text,
                    testId = ("%*--message"):format(u5.testId),
                    alertWidth = v5.X,
                }
            )
        local v21 = if v10 then nil else v9

        if not u5.link then
            v18 = if not u5.link then
                if not v15 then
                    nil
                else
                    React.createElement(
                        ButtonGroup,
                        {
                            LayoutOrder = 3,
                            buttons = v15,
                            size = InputSize.Small,
                            testId = ("%*--actions"):format(u5.testId),
                            onAbsoluteSizeChanged = v21,
                        }
                    )
            else
                if not v10 then
                    React.createElement(
                        Text,
                        {
                            RichText = true,
                            LayoutOrder = 3,
                            Text = ("<u>%*</u>"):format((escapeRichText(u5.link.text))),
                            tag = v13.link.tag,
                            padding = v13.link.padding,
                            stateLayer = {affordance = StateLayerAffordance.None},
                            onActivated = u5.link.onActivated,
                            testId = ("%*--link"):format(u5.testId),
                            onAbsoluteSizeChanged = v21,
                        }
                    )
                else
                    React.createElement(
                        WrappingRichText,
                        {
                            LayoutOrder = 3,
                            slot = v13.link,
                            text = ("<u>%*</u>"):format((escapeRichText(u5.link.text))),
                            testId = ("%*--link"):format(u5.testId),
                            alertWidth = v5.X,
                            onActivated = u5.link.onActivated,
                            stateLayer = {affordance = StateLayerAffordance.None},
                        }
                    )
        elseif Flags.FoundationAlertUseLink then
            local createElement_7 = React.createElement
            v1 = {
                LayoutOrder = 3,
                tag = v13.linkContainer.tag,
                padding = v13.link.padding,
                onAbsoluteSizeChanged = v21,
            }
            v2 = {}
            local createElement_8 = React.createElement
            local v22 = {
                hasUnderline = true,
                text = u5.link.text,
                onActivated = u5.link.onActivated,
            }
            local Wrap = if not v10 then TextOverflow.None else TextOverflow.Wrap
            v22.textOverflow = Wrap
            v22.testId = ("%*--link"):format(u5.testId)
            v2.Link = createElement_8(Link, v22)
            v18 = createElement_7(View, v1, v2)
        else
            v18 = if not u5.link then
                if not v15 then
                    nil
                else
                    React.createElement(
                        ButtonGroup,
                        {
                            LayoutOrder = 3,
                            buttons = v15,
                            size = InputSize.Small,
                            testId = ("%*--actions"):format(u5.testId),
                            onAbsoluteSizeChanged = v21,
                        }
                    )
            else
                if not v10 then
                    React.createElement(
                        Text,
                        {
                            RichText = true,
                            LayoutOrder = 3,
                            Text = ("<u>%*</u>"):format((escapeRichText(u5.link.text))),
                            tag = v13.link.tag,
                            padding = v13.link.padding,
                            stateLayer = {affordance = StateLayerAffordance.None},
                            onActivated = u5.link.onActivated,
                            testId = ("%*--link"):format(u5.testId),
                            onAbsoluteSizeChanged = v21,
                        }
                    )
                else
                    React.createElement(
                        WrappingRichText,
                        {
                            LayoutOrder = 3,
                            slot = v13.link,
                            text = ("<u>%*</u>"):format((escapeRichText(u5.link.text))),
                            testId = ("%*--link"):format(u5.testId),
                            alertWidth = v5.X,
                            onActivated = u5.link.onActivated,
                            stateLayer = {affordance = StateLayerAffordance.None},
                        }
                    )
        end

        local v23 = if not u5.onClose then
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
                )

        if not v10 then
            v1 = {Icon = v19, Message = v20, Trailing = v18, Close = v23}
        else
            v1 = {Icon = v19}
            v1.Stack = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = v13.stack.tag,
                    testId = ("%*--stack"):format(u5.testId),
                },
                {Message = v20, Trailing = v18}
            )
            v1.Close = v23
        end

        v2 = withCommonProps(
            u5,
            {
                tag = v13.container.tag,
                backgroundStyle = v13.container.backgroundStyle,
                ref = a2,
            }
        )
        v2.onAbsoluteSizeChanged = v7

        if variant ~= AlertVariant.System then
            v3 = v1
        else
            v3 = {
                TopBorder = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        Size = v13.border.Size,
                        backgroundStyle = v13.border.backgroundStyle,
                        testId = ("%*--top-border"):format(u5.testId),
                    }
                ),
            }
            v3.Main = React.createElement(
                View,
                {LayoutOrder = 2, tag = v13.main.tag},
                v1
            )
            v3.BottomBorder = React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    Size = v13.border.Size,
                    backgroundStyle = v13.border.backgroundStyle,
                    testId = ("%*--bottom-border"):format(u5.testId),
                }
            )
        end

        return React.createElement(View, v2, v3)
    end)
)