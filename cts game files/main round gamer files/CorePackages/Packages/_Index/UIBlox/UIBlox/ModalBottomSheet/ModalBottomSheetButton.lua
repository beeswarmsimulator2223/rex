-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.ModalBottomSheet.ModalBottomSheetButton
-- Decompile time: 11.62 ms

local Parent = script.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local Images = require(Parent.UIBlox.App.ImageSet.Images)
local ImageSetComponent = require(Parent.UIBlox.Core.ImageSet.ImageSetComponent)
local withStyle = require(Parent.UIBlox.Core.Style.withStyle)
local RoundedFrame = require(Parent.UIBlox.App.Menu.RoundedFrame)
local v1 = Roact.PureComponent:extend("ModalBottomSheetButton")
local ImageRectSize = Images["component_assets/circle_17"].ImageRectSize
local ImageRectOffset = Images["component_assets/circle_17"].ImageRectOffset
local v2 = 8 * Images.ImagesResolutionScale
local v3 = 8 * Images.ImagesResolutionScale
local u61 = Rect.new(v2, v3, ImageRectSize.x - v2, ImageRectSize.y - v3)
local u64 = 8 * Images.ImagesResolutionScale
v1.validateProps = t.strictInterface({
    icon = t.optional(t.union(t.table, t.string)),
    text = t.optional(t.string),
    onActivated = t.optional(t.callback),
    renderRightElement = t.optional(t.callback),
    showImage = t.boolean,
    isFixed = t.boolean,
    onActivatedAndDismissed = t.callback,
    elementHeight = t.integer,
    hasRoundBottom = t.boolean,
    hasRoundTop = t.boolean,
    LayoutOrder = t.integer,
    stayOnActivated = t.optional(t.boolean),
})
v1.defaultProps = {
    text = "",
    icon = {},
    onActivated = function() -- Line: 47
    end,
}

function v1.init(a1) -- Line: 50; upvalues: Roact (val)
    local v1, v2 = Roact.createBinding(false)
    a1.pressed = v1
    a1.updatePressed = v2
    a1.ref = Roact.createRef()

    function a1.onColorChange(a1_2) -- Line: 53; upvalues: a1 (val)
        if not a1.ref.current then
            return
        end

        a1.ref.current.ImageColor3 = a1_2
    end

    function a1.onInputBegan(a1) -- Line: 60
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.UserInputType == Enum.UserInputType.Touch
        end

        return v1
    end

    function a1.onInputEnd(a1) -- Line: 64
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.UserInputType == Enum.UserInputType.Touch
        end

        return v1
    end
end

function v1.render(a1)
    -- Line: 70
    -- upvalues: ImageRectSize (val), ImageRectOffset (val), u61 (val), withStyle (val), Roact (val), Images (val)
    -- upvalues: ImageSetComponent (val), normalizeFontFace (val), RoundedFrame (val), u64 (val)
    local u53, u59
    local hasRoundTop = a1.props.hasRoundTop
    local hasRoundBottom = a1.props.hasRoundBottom
    local u7 = nil
    local X = ImageRectSize.X
    local v1 = X / 2

    if not hasRoundTop then
        if hasRoundTop then
            u53 = Vector2.new(X, v1)
            u59 = ImageRectOffset
            u7 = Rect.new(v1 - 1, v1 - 1, v1 + 1, v1)
        elseif not hasRoundBottom then
            u53 = Vector2.new(1, 1)
            u59 = ImageRectOffset + Vector2.new(v1, v1)
        else
            u53 = Vector2.new(X, v1)
            u59 = ImageRectOffset + Vector2.new(0, v1)
            u7 = Rect.new(v1 - 1, 0, v1 + 1, 1)
        end
    elseif hasRoundBottom then
        u53 = ImageRectSize
        u59 = ImageRectOffset
        u7 = u61
    elseif hasRoundTop then
        u53 = Vector2.new(X, v1)
        u59 = ImageRectOffset
        u7 = Rect.new(v1 - 1, v1 - 1, v1 + 1, v1)
    elseif not hasRoundBottom then
        u53 = Vector2.new(1, 1)
        u59 = ImageRectOffset + Vector2.new(v1, v1)
    else
        u53 = Vector2.new(X, v1)
        u59 = ImageRectOffset + Vector2.new(0, v1)
        u7 = Rect.new(v1 - 1, 0, v1 + 1, 1)
    end

    local elementHeight = a1.props.elementHeight
    local u80 = if not a1.props.isFixed then
        UDim2.new(1, -32, 0, elementHeight)
    else
        UDim2.new(0, 300, 0, elementHeight)
    local u87 = 24

    if a1.props.showImage or a1.props.renderRightElement then
        u87 = 12
    end

    local u107 = u87
    local u93 = elementHeight * 0.8

    if a1.props.showImage then
        u107 = u107 + u93 + u87
    end

    if a1.props.renderRightElement then
        u107 = u107 + u93 + u87
    end

    return (withStyle(function(a1_2)
        -- Line: 122
        -- upvalues: a1 (val), Roact (upval), u7 (ref), Images (upval), u53 (ref), u59 (ref), u87 (ref)
        -- upvalues: ImageSetComponent (upval), u93 (val), u107 (ref), normalizeFontFace (upval), hasRoundBottom (val)
        -- upvalues: u80 (ref), RoundedFrame (upval), hasRoundTop (val), u64 (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local v1 = a1.pressed:map(function(a1) -- Line: 130; upvalues: Theme (val)
            if a1 then
                return Theme.BackgroundOnPress.Color
            end

            return Theme.BackgroundUIDefault.Color
        end)
        local v2 = a1.pressed:map(function(a1) -- Line: 133; upvalues: Theme (val)
            if a1 then
                return Theme.BackgroundOnPress.Transparency
            end

            return Theme.BackgroundUIDefault.Transparency
        end)
        local Color = Theme.TextEmphasis.Color
        local Transparency = Theme.TextEmphasis.Transparency
        local createElement = Roact.createElement
        local v3 = {
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = u7,
            Image = Images["component_assets/circle_17"].Image,
            ImageColor3 = v1,
            ImageRectSize = u53,
            ImageRectOffset = u59,
            ImageTransparency = v2,
            Size = UDim2.fromScale(1, 1),
            LayoutOrder = a1.props.LayoutOrder,
        }
        v3[Roact.Ref] = a1.ref
        v3[Roact.Event.Activated] = a1.props.onActivatedAndDismissed

        v3[Roact.Event.InputBegan] = function(a1_2, a2) -- Line: 154; upvalues: a1 (upval)
            if a1.onInputBegan(a2) then
                a1.updatePressed(true)
            end
        end

        v3[Roact.Event.InputEnded] = function(a1_2, a2) -- Line: 159; upvalues: a1 (upval)
            if a1.onInputEnd(a2) then
                a1.updatePressed(false)
            end
        end

        local v4 = {}
        local createElement_2 = Roact.createElement
        local v5 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
        local v6 = {
            horizontalLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, u87),
                }
            ),
        }
        v6.padding = Roact.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, u87),
                PaddingTop = UDim.new(0.1, 0),
                PaddingBottom = UDim.new(0.1, 0),
            }
        )
        local v7 = a1.props.showImage
            and Roact.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Image = a1.props.icon,
                    ImageColor3 = Color,
                    ImageTransparency = Transparency,
                    Size = UDim2.new(0, u93, 0, u93),
                }
            )
            or nil
        v6.icon = v7
        v6.textLabel = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.new(1, -u107, 1, 0),
                Text = a1.props.text,
                TextTransparency = Transparency,
                FontFace = normalizeFontFace(Font.Header2.Font),
                TextColor3 = Color,
                TextSize = Font.Header2.RelativeSize * Font.BaseSize,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
        )
        local renderRightElement = a1.props.renderRightElement
            and Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    Size = UDim2.new(0, u93, 0, u93),
                },
                {hint = a1.props.renderRightElement()}
            )
        v6.rightContainer = renderRightElement
        v4.buttonContents = createElement_2("Frame", v5, v6)
        v4.bottomBorder = not hasRoundBottom
            and Roact.createElement(
                "Frame",
                {
                    LayoutOrder = 0,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Theme.Divider.Color,
                    Size = UDim2.new(1, 0, 0, 1),
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                }
            )
        local v8 = createElement("ImageButton", v3, v4)
        local createElement_9 = Roact.createElement
        v4 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = a1.props.LayoutOrder,
            Size = u80,
        }
        local v9 = {}
        local createElement_10 = Roact.createElement
        v6 = {
            zIndex = -1,
            background = Theme.BackgroundUIDefault,
            topCornerRadius = if not hasRoundTop then nil else UDim.new(0, u64),
            bottomCornerRadius = if not hasRoundBottom then nil else UDim.new(0, u64),
        }
        v9.Background = createElement_10(RoundedFrame, v6)
        v9.Button = v8

        return createElement_9("Frame", v4, v9)
    end))
end

return v1