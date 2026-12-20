-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Indicator.EmptyState
-- Decompile time: 8.42 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local normalizeFontFace = require(Parent_3.Foundation).Utility.normalizeFontFace
local Roact = require(Parent_3.Roact)
local Cryo = require(Parent_3.Cryo)
local t = require(Parent_3.t)
local RoactGamepad = require(Parent_3.RoactGamepad)
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local GetFontFromFontStyle = require(Parent_2.Core.Text.GetFontFromFontStyle)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local validateImage = require(Parent_2.Core.ImageSet.Validator.validateImage)
local withStyle = require(Parent_2.Core.Style.withStyle)
local getPageMargin = require(Parent.Container.getPageMargin)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.ImageSet.getIconSize)
local Images = require(Parent.ImageSet.Images)
local Button = require(Parent.Button.Button)
local ButtonType = require(Parent.Button.Enum.ButtonType)
local u79 = Roact.PureComponent:extend("EmptyState")
u79.validateProps = t.strictInterface({
    text = t.string,
    icon = t.optional(validateImage),
    size = t.optional(t.UDim2),
    position = t.optional(t.UDim2),
    anchorPoint = t.optional(t.Vector2),
    buttonIcon = t.optional(validateImage),
    buttonText = t.optional(t.string),
    buttonType = t.optional(ButtonType.isEnumValue),
    onActivated = t.optional(t.callback),
    frameRef = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    maxSizeTextLabel = t.optional(t.Vector2),
    iconColor = t.optional(t.Color3),
    iconSize = t.optional(t.UDim2),
    titleProps = t.optional(
        t.strictInterface({titleText = t.optional(t.string)})
    ),
})
u79.defaultProps = {
    icon = Images["icons/status/oof_xlarge"],
    size = UDim2.fromScale(1, 1),
    position = UDim2.fromScale(0.5, 0.5),
    anchorPoint = Vector2.new(0.5, 0.5),
    buttonIcon = Images["icons/common/refresh"],
    buttonType = ButtonType.Secondary,
    iconSize = UDim2.fromOffset(getIconSize(IconSize.XLarge), getIconSize(IconSize.XLarge)),
}

local function getCorrectedIconValue(a1) -- Line: 76
    if a1 == "" then
        return nil
    end

    return a1
end

function u79.init(a1) -- Line: 80; upvalues: Roact (val)
    a1:setState({absoluteSize = Vector2.new(0, 0)})

    function a1.onAbsoluteSizeChange(a1_2) -- Line: 84; upvalues: a1 (val)
        a1:setState({absoluteSize = a1_2.AbsoluteSize})
    end

    a1.buttonRef = Roact.createRef()
end

