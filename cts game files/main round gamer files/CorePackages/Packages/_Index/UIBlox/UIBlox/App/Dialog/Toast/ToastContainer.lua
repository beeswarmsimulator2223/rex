-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Toast.ToastContainer
-- Decompile time: 11.88 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local Images = require(Parent_2.App.ImageSet.Images)
local memoize = require(Parent_2.Utility.memoize)
local withStyle = require(Parent_2.Core.Style.withStyle)
local validateColorInfo = require(Parent_2.Core.Style.Validator.validateColorInfo)
local ButtonType = require(Parent.Button.Enum.ButtonType)
local FoundationButtonUtils = require(Parent.Button.FoundationButtonUtils)
local StandardButtonSize = require(Parent_2.Core.Button.Enum.StandardButtonSize)
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local u58 = Vector2.new(36, 36)
local Small = StandardButtonSize.Small

local function getTextHeight(a1, a2, a3, a4) -- Line: 47; upvalues: GetTextSize (val)
    return GetTextSize(a1, a3, a2, (Vector2.new(a4, 10000))).Y
end

local v1 = Roact.PureComponent:extend("ToastContainer")
v1.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    buttonText = t.optional(t.string),
    fitHeight = t.optional(t.boolean),
    iconColorStyle = t.optional(validateColorInfo),
    iconImage = t.optional(t.union(t.table, t.string, t.callback)),
    iconSize = t.optional(t.Vector2),
    iconChildren = t.optional(t.table),
    layoutOrder = t.optional(t.integer),
    onActivated = t.optional(t.callback),
    onTouchSwipe = t.optional(t.callback),
    padding = t.numberMin(0),
    position = t.UDim2,
    pressedScale = t.optional(t.number),
    renderToast = t.callback,
    size = t.UDim2,
    sizeConstraint = t.optional(t.table),
    toastSubtitle = t.optional(t.string),
    toastTitle = t.string,
    buttonType = t.optional(ButtonType.isEnumValue),
})
v1.defaultProps = {
    fitHeight = true,
    padding = 12,
    anchorPoint = Vector2.new(0, 0),
    position = UDim2.new(0, 0, 0, 0),
    size = UDim2.new(1, -24, 0, 0),
    sizeConstraint = {MaxSize = Vector2.new(400, (1 / 0)), MinSize = Vector2.new(24, 60)},
}

function v1.init(a1)
    -- Line: 90
    -- upvalues: Roact (val), Images (val), u58 (val), GetTextSize (val), UIBloxConfig (val), memoize (val)
    -- upvalues: FoundationButtonUtils (val), Small (val)
    a1.containerRef = Roact.createRef()
    a1.isMounted = false
    a1.state = {containerWidth = 0, pressed = false, subtitleHeight = 0, titleHeight = 0}

    function a1.getIconSize() -- Line: 101; upvalues: a1 (val), Images (upval), u58 (upval)
        local iconSize = a1.props.iconSize
        local iconImage = a1.props.iconImage
        local ImagesResolutionScale = Images.ImagesResolutionScale

        if not iconImage then
            return Vector2.new(0, 0)
        end

        if iconSize then
            return iconSize
        end

        if iconImage.ImageRectSize and ImagesResolutionScale and ImagesResolutionScale > 0 then
            return iconImage.ImageRectSize / ImagesResolutionScale
        end

        return u58
    end

    function a1.onButtonInputBegan(a1_2, a2) -- Line: 117; upvalues: a1 (val)
        if a2.UserInputState == Enum.UserInputState.Begin then
            if a2.UserInputType == Enum.UserInputType.Touch then
                if not a1.state.pressed then
                    a1:setState({pressed = true})
                end
            elseif a2.UserInputType == Enum.UserInputType.MouseButton1
                and not a1.state.pressed then
                a1:setState({pressed = true})
            end
        end
    end

    function a1.onButtonInputEnded() -- Line: 133; upvalues: a1 (val)
        if a1.state.pressed then
            a1:setState({pressed = false})
        end
    end

    function a1.getTextHeights(a1_2) -- Line: 141; upvalues: a1 (val), GetTextSize (upval)
        local iconImage = a1.props.iconImage
        local v1 = a1.getIconSize()
        local buttonText = a1.props.buttonText
        local onActivated = a1.props.onActivated
        local padding = a1.props.padding
        local toastSubtitle = a1.props.toastSubtitle
        local toastTitle = a1.props.toastTitle
        local Font = a1_2.Font
        local Header2 = Font.Header2
        local CaptionBody = Font.CaptionBody
        local v2 = a1.state.containerWidth - padding * 2

        if iconImage then
            v2 = v2 - v1.X - padding
        end

        if buttonText and onActivated and not a1.showCompactToast() then
            v2 = v2 - a1.getButtonDimensions(a1_2).X - a1.getButtonGap()
        end

        local Font_2 = Header2.Font
        local v3 = Header2.RelativeSize * Font.BaseSize
        local v4 = Vector2.new(v2, 10000)
        local v5 = math.max(0, (GetTextSize(toastTitle, v3, Font_2, v4)).Y)
        local v6 = 0

        if toastSubtitle then
            local Font_3 = CaptionBody.Font
            local v7 = CaptionBody.RelativeSize * Font.BaseSize
            local v8 = Vector2.new(v2, 10000)
            v6 = math.max(0, (GetTextSize(toastSubtitle, v7, Font_3, v8)).Y)
        end

        return v6, v5
    end

    function a1.showCompactToast() -- Line: 177; upvalues: a1 (val)
        return a1.state.containerWidth < 400
    end

    function a1.getButtonGap() -- Line: 184; upvalues: UIBloxConfig (upval), a1 (val)
        if UIBloxConfig.useFoundationToastButtonSizing then
            return a1.props.padding
        end

        return 0
    end

    function a1.showPressed() -- Line: 188; upvalues: a1 (val)
        if not a1.props.buttonText and a1.props.onActivated then
            return a1.state.pressed
        end

        return nil
    end

    a1.getButtonDimensions = memoize(function(a1_2)
        -- Line: 196
        -- upvalues: a1 (val), UIBloxConfig (upval), FoundationButtonUtils (upval), Small (upval), GetTextSize (upval)
        local buttonText = a1.props.buttonText
        local onActivated = a1.props.onActivated

        if buttonText and onActivated then
            local useFoundationToastButtonSizing = UIBloxConfig.useFoundationToastButtonSizing
                and UIBloxConfig.useFoundationButton
            local v1 = if not useFoundationToastButtonSizing then
                nil
            else
                FoundationButtonUtils.getFitContentSize(buttonText, Small, a1_2.Tokens)

            if not v1 then
                local Font = a1_2.Font.Header2.Font
                local v2 = a1_2.Font.Header2.RelativeSize * a1_2.Font.BaseSize
                local v3 = if not UIBloxConfig.useFoundationToastButtonSizing then
                    Vector2.new(40, 40)
                else
                    Vector2.new(32, 16)
                v1 = v3 + GetTextSize(buttonText, v2, Font, Vector2.new(1000, 1000))
            end

            if not a1.showCompactToast() then
                return v1
            end

            return Vector2.new(math.min(v1.X, 200), v1.Y)
        end

        return Vector2.new(0, 0)
    end)
