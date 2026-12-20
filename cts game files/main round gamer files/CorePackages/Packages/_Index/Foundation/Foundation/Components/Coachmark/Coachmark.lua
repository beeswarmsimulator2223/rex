-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Coachmark.Coachmark
-- Decompile time: 18.83 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local Button = require(Foundation.Components.Button)
local ButtonGroup = require(Foundation.Components.ButtonGroup)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local FillBehavior = require(Foundation.Enums.FillBehavior)
local Flags = require(Foundation.Utility.Flags)
local InputSize = require(Foundation.Enums.InputSize)
local Logger = require(Foundation.Utility.Logger)
local Orientation = require(Foundation.Enums.Orientation)
local Popover = require(Foundation.Components.Popover)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
local Radius = require(Foundation.Enums.Radius)
local Text = require(Foundation.Components.Text)
local Translator = require(Foundation.Utility.Localization.Translator)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u122 = {
    isOpen = false,
    hasArrow = true,
    testId = "--foundation-coachmark",
    align = PopoverAlign.Start,
    side = PopoverSide.Right,
}
u122.actionsFillBehavior = if not Flags.FoundationEducationalTooltipRefresh then
    nil
else
    FillBehavior.Fill
local u130 = {colorNamespace = ColorNamespace.Inverse}

local function stepsText(a1, a2) -- Line: 103; upvalues: Translator (val); types: a1: number, a2: number
    return Translator:FormatByKey(
        "CommonUI.Controls.Label.PageCount",
        {current = a1, total = a2}
    )
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 108
        -- upvalues: withDefaults (val), u122 (val), useTokens (val), useScaledValue (val), Flags (val), Constants (val)
        -- upvalues: React (val), Logger (val), InputSize (val), FillBehavior (val), Dash (val), Button (val)
        -- upvalues: Popover (val), withCommonProps (val), Radius (val), PresentationContext (val), u130 (val)
        -- upvalues: View (val), ActionAffordance (val), ActionAffordanceAction (val), ActionAffordanceVariant (val)
        -- upvalues: CloseAffordance (val), CloseAffordanceVariant (val), Text (val), Translator (val)
        -- upvalues: ButtonGroup (val), Orientation (val)
        local v1, v2, v3
        local u5 = withDefaults(a1, u122)
        local v4 = useTokens()
        local v5 = useScaledValue(if not Flags.FoundationEducationalTooltipRefresh then 320 else Constants.TOOLTIP_MAX_WIDTH)
        local v6 = useScaledValue(240)
        local Size_3000 = if not u5.media then v4.Size.Size_3000 else v6
        local useMemo = React.useMemo
        local v7 = {u5.actions, u5.testId}
        local v8 = useMemo(
            function()
                -- Line: 117
                -- upvalues: u5 (val), Flags (upval), Logger (upval), InputSize (upval), FillBehavior (upval)
                -- upvalues: Dash (upval), React (upval), Button (upval)
                local v1, v2, v3
                local v4 = {}

                if not u5.actions then
                    return v4
                end

                local v5 = nil
                local v6 = nil

                for i, j in u5.actions, v5, v6 do
                    if not Flags.FoundationEducationalTooltipRefresh and i > 2 then
                        Logger:warning((("Coachmark only supports up to %* actions"):format(2)))
                        return v4
                    end

                    if not Flags.FoundationEducationalTooltipRefresh then
                        v1 = {
                            LayoutOrder = i,
                            size = InputSize.Medium,
                            fillBehavior = FillBehavior.Fill,
                            testId = ("%*--action-%*"):format(u5.testId, i),
                        }
                        v2 = Dash.union(j, v1)
                        v3 = "CoachmarkButton" .. i
                        v4[v3] = (React.createElement(Button, v2))
                    else
                        v4[i] = j
                    end
                end

                return v4
            end,
            v7
        )
        local onClose = u5.onClose and not u5.media

        if not Flags.FoundationEducationalTooltipBodyOnlyContentLayout then
            v7 = false
        else
            v7 = false

            if u5.title == "" then
                v7 = false

                if u5.text ~= nil then
                    v7 = false

                    if u5.text ~= "" then
                        v7 = false

                        if u5.media == nil then
                            v7 = false

                            if u5.steps == nil then
                                v7 = true

                                if u5.actions ~= nil then
                                    v7 = #u5.actions == 0
                                end
                            end
                        end
                    end
                end
            end
        end

        local createElement = React.createElement
        local Root = Popover.Root
        local v9 = {isOpen = u5.isOpen, testId = u5.testId}
        local v10 = {
            Anchor = React.createElement(
                Popover.Anchor,
                withCommonProps(
                    u5,
                    {anchorRef = u5.anchorRef}
                ),
                u5.children
            ),
        }
        local createElement_3 = React.createElement
        local Content = Popover.Content
        local v11 = {
            DO_NOT_USE_hasContentInputSink = true,
            hasArrow = u5.hasArrow,
            align = u5.align,
            onPressedOutside = u5.onPressedOutside,
        }
        v11.side = {position = u5.side, offset = v4.Size.Size_200}
        v11.radius = Radius.Medium
        v11.backgroundStyle = v4.Inverse.Surface.Surface_0
        v11.selection = u5.selection
        v11.selectionGroup = u5.selectionGroup
        v11.ref = a2
        local createElement_4 = React.createElement
        local Provider = PresentationContext.Provider
        local createElement_5 = React.createElement
        local v12 = {testId = u5.testId}
        v12.tag = if not Flags.FoundationEducationalTooltipRefresh then
            "col gap-medium auto-xy padding-bottom-medium"
        else
            "col auto-xy"
        v12.sizeConstraint = {
            MaxSize = Vector2.new(v5, (1 / 0)),
            MinSize = if not Flags.FoundationEducationalTooltipRefresh then
                nil
            else
                Vector2.new(Size_3000, 0),
        }
        local v13 = {}

        if not u5.onClose then
            v1 = nil
        else
            local createElement_6 = React.createElement
            v2 = {}
            v3 = if not Flags.FoundationDeprecateCloseAffordance then
                React.createElement(
                    CloseAffordance,
                    {
                        ZIndex = 2,
                        onActivated = u5.onClose,
                        size = InputSize.Small,
                        variant = CloseAffordanceVariant.Utility,
                        Position = UDim2.new(1, -v4.Padding.Small, 0, v4.Padding.Small),
                        AnchorPoint = Vector2.new(1, 0),
                        testId = ("%*--close-affordance"):format(u5.testId),
                    }
                )
            else
                React.createElement(
                    ActionAffordance,
                    {
                        ZIndex = 2,
                        onActivated = u5.onClose,
                        action = ActionAffordanceAction.Dismiss,
                        size = InputSize.Small,
                        variant = ActionAffordanceVariant.Utility,
                        Position = UDim2.new(1, -v4.Padding.Small, 0, v4.Padding.Small),
                        AnchorPoint = Vector2.new(1, 0),
                        testId = ("%*--close-affordance"):format(u5.testId),
                    }
                )
            v2.CloseAffordance = v3
            v1 = createElement_6(
                "Folder",
                {},
                v2
            )
        end

        v13.CloseAffordanceContainer = v1
        v13.Media = if not u5.media then
            nil
        else
            React.createElement(
                View,
                {LayoutOrder = 1, tag = "size-full-0 auto-y"},
                u5.media
            )
        local createElement_9 = React.createElement
        local v14 = {LayoutOrder = 2}
        v2 = {}
        v3 = if not Flags.FoundationEducationalTooltipRefresh then "col gap-xsmall auto-xy" else "col auto-xy"
        v2[v3] = if not Flags.FoundationEducationalTooltipBodyOnlyContentLayout then true else not v7
        v2["col align-y-center auto-xy"] = if not Flags.FoundationEducationalTooltipBodyOnlyContentLayout then
            false
        else
            v7
        v2[if not Flags.FoundationEducationalTooltipRefresh then "padding-x-medium padding-bottom-xsmall padding-top-medium" else "padding-medium"] = not onClose
            and not v7
        v14.tag = v2

        if v7 then
            v2 = {
                top = UDim.new(0, v4.Padding.Small),
                bottom = UDim.new(0, v4.Padding.Small),
                left = UDim.new(0, v4.Padding.Medium),
            }
            v2.right = UDim.new(0, if not onClose then v4.Padding.Medium else v4.Size.Size_1200)
        elseif not onClose then
            v2 = nil
        else
            v2 = {top = UDim.new(0, v4.Padding.Medium)}
            v2.bottom = UDim.new(0, if not Flags.FoundationEducationalTooltipRefresh then v4.Padding.XSmall else v4.Padding.Medium)
            v2.left = UDim.new(0, v4.Padding.Medium)
            v2.right = UDim.new(0, v4.Size.Size_1200)
        end

        v14.padding = v2
        v14.sizeConstraint = if not v7 then
            nil
        else
            {MinSize = Vector2.new(0, v4.Size.Size_800)}
        v2 = {
            StepIndicator = if not u5.steps then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        Text = Translator:FormatByKey(
                            "CommonUI.Controls.Label.PageCount",
                            {current = u5.steps.current, total = u5.steps.total}
                        ),
                        tag = if not Flags.FoundationEducationalTooltipRefresh then
                            "auto-xy text-label-small text-align-x-left text-truncate-end content-inverse-default"
                        else
                            "auto-xy text-caption-medium text-align-x-left text-truncate-end content-inverse-default",
                        testId = ("%*--step-indicator"):format(u5.testId),
                    }
                ),
        }
        v2.Header = if u5.title == "" then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-title-large text-align-x-left text-truncate-split content-inverse-emphasis",
                    Text = u5.title,
                    testId = ("%*--header"):format(u5.testId),
                }
            )

        if not u5.text or u5.text == "" then
            v3 = nil
        else
            v3 = React.createElement(
                Text,
                {
                    LayoutOrder = 3,
                    tag = "auto-xy text-body-medium text-wrap text-align-x-left content-inverse-default",
                    Text = u5.text,
                    padding = if not Flags.FoundationEducationalTooltipRefresh or u5.title == "" then
                        nil
                    else
                        {top = UDim.new(0, v4.Size.Size_100)},
                    testId = ("%*--text"):format(u5.testId),
                }
            )
        end

        v2.Text = v3
        v13.ContentSection = createElement_9(View, v14, v2)

        if not u5.actions or not (#u5.actions > 0) then
            v1 = nil
        else
            v1 = React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    tag = if not Flags.FoundationEducationalTooltipRefresh then
                        "row gap-small size-full-0 auto-y padding-x-medium"
                    else
                        "row align-x-right size-full-0 auto-y padding-x-medium padding-bottom-medium",
                },
                if not Flags.FoundationEducationalTooltipRefresh then
                    v8
                else
                    {
                        ButtonGroup = React.createElement(
                            ButtonGroup,
                            {
                                maxButtonCount = 2,
                                buttons = v8,
                                fillBehavior = u5.actionsFillBehavior,
                                orientation = Orientation.Horizontal,
                                size = InputSize.Small,
                                testId = ("%*--actions"):format(u5.testId),
                            }
                        ),
                    }
            )
        end

        v13.Actions = v1
        v10.Content = createElement_3(
            Content,
            v11,
            createElement_4(
                Provider,
                {value = u130},
                createElement_5(View, v12, v13)
            )
        )

        return createElement(Root, v9, v10)
    end)
)