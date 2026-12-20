-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalNotice.InternalNotice
-- Decompile time: 8.49 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local Flags = require(Foundation.Utility.Flags)
local Icon = require(Foundation.Components.Icon)
local InputSize = require(Foundation.Enums.InputSize)
local Link = require(Foundation.Components.Link)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local Text = require(Foundation.Components.Text)
local TextOverflow = require(Foundation.Enums.TextOverflow)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local escapeRichText = require(Foundation.Utility.escapeRichText)
local useInternalNoticeLayout = require(script.Parent.useInternalNoticeLayout)
local useInternalNoticeVariantsProps = require(script.Parent.useInternalNoticeVariantsProps)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 49
        -- upvalues: useTokens (val), React (val), useInternalNoticeLayout (val), useInternalNoticeVariantsProps (val)
        -- upvalues: Icon (val), View (val), Text (val), Flags (val), Link (val), TextOverflow (val)
        -- upvalues: escapeRichText (val), StateLayerAffordance (val), ActionAffordance (val)
        -- upvalues: ActionAffordanceAction (val), InputSize (val), ActionAffordanceVariant (val), CloseAffordance (val)
        -- upvalues: CloseAffordanceVariant (val), withCommonProps (val)
        local v1, v2, v3, v4, v5, v6
        local v7 = a1.testId or "--foundation-internal-notice"
        local Size_600 = useTokens().Size.Size_600
        local v8 = UDim2.fromOffset(0, Size_600)
        local v9 = {Size_600}
        local v10 = React.useMemo(
            function() -- Line: 56; upvalues: Size_600 (val)
                return {MinSize = Vector2.new(0, Size_600)}
            end,
            v9
        )
        local v11 = useInternalNoticeLayout(a1.onAbsoluteSizeChanged)
        local isStacked = v11.isStacked
        local v12 = useInternalNoticeVariantsProps(a1.variantProps, isStacked, a1.truncation == true)
        local icon_2 = if typeof(a1.icon) ~= "string" then a1.icon else {name = a1.icon}
        local v13 = if not icon_2 then
            nil
        else
            React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = icon_2.name,
                    variant = icon_2.variant,
                    size = v12.icon.size,
                    style = v12.icon.style,
                    testId = ("%*--icon"):format(v7),
                }
            )
        local v14 = if not v13 then
            nil
        else
            React.createElement(
                View,
                {tag = "col align-y-center auto-x", LayoutOrder = 1, Size = v8},
                {Icon = v13}
            )
        local createElement_3 = React.createElement
        local v15 = {
            LayoutOrder = 2,
            Text = a1.text,
            tag = v12.message.tag,
            padding = v12.message.padding,
            testId = ("%*--message"):format(v7),
        }
        local v16 = createElement_3(Text, v15)
        local linkContainer = v12.linkContainer

        if not a1.link then
            v15 = if not a1.link then
                nil
            else
                React.createElement(
                    Text,
                    {
                        RichText = true,
                        Text = ("<u>%*</u>"):format((escapeRichText(a1.link.text))),
                        tag = v12.link.tag,
                        padding = v12.link.padding,
                        sizeConstraint = v11.stackedLinkConstraint,
                        stateLayer = {affordance = StateLayerAffordance.None},
                        onActivated = a1.link.onActivated,
                        LayoutOrder = if not isStacked then 2 else 3,
                        testId = ("%*--link"):format(v7),
                        onAbsoluteSizeChanged = v11.measureInlineLink,
                    }
                )
        elseif Flags.FoundationInternalNoticeUseLink then
            local createElement_4 = React.createElement
            local v17 = {
                tag = if not linkContainer then nil else linkContainer.tag,
                padding = v12.link.padding,
                LayoutOrder = if not isStacked then 2 else 3,
                onAbsoluteSizeChanged = v11.measureInlineLink,
            }
            v2 = {}
            local createElement_5 = React.createElement
            v4 = {
                hasUnderline = true,
                text = a1.link.text,
                onActivated = a1.link.onActivated,
                size = v12.link.size,
            }
            local None = if isStacked then
                if not a1.truncation then TextOverflow.Wrap else TextOverflow.Truncate
            else
                TextOverflow.None
            v4.textOverflow = None
            v4.testId = ("%*--link"):format(v7)
            v2.Link = createElement_5(Link, v4)
            v15 = createElement_4(View, v17, v2)
        else
            v15 = if not a1.link then
                nil
            else
                React.createElement(
                    Text,
                    {
                        RichText = true,
                        Text = ("<u>%*</u>"):format((escapeRichText(a1.link.text))),
                        tag = v12.link.tag,
                        padding = v12.link.padding,
                        sizeConstraint = v11.stackedLinkConstraint,
                        stateLayer = {affordance = StateLayerAffordance.None},
                        onActivated = a1.link.onActivated,
                        LayoutOrder = if not isStacked then 2 else 3,
                        testId = ("%*--link"):format(v7),
                        onAbsoluteSizeChanged = v11.measureInlineLink,
                    }
                )
        end

        if not a1.onClose then
            v1 = nil
        else
            local createElement_7 = React.createElement
            v3 = {}
            local v18 = if not Flags.FoundationDeprecateCloseAffordance then
                React.createElement(
                    CloseAffordance,
                    {
                        hasPadding = false,
                        LayoutOrder = 1,
                        onActivated = a1.onClose,
                        size = InputSize.Small,
                        variant = CloseAffordanceVariant.Utility,
                        testId = ("%*--close"):format(v7),
                    }
                )
            else
                React.createElement(
                    ActionAffordance,
                    {
                        LayoutOrder = 1,
                        onActivated = a1.onClose,
                        action = ActionAffordanceAction.Dismiss,
                        size = InputSize.Small,
                        variant = ActionAffordanceVariant.UtilityCompact,
                        testId = ("%*--close"):format(v7),
                    }
                )
            v3.Close = v18
            v1 = createElement_7(
                View,
                {tag = "col align-y-center auto-x", LayoutOrder = 3, Size = v8},
                v3
            )
        end

        local container = v12.container
        v2 = withCommonProps(
            a1,
            {
                tag = if not container then nil else container.tag,
                backgroundStyle = if not container then nil else container.backgroundStyle,
                ref = a2,
            }
        )
        v2.onAbsoluteSizeChanged = v11.onNoticeAbsoluteSizeChanged
        local createElement_10 = React.createElement
        v4 = {
            tag = v12.content.tag,
            padding = v12.content.padding,
            LayoutOrder = if not v12.border then 1 else 2,
        }

        if not isStacked then
            v5 = {
                Leading = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = v12.leading.tag,
                        sizeConstraint = v10,
                        testId = ("%*--leading"):format(v7),
                    },
                    {Icon = v14, Message = v16}
                ),
                Link = v15,
                Close = v1,
            }
        else
            v5 = {Icon = v14}
            v5.Stack = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = v12.stack.tag,
                    sizeConstraint = v10,
                    onAbsoluteSizeChanged = v11.onStackedColumnAbsoluteSizeChanged,
                    testId = ("%*--stack"):format(v7),
                },
                {Message = v16, Link = v15}
            )
            v5.Close = v1
        end

        v3 = createElement_10(View, v4, v5)
        local createElement_13 = React.createElement

        if not v12.border then
            v6 = {Main = v3}
        else
            v6 = {
                TopBorder = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        Size = v12.border.Size,
                        backgroundStyle = v12.border.backgroundStyle,
                        testId = ("%*--top-border"):format(v7),
                    }
                ),
                Main = v3,
            }
            v6.BottomBorder = React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    Size = v12.border.Size,
                    backgroundStyle = v12.border.backgroundStyle,
                    testId = ("%*--bottom-border"):format(v7),
                }
            )
        end

        return createElement_13(View, v2, v6)
    end)
)