-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Modal.ModalTitle
-- Decompile time: 10.98 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Core = Parent_2.Core
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Cryo = require(Parent_3.Cryo)
local Images = require(Parent.ImageSet.Images)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local Controllable = require(Core.Control.Controllable)
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local withStyle = require(Parent_2.Core.Style.withStyle)
local CloseButtonIcon = require(script.Parent.Enum.CloseButtonIcon)
local v1 = Roact.PureComponent:extend("ModalTitle")
v1.validateProps = t.strictInterface({
    title = t.string,
    position = t.optional(t.UDim2),
    anchor = t.optional(t.Vector2),
    closeButtonIcon = t.optional(CloseButtonIcon.isEnumValue),
    onCloseClicked = t.optional(t.callback),
    titleBackgroundImageProps = t.optional(
        t.strictInterface({
            image = t.string,
            imageHeight = t.number,
            text = t.optional(t.string),
        })
    ),
    onTitleSizeChanged = t.optional(t.callback),
})
v1.defaultProps = {
    title = "",
    position = UDim2.new(0.5, 0, 0, 0),
    anchor = Vector2.new(0.5, 0),
    closeButtonIcon = CloseButtonIcon.Close,
}

function v1.GetHeight(a1) -- Line: 53
    return 48
end

local function getCloseButtonIcon(a1) -- Line: 57; upvalues: CloseButtonIcon (val)
    if a1 == CloseButtonIcon.Close then
        return "icons/navigation/close"
    end

    if a1 == CloseButtonIcon.Back then
        return "icons/actions/cycleLeft"
    end

    return nil
end

local function renderBackgroundImage(a1, a2, a3)
    -- Line: 67
    -- upvalues: Cryo (val), Roact (val), GenericTextLabel (val), ImageSetComponent (val)
    local v1
    local text = a1.text
    local v2 = text and #text > 0
    local v3 = text and #text > 0
    local v4 = math.clamp(a1.imageHeight, 48, 261)

    if not v2 then
        v1 = a3
    else
        v4 = v4 + 8
        v1 = Cryo.Dictionary.join(
            a3,
            {
                UICorner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 8)}
                ),
            }
        )
    end

    if text and #text > 0 then
        v1 = Cryo.Dictionary.join(
            v1,
            {
                BackgroundText = Roact.createElement(
                    GenericTextLabel,
                    {
                        RichText = true,
                        ZIndex = 2,
                        Size = UDim2.new(1, 0, 1, -56),
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.new(0.5, 0, 0, 48),
                        fontStyle = a2.Font.Body,
                        colorStyle = a2.Theme.TextEmphasis,
                        Text = text,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                ),
            }
        )
    end

    if v3 then
        v1 = Cryo.Dictionary.join(
            v1,
            {
                BackgroundTextShadow = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 0,
                        ZIndex = 1,
                        Size = UDim2.new(1, 0, 1, if not v2 then 0 else -8),
                        Position = UDim2.new(0, 0, 0, 0),
                    },
                    {
                        UIGradient = Roact.createElement(
                            "UIGradient",
                            {
                                Rotation = 90,
                                Color = ColorSequence.new(Color3.new(0, 0, 0)),
                                Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.6, 0.25),
                                    (NumberSequenceKeypoint.new(1, 1)),
                                }),
                            }
                        ),
                    }
                ),
            }
        )
    end

    local v5 = Roact.createElement(
        ImageSetComponent.Label,
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0, 0),
            Size = UDim2.new(1, 0, 0, v4),
            Position = UDim2.new(0, 0, 0, 0),
            ScaleType = Enum.ScaleType.Crop,
            Image = a1.image,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
        },
        v1
    )

    if v2 then
        v5 = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(1, 0, 0, v4 - 8),
                Position = UDim2.new(0.5, 0, 0.5, 0),
            },
            {TitleBackground = v5}
        )
    end

    return v5
end

function v1.render(a1)
    -- Line: 147
    -- upvalues: withStyle (val), Roact (val), Controllable (val), ImageSetComponent (val), Images (val)
    -- upvalues: CloseButtonIcon (val), GenericTextLabel (val), renderBackgroundImage (val)
    local titleBackgroundImageProps = a1.props.titleBackgroundImageProps
    return withStyle(function(a1_2)
        -- Line: 150
        -- upvalues: Roact (upval), a1 (val), Controllable (upval), ImageSetComponent (upval), Images (upval)
        -- upvalues: CloseButtonIcon (upval), GenericTextLabel (upval), titleBackgroundImageProps (val)
        -- upvalues: renderBackgroundImage (upval)
        local v1
        local Font = a1_2.Font
        local Theme = a1_2.Theme
        local v2 = Font.BaseSize * Font.Header1.RelativeSize
        local createElement = Roact.createElement
        local v3 = {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 48),
            BackgroundTransparency = 1,
        }
        v3[Roact.Change.AbsoluteSize] = a1.props.onTitleSizeChanged
        local v4 = {}

        if not a1.props.onCloseClicked then
            v1 = nil
        else
            local createElement_2 = Roact.createElement
            local v5 = Controllable
            local v6 = {}
            local v7 = {component = ImageSetComponent.Button}
            local v8 = {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0, 32, 0.5, 0),
                Size = UDim2.new(0, 48, 0, 48),
            }
            v8[Roact.Event.Activated] = a1.props.onCloseClicked
            v7.props = v8
            v8 = {}
            local createElement_3 = Roact.createElement
            local Label = ImageSetComponent.Label
            local v9 = {BackgroundTransparency = 1, Size = UDim2.new(0, 36, 0, 36)}
            local v10 = Images
            local closeButtonIcon = a1.props.closeButtonIcon
            v9.Image = v10[if closeButtonIcon ~= CloseButtonIcon.Close then if closeButtonIcon ~= CloseButtonIcon.Back then nil else "icons/actions/cycleLeft" else "icons/navigation/close"]
            v9.ImageColor3 = Theme.IconEmphasis.Color
            v9.ImageTransparency = Theme.IconEmphasis.Transparency
            v9.AnchorPoint = Vector2.new(0.5, 0.5)
            v9.Position = UDim2.new(0.5, 0, 0.5, 0)
            v8.InputFillImage = createElement_3(Label, v9)
            v7.children = v8
            v6.controlComponent = v7

            function v6.onStateChanged(...) -- Line: 184
            end

            v1 = createElement_2(v5, v6) or nil
        end

        v4.CloseButton = v1
        v4.Title = Roact.createElement(
            GenericTextLabel,
            {
                LayoutOrder = 1,
                TextWrapped = true,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, -104, 1, 0),
                colorStyle = Theme.TextEmphasis,
                fontStyle = Font.Header1,
                Text = a1.props.title,
                TextSize = v2,
                TextTruncate = Enum.TextTruncate.AtEnd,
            },
            {
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8)}
                ),
            }
        )
        v4.Underline = not titleBackgroundImageProps
            and Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    LayoutOrder = 2,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 1, 0),
                    BackgroundColor3 = Theme.Divider.Color,
                    BackgroundTransparency = Theme.Divider.Transparency,
                    Size = UDim2.new(1, 0, 0, 1),
                }
            )
        local v11 = createElement("Frame", v3, v4)

        if titleBackgroundImageProps then
            return (renderBackgroundImage(
                titleBackgroundImageProps,
                a1_2,
                {TitleText = v11}
            ))
        end

        return v11
    end)
end

return v1