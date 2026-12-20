-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button.LinkButton
-- Decompile time: 6.95 ms

local App = script:FindFirstAncestor("App")
local Parent_2 = App.Parent
local Core = Parent_2.Core
local Parent = Parent_2.Parent
local t = require(Parent.t)
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local Interactable = require(Core.Control.Interactable)
local ControlState = require(Core.Control.Enum.ControlState)
local getContentStyle = require(Core.Button.getContentStyle)
local GetTextSize = require(Core.Text.GetTextSize)
local CleanRichTextTags = require(Core.Text.CleanRichTextTags)
local withStyle = require(Core.Style.withStyle)
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local HoverButtonBackground = require(Core.Button.HoverButtonBackground)
local useCursorByType = require(App.SelectionCursor.useCursorByType)
local CursorType = require(App.SelectionCursor.CursorType)
local Focusable = (require(Parent.RoactGamepad)).Focusable
local u67 = Roact.PureComponent:extend("LinkButton")
u67.validateProps = t.strictInterface({
    onStateChanged = t.optional(t.callback),
    isDisabled = t.optional(t.boolean),
    fontStyle = t.optional(t.string),
    colorStyleDefault = t.optional(t.string),
    colorStyleHover = t.optional(t.string),
    hoverBackgroundEnabled = t.optional(t.boolean),
    underlineAlwaysEnabled = t.optional(t.boolean),
    userInteractionEnabled = t.optional(t.boolean),
    onActivated = t.optional(t.callback),
    anchorPoint = t.optional(t.Vector2),
    layoutOrder = t.optional(t.number),
    position = t.optional(t.UDim2),
    size = t.optional(t.UDim2),
    text = t.optional(t.string),
    minPaddingX = t.optional(t.number),
    minPaddingY = t.optional(t.number),
    selectionCursorKind = t.optional(t.userdata),
    debugGetTextSize = t.optional(t.callback),
    debugControlState = t.optional(ControlState.isEnumValue),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    buttonRef = t.optional(t.union(t.callback, t.table)),
    cursor = t.optional(t.table),
})
u67.defaultProps = {
    layoutOrder = 0,
    text = "",
    fontStyle = "Header2",
    colorStyleDefault = "TextLink",
    colorStyleHover = "TextLink",
    hoverBackgroundEnabled = false,
    underlineAlwaysEnabled = false,
    isDisabled = false,
    userInteractionEnabled = true,
    minPaddingX = 8,
    minPaddingY = 11,
    anchorPoint = Vector2.new(0, 0),
    position = UDim2.new(0, 0, 0, 0),
    size = UDim2.fromScale(0, 0),
    debugGetTextSize = GetTextSize,
}

function u67.init(a1) -- Line: 109; upvalues: ControlState (val)
    a1:setState({controlState = ControlState.Initialize})

    function a1.applyRichTextUnderline(a1) -- Line: 114
        return "<u>" .. a1 .. "</u>"
    end

    function a1.onStateChanged(a1_2, a2) -- Line: 118; upvalues: a1 (val)
        a1:setState({controlState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end
end

function u67.render(a1) -- Line: 128
    return a1:renderWithSelectionCursorProvider(nil, a1.props.cursor)
end

function u67.renderWithSelectionCursorProvider(a1, a2, a3)
    -- Line: 132
    -- upvalues: withStyle (val), ControlState (val), getContentStyle (val), CleanRichTextTags (val), Roact (val)
    -- upvalues: Focusable (val), Interactable (val), GenericTextLabel (val), HoverButtonBackground (val)
    return withStyle(function(a1_2)
        -- Line: 133
        -- upvalues: a1 (val), ControlState (upval), getContentStyle (upval), CleanRichTextTags (upval), a3 (val)
        -- upvalues: Roact (upval), Focusable (upval), Interactable (upval), GenericTextLabel (upval)
        -- upvalues: HoverButtonBackground (upval)
        local debugControlState = a1.props.debugControlState or a1.state.controlState
        local v1 = {}
        v1[ControlState.Default] = a1.props.colorStyleDefault
        v1[ControlState.Hover] = a1.props.colorStyleHover
        local v2 = getContentStyle(v1, debugControlState, a1_2)
        local v3 = a1_2.Font[a1.props.fontStyle]

        if a1.props.underlineAlwaysEnabled == true and debugControlState == ControlState.Hover then
            v2.Transparency = 0.3
        end

        local v4 = v3.RelativeSize * a1_2.Font.BaseSize
        local X = a1.props.debugGetTextSize(CleanRichTextTags(a1.props.text), v4, v3.Font, Vector2.new(10000, 0)).X
        local text = a1.props.text

        if a1.props.underlineAlwaysEnabled
            or debugControlState == ControlState.Hover
            or debugControlState == ControlState.Pressed then
            text = a1.applyRichTextUnderline(a1.props.text)
        end

        local minPaddingX = a1.props.minPaddingX
        local minPaddingY = a1.props.minPaddingY
        local v5 = Vector2.new(X + minPaddingX * 2, v4 + minPaddingY * 2)
        local createElement = Roact.createElement
        local v6 = Focusable[Interactable]
        local v7 = {
            AnchorPoint = a1.props.anchorPoint,
            LayoutOrder = a1.props.layoutOrder,
            Position = a1.props.position,
            Size = a1.props.size,
            isDisabled = a1.props.isDisabled,
            onStateChanged = a1.onStateChanged,
            userInteractionEnabled = a1.props.userInteractionEnabled,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            SelectionImageObject = a3,
        }
        v7[Roact.Event.Activated] = a1.props.onActivated
        v7[Roact.Ref] = a1.props.buttonRef
        v7.NextSelectionLeft = a1.props.NextSelectionLeft
        v7.NextSelectionRight = a1.props.NextSelectionRight
        v7.NextSelectionUp = a1.props.NextSelectionUp
        v7.NextSelectionDown = a1.props.NextSelectionDown
        local v8 = {
            sizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {MinSize = v5}
            ),
            textLabel = Roact.createElement(
                GenericTextLabel,
                {
                    BackgroundTransparency = 1,
                    RichText = true,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Text = text,
                    fontStyle = v3,
                    colorStyle = v2,
                }
            ),
        }
        local hoverBackgroundEnabled = a1.props.hoverBackgroundEnabled

        if hoverBackgroundEnabled then
            hoverBackgroundEnabled = false

            if debugControlState == ControlState.Hover then
                hoverBackgroundEnabled = Roact.createElement(HoverButtonBackground)
            end
        end

        v8.background = hoverBackgroundEnabled

        return createElement(v6, v7, v8)
    end)
end

function LinkButtonFunctionalWrapper(a1)
    -- Line: 209
    -- upvalues: useCursorByType (val), CursorType (val), Roact (val), u67 (val), Cryo (val)
    return Roact.createElement(
        u67,
        Cryo.Dictionary.join(
            a1,
            {cursor = useCursorByType(CursorType.RoundedRectNoInset)}
        )
    )
end

return LinkButtonFunctionalWrapper