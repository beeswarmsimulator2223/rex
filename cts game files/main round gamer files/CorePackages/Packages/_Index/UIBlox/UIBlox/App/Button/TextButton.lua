-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button.TextButton
-- Decompile time: 7.77 ms

local App = script:FindFirstAncestor("App")
local Parent_2 = App.Parent
local Core = Parent_2.Core
local Parent = Parent_2.Parent
local t = require(Parent.t)
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Interactable = require(Core.Control.Interactable)
local ControlState = require(Core.Control.Enum.ControlState)
local getContentStyle = require(Core.Button.getContentStyle)
local GetTextSize = require(Core.Text.GetTextSize)
local CleanRichTextTags = require(Core.Text.CleanRichTextTags)
local isReactTagProp = require(Parent_2.Utility.isReactTagProp)
local CursorKind = require(App.SelectionImage.CursorKind)
local validateColorInfo = require(Core.Style.Validator.validateColorInfo)
local withStyle = require(Core.Style.withStyle)
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local useCursor = require(Parent_2.App.SelectionCursor.useCursor)
local u71 = UDim.new(0, 8)
local u76 = Roact.PureComponent:extend("TextButton")
u76.validateProps = t.strictInterface({
    [React.Tag] = isReactTagProp,
    ["onStateChanged"] = t.optional(t.callback),
    ["isDisabled"] = t.optional(t.boolean),
    ["fontStyle"] = t.optional(t.string),
    ["colorStyleDefault"] = t.optional(t.string),
    ["colorStyleHover"] = t.optional(t.string),
    ["hoverBackgroundEnabled"] = t.optional(t.boolean),
    ["richText"] = t.optional(t.boolean),
    ["showBackground"] = t.optional(t.boolean),
    ["backgroundColor"] = t.optional(validateColorInfo),
    ["horizontalPadding"] = t.optional(t.number),
    ["verticalPadding"] = t.optional(t.number),
    ["userInteractionEnabled"] = t.optional(t.boolean),
    ["onActivated"] = t.optional(t.callback),
    ["anchorPoint"] = t.optional(t.Vector2),
    ["layoutOrder"] = t.optional(t.number),
    ["position"] = t.optional(t.UDim2),
    ["size"] = t.optional(t.UDim2),
    ["text"] = t.optional(t.string),
    ["cursor"] = t.optional(t.table),
    ["debugGetTextSize"] = t.optional(t.callback),
    ["debugControlState"] = t.optional(ControlState.isEnumValue),
})
u76.defaultProps = {
    layoutOrder = 0,
    text = "",
    verticalPadding = 11,
    horizontalPadding = 8,
    showBackground = false,
    fontStyle = "Header2",
    colorStyleDefault = "TextEmphasis",
    colorStyleHover = "TextEmphasis",
    hoverBackgroundEnabled = true,
    richText = false,
    isDisabled = false,
    userInteractionEnabled = true,
    anchorPoint = Vector2.new(0, 0),
    position = UDim2.new(0, 0, 0, 0),
    size = UDim2.fromScale(0, 0),
    debugGetTextSize = GetTextSize,
}

function u76.init(a1) -- Line: 107; upvalues: ControlState (val)
    a1:setState({controlState = ControlState.Initialize})

    function a1.onStateChanged(a1_2, a2) -- Line: 112; upvalues: a1 (val)
        a1:setState({controlState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end
end

function u76.render(a1) -- Line: 122; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 123; upvalues: a1 (val)
        return a1:renderWithProviders(a1_2, nil, nil)
    end)
end

function u76:renderWithProviders(a2, a3, a4)
    -- Line: 128
    -- upvalues: ControlState (val), getContentStyle (val), CleanRichTextTags (val), Roact (val), Interactable (val)
    -- upvalues: React (val), u71 (val), CursorKind (val), GenericTextLabel (val)
    local debugControlState = self.props.debugControlState or self.state.controlState
    local v1 = {}
    v1[ControlState.Default] = self.props.colorStyleDefault
    v1[ControlState.Hover] = self.props.colorStyleHover
    local v2 = getContentStyle(v1, debugControlState, a2)
    local v3 = a2.Font[self.props.fontStyle]
    local v4 = v3.RelativeSize * a2.Font.BaseSize
    local debugGetTextSize = self.props.debugGetTextSize
    local text = self.props.richText and CleanRichTextTags(self.props.text)
        or self.props.text
    local X = debugGetTextSize(text, v4, v3.Font, Vector2.new(10000, 0)).X
    local backgroundColor = if not self.props.showBackground then
        {Transparency = 1}
    else
        self.props.backgroundColor or a2.Theme.UIMuted
    local verticalPadding = self.props.verticalPadding
    local horizontalPadding = self.props.horizontalPadding
    local BackgroundOnHover = a2.Theme.BackgroundOnHover

    if self.props.hoverBackgroundEnabled and debugControlState == ControlState.Hover then
        backgroundColor = if not backgroundColor.Color then
            BackgroundOnHover
        else
            {
                Color = backgroundColor.Color:Lerp(BackgroundOnHover.Color, 1 - BackgroundOnHover.Transparency),
                Transparency = backgroundColor.Transparency,
            }
    end

    local createElement = Roact.createElement
    local v5 = {}
    v5[React.Tag] = self.props[React.Tag]
    v5.AnchorPoint = self.props.anchorPoint
    v5.LayoutOrder = self.props.layoutOrder
    v5.Position = self.props.position
    v5.Size = self.props.size
    v5.isDisabled = self.props.isDisabled
    v5.onStateChanged = self.onStateChanged
    v5.userInteractionEnabled = self.props.userInteractionEnabled
    v5.BackgroundColor3 = backgroundColor.Color
    v5.BackgroundTransparency = backgroundColor.Transparency
    v5.AutoButtonColor = false
    v5.SelectionImageObject = if not a4 then
        a3 and a3(CursorKind.RoundedRectNoInset)
    else
        a4(u71)
    v5[Roact.Event.Activated] = self.props.onActivated

    return createElement(
        Interactable,
        v5,
        {
            corner = Roact.createElement(
                "UICorner",
                {CornerRadius = u71}
            ),
            sizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {
                    MinSize = Vector2.new(X + horizontalPadding * 2, v4 + verticalPadding * 2),
                }
            ),
            textLabel = Roact.createElement(
                GenericTextLabel,
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Text = self.props.text,
                    fontStyle = v3,
                    colorStyle = v2,
                    RichText = self.props.richText,
                }
            ),
        }
    )
end

local function TextButtonFunctionalWrapper(a1)
    -- Line: 203
    -- upvalues: useCursor (val), u71 (val), Roact (val), u76 (val), Cryo (val)
    return Roact.createElement(
        u76,
        Cryo.Dictionary.join(
            a1,
            {cursor = useCursor(u71)}
        )
    )
end

local v1 = Roact.PureComponent:extend("TextButtonOuterWrapper")
v1.validateProps = u76.validateProps

function v1.render(a1) -- Line: 217; upvalues: Roact (val), TextButtonFunctionalWrapper (val)
    return Roact.createElement(TextButtonFunctionalWrapper, a1.props)
end

return v1