function u79.render(a1)
    -- Line: 93
    -- upvalues: withStyle (val), Roact (val), RoactGamepad (val), ImageSetComponent (val), normalizeFontFace (val)
    -- upvalues: GetFontFromFontStyle (val), GenericTextLabel (val), getPageMargin (val), Button (val)
    return withStyle(function(a1_2)
        -- Line: 94
        -- upvalues: Roact (upval), RoactGamepad (upval), a1 (val), ImageSetComponent (upval), normalizeFontFace (upval)
        -- upvalues: GetFontFromFontStyle (upval), GenericTextLabel (upval), getPageMargin (upval), Button (upval)
        local createElement = Roact.createElement
        local Frame = RoactGamepad.Focusable.Frame
        local v1 = {}
        v1[Roact.Change.AbsoluteSize] = a1.onAbsoluteSizeChange
        v1.Size = a1.props.size
        v1.Position = a1.props.position
        v1.AnchorPoint = a1.props.anchorPoint
        v1.BackgroundTransparency = 1
        v1[Roact.Ref] = a1.props.frameRef
        v1.NextSelectionUp = a1.props.NextSelectionUp
        v1.NextSelectionDown = a1.props.NextSelectionDown
        v1.NextSelectionULeft = a1.props.NextSelectionLeft
        v1.NextSelectionRight = a1.props.NextSelectionRight
        v1.defaultChild = a1.buttonRef
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 187),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
        local v4 = {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local createElement_4 = Roact.createElement
        local Label = ImageSetComponent.Label
        local v5 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0),
            Size = a1.props.iconSize,
            Image = a1.props.icon,
        }
        local iconColor = a1.props.iconColor or a1_2.Theme.IconEmphasis.Color
        v5.ImageColor3 = iconColor
        v5.ImageTransparency = a1_2.Theme.IconEmphasis.Transparency
        v4.Icon = createElement_4(Label, v5)
        v4.iconTextPadding = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(0, 12),
            }
        )
        v4.TitleFrame = if not a1.props.titleProps
            or not a1.props.titleProps.titleText then
            nil
        else
            Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(1, 0),
                    Position = UDim2.fromScale(0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    TitlePadding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 14),
                            PaddingBottom = UDim.new(0, 14),
                        }
                    ),
                    TitleText = Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            LayoutOrder = 1,
                            Text = a1.props.titleProps.titleText,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            TextYAlignment = Enum.TextYAlignment.Center,
                            FontFace = normalizeFontFace(GetFontFromFontStyle(a1_2.Font.Title)),
                            TextSize = a1_2.Font.Header1.RelativeSize * a1_2.Font.BaseSize,
                            TextColor3 = a1_2.Theme.TextEmphasis.Color,
                            TextTransparency = a1_2.Theme.TextEmphasis.Transparency,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.fromScale(1, 0),
                        }
                    ),
                }
            )
        v4.Text = Roact.createElement(
            GenericTextLabel,
            {
                LayoutOrder = 4,
                Text = a1.props.text,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                fontStyle = a1_2.Font.Body,
                colorStyle = a1_2.Theme.TextDefault,
                maxSize = a1.props.maxSizeTextLabel,
            }
        )
        local createElement_10 = Roact.createElement
        v5 = {
            BackgroundTransparency = 1,
            LayoutOrder = 5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(0, 24),
        }
        v4.textButtonPadding = createElement_10("Frame", v5)
        local onActivated = a1.props.onActivated

        if onActivated then
            local createElement_11 = Roact.createElement
            v5 = {
                BackgroundTransparency = 1,
                LayoutOrder = 6,
                Size = UDim2.new(1, 0, 0, 48),
                AnchorPoint = Vector2.new(0.5, 0),
            }
            local v6 = {
                UIPadding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, getPageMargin(a1.state.absoluteSize.X)),
                        PaddingRight = UDim.new(0, getPageMargin(a1.state.absoluteSize.X)),
                    }
                ),
                UISizeConstraint = Roact.createElement(
                    "UISizeConstraint",
                    {MaxSize = Vector2.new(640, 48)}
                ),
            }
            local createElement_14 = Roact.createElement
            local v7 = {
                buttonType = a1.props.buttonType,
                size = UDim2.fromScale(1, 1),
                position = UDim2.fromScale(0.5, 0.5),
                anchorPoint = Vector2.new(0.5, 0.5),
                onActivated = a1.props.onActivated,
            }
            local buttonIcon = a1.props.buttonIcon
            v7.icon = if buttonIcon ~= "" then buttonIcon else nil
            v7.text = a1.props.buttonText
            v7[Roact.Ref] = a1.buttonRef
            v6.Button = createElement_14(Button, v7)
            onActivated = createElement_11("Frame", v5, v6)
        end

        v4.buttonFrame = onActivated
        v2.Content = createElement_2("Frame", v3, v4)

        return createElement(Frame, v1, v2)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 206; upvalues: Roact (val), u79 (val), Cryo (val)
    return Roact.createElement(
        u79,
        Cryo.Dictionary.join(
            a1,
            {frameRef = a2}
        )
    )
end)