-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Alert.AlertTitle
-- Decompile time: 6.06 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_2.Core
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Cryo = require(Parent_3.Cryo)
local FitFrameOnAxis = (require(Parent_3.FitFrame)).FitFrameOnAxis
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local withStyle = require(Parent_2.Core.Style.withStyle)
local Images = require(Parent.ImageSet.Images)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local useCursor = require(Parent_2.App.SelectionCursor.useCursor)
local u47 = UDim.new(0, 8)
local u52 = Roact.PureComponent:extend("AlertTitle")
u52.validateProps = t.strictInterface({
    layoutOrder = t.optional(t.number),
    margin = t.optional(t.table),
    maxWidth = t.optional(t.number),
    minWidth = t.optional(t.number),
    screenSize = t.Vector2,
    title = t.string,
    titlePadding = t.optional(t.number),
    titleContent = t.optional(t.callback),
    onCloseClicked = t.optional(t.callback),
    closeCursor = t.optional(t.table),
})
u52.defaultProps = {
    maxWidth = 400,
    minWidth = 272,
    titlePadding = 12,
    margin = {top = 0, bottom = 24, left = 24, right = 24},
}

function u52.render(a1)
    -- Line: 57
    -- upvalues: withStyle (val), Roact (val), FitFrameOnAxis (val), ImageSetComponent (val), Images (val)
    -- upvalues: GenericTextLabel (val)
    local u25 = (math.clamp(a1.props.screenSize.X - a1.props.margin.left - a1.props.margin.right, a1.props.minWidth, a1.props.maxWidth))
        - a1.props.margin.left
        - a1.props.margin.right
    return withStyle(function(a1_2)
        -- Line: 65
        -- upvalues: Roact (upval), FitFrameOnAxis (upval), a1 (val), ImageSetComponent (upval), Images (upval)
        -- upvalues: GenericTextLabel (upval), u25 (val)
        local v1
        local Theme = a1_2.Theme
        local HeadingSmall = a1_2.Tokens.Typography.HeadingSmall
        local FontSize = HeadingSmall.FontSize
        local createElement = Roact.createElement
        local v2 = FitFrameOnAxis
        local v3 = {
            BackgroundTransparency = 1,
            contentPadding = UDim.new(0, 8),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            LayoutOrder = a1.props.layoutOrder,
            margin = {top = 12, bottom = 0, left = 0, right = 0},
            minimumSize = UDim2.new(1, 0, 0, 0),
        }
        local v4 = {}
        local titleContent = a1.props.titleContent
            and Roact.createElement(
                FitFrameOnAxis,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 0,
                    minimumSize = UDim2.new(1, 0, 0, 0),
                },
                {Content = a1.props.titleContent()}
            )
        v4.TitleContent = titleContent
        local createElement_3 = Roact.createElement
        local v5 = {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            contentPadding = UDim.new(0, 12),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            minimumSize = UDim2.new(1, 0, 0, 0),
        }
        local v6 = {}

        if not a1.props.onCloseClicked then
            v1 = Roact.createElement(
                GenericTextLabel,
                {
                    LayoutOrder = 1,
                    colorStyle = Theme.TextEmphasis,
                    fontStyle = HeadingSmall,
                    maxSize = Vector2.new(u25, FontSize * 2),
                    Text = a1.props.title,
                    TextSize = FontSize,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            )
        else
            local createElement_4 = Roact.createElement
            local v7 = {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, FontSize),
            }
            local v8 = {}
            local createElement_5 = Roact.createElement
            local Button = ImageSetComponent.Button
            local v9 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 36, 0, 36),
                Image = Images["icons/navigation/close"],
                ImageColor3 = Theme.IconEmphasis.Color,
                ImageTransparency = Theme.IconEmphasis.Transparency,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 0, 0.5, 0),
            }
            v9[Roact.Event.Activated] = a1.props.onCloseClicked
            v9.SelectionImageObject = a1.props.closeCursor
            v8.CloseButton = createElement_5(Button, v9)
            v8.TitleText = Roact.createElement(
                GenericTextLabel,
                {
                    LayoutOrder = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    colorStyle = Theme.TextEmphasis,
                    fontStyle = HeadingSmall,
                    Size = UDim2.new(1, -(2 * (36 + a1.props.titlePadding)), 0, FontSize * 2),
                    Text = a1.props.title,
                    TextSize = FontSize,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            )
            v1 = createElement_4("Frame", v7, v8)
        end

        v6.Title = v1
        v6.Underline = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                LayoutOrder = 2,
                BackgroundColor3 = Theme.Divider.Color,
                BackgroundTransparency = Theme.Divider.Transparency,
                Size = UDim2.new(1, 0, 0, 1),
            }
        )
        v4.TitleArea = createElement_3(FitFrameOnAxis, v5, v6)

        return createElement(v2, v3, v4)
    end)
end

return function(a1) -- Line: 149; upvalues: useCursor (val), u47 (val), Roact (val), u52 (val), Cryo (val)
    return Roact.createElement(
        u52,
        Cryo.Dictionary.join(
            a1,
            {closeCursor = useCursor(u47)}
        )
    )
end