end

function v1.render(a1) -- Line: 226; upvalues: withStyle (val), Roact (val)
    local iconImage = a1.props.iconImage
    local u4 = a1.getIconSize()
    local padding = a1.props.padding
    local toastSubtitle = a1.props.toastSubtitle
    local toastTitle = a1.props.toastTitle

    return withStyle(function(a1_2)
        -- Line: 232
        -- upvalues: a1 (val), u4 (val), padding (val), Roact (upval), iconImage (val), toastSubtitle (val)
        -- upvalues: toastTitle (val)
        local v1, v2 = a1.getTextHeights(a1_2)
        local v3 = v2 + v1
        local Y = (a1.getButtonDimensions(a1_2)).Y
        local size = a1.props.size

        if a1.props.fitHeight then
            size = UDim2.new(size.X.Scale, size.X.Offset, 0, (math.max(u4.Y, v3)) + padding * 2 + (if not a1.showCompactToast() then 0 else if not a1.props.buttonText then 0 else if not a1.props.onActivated then 0 else Y + a1.getButtonGap()))
        end

        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local Header2 = Font.Header2
        local CaptionBody = Font.CaptionBody
        local createElement = Roact.createElement
        local v4 = {
            AnchorPoint = a1.props.anchorPoint,
            BackgroundTransparency = 1,
            LayoutOrder = a1.props.layoutOrder,
            Position = a1.props.position,
            Size = size,
            Text = "",
        }

        v4[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 264; upvalues: a1 (upval)
            if a1.state.containerWidth ~= a1_2.AbsoluteSize.X then
                a1:setState({containerWidth = a1_2.AbsoluteSize.X})
            end
        end

        local Activated = Roact.Event.Activated
        v4[Activated] = if a1.props.buttonText then nil else a1.props.onActivated
        v4[Roact.Event.InputBegan] = a1.onButtonInputBegan
        v4[Roact.Event.InputEnded] = a1.onButtonInputEnded
        v4[Roact.Event.TouchSwipe] = a1.props.onTouchSwipe
        v4[Roact.Ref] = a1.containerRef
        local v5 = {
            UISizeConstraint = Roact.createElement("UISizeConstraint", a1.props.sizeConstraint),
        }
        local renderToast = a1.props.renderToast
        local v6 = {
            buttonProps = if not a1.props.buttonText or not a1.props.onActivated then
                nil
            else
                {
                    buttonDimensions = a1.getButtonDimensions(a1_2),
                    buttonText = a1.props.buttonText,
                    onActivated = a1.props.onActivated,
                    buttonType = a1.props.buttonType,
                },
        }
        v6.iconProps = iconImage
            and {
                colorStyle = a1.props.iconColorStyle,
                Image = iconImage,
                Size = UDim2.new(0, u4.X, 0, u4.Y),
            }
            or nil
        v6.iconChildren = a1.props.iconChildren
        v6.isCompact = if not a1.props.buttonText then
            nil
        else
            if not a1.props.onActivated then nil else a1.showCompactToast()
        v6.padding = padding
        v6.pressed = a1.showPressed()
        v6.pressedScale = a1.props.pressedScale
        v6.subtitleTextProps = toastSubtitle
            and {
                colorStyle = Theme.TextEmphasis,
                fontStyle = CaptionBody,
                Size = UDim2.new(1, 0, 0, v1),
                Text = toastSubtitle,
            }
            or nil
        v6.textFrameSize = UDim2.new(1, iconImage and -u4.X - padding or 0, 0, v3)
        v6.titleTextProps = {
            colorStyle = Theme.TextEmphasis,
            fontStyle = Header2,
            Size = UDim2.new(1, 0, 0, v2),
            Text = toastTitle,
        }
        v5.Toast = renderToast(v6)

        return createElement("TextButton", v4, v5)
    end)
end

function v1.didMount(a1) -- Line: 317
    a1:setState({
        containerWidth = a1.containerRef.current and a1.containerRef.current.AbsoluteSize.X or 0,
    })
end

return v1