-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Button.GenericButton
-- Decompile time: 21.55 ms

local RunService = game:GetService("RunService")
local Parent_3 = script.Parent
local Parent_4 = Parent_3.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Cryo = require(Parent_2.Cryo)
local Foundation = require(Parent_2.Foundation)
local EventConnection = (require(Parent_2.ReactUtils)).EventConnection
local Interactable = require(Parent_4.Control.Interactable)
local ControlState = require(Parent_4.Control.Enum.ControlState)
local getContentStyle = require(script.Parent.getContentStyle)
local withStyle = require(Parent.Core.Style.withStyle)
local ImageSetComponent = require(Parent_4.ImageSet.ImageSetComponent)
local Skeleton = Foundation.Skeleton
local IconSize = require(Parent.App.ImageSet.Enum.IconSize)
local getClosestRadius = require(Parent.App.Loading.getClosestRadius)
local getIconSize = require(Parent.App.ImageSet.getIconSize)
local GenericTextLabel = require(Parent_4.Text.GenericTextLabel.GenericTextLabel)
local withAnimation = require(Parent.Core.Animation.withAnimation)
local validateFontInfo = require(Parent_4.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Parent.Core.Style.Validator.validateTypographyInfo)
local HoverButtonBackground = require(Parent_4.Button.HoverButtonBackground)
local StandardButtonSize = require(Parent_3.Enum.StandardButtonSize)
local validateImage = require(Parent_4.ImageSet.Validator.validateImage)
local u104 = Roact.PureComponent:extend("GenericButton")

function u104.init(a1) -- Line: 46; upvalues: ControlState (val), RunService (val), Roact (val)
    a1:setState({
        targetLoadingProgress = 1,
        controlState = ControlState.Initialize,
        absoluteSize = Vector2.new(100, 100),
        isButtonUnfocused = RunService:GetRobloxGuiFocused(),
    })

    function a1.onStateChanged(a1_2, a2) -- Line: 54; upvalues: a1 (val)
        a1:setState({controlState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end

    function a1.onAbsoluteSizeChanged(a1_2) -- Line: 63; upvalues: a1 (val), Roact (upval)
        a1:setState({absoluteSize = a1_2.AbsoluteSize})

        if a1.props[Roact.Change.AbsoluteSize] then
            a1.props[Roact.Change.AbsoluteSize](a1_2)
        end
    end

    function a1.onRobloxGuiFocusedChanged(a1_2) -- Line: 72; upvalues: a1 (val)
        if a1_2 then
            a1:setState({targetLoadingProgress = 1, isButtonUnfocused = true})
            return
        end

        a1:setState({isButtonUnfocused = false})
    end
end

local interface = t.interface
local v1 = {}
v1[ControlState.Default] = t.string
local u110 = interface(v1)
u104.validateProps = t.interface({
    icon = t.optional(validateImage),
    text = t.optional(t.string),
    inputIcon = t.optional(validateImage),
    buttonImage = validateImage,
    fontStyle = t.optional(t.union(t.string, validateFontInfo, validateTypographyInfo)),
    delayedInputImage = t.optional(validateImage),
    buttonStateColorMap = u110,
    contentStateColorMap = t.optional(u110),
    textStateColorMap = t.optional(u110),
    iconStateColorMap = t.optional(u110),
    inputIconStateColorMap = t.optional(u110),
    isDisabled = t.optional(t.boolean),
    isLoading = t.optional(t.boolean),
    isDelayedInput = t.optional(t.boolean),
    isHoverBackgroundEnabled = t.optional(t.boolean),
    hoverImage = t.optional(validateImage),
    enableInputDelayed = t.optional(t.boolean),
    delayInputSeconds = t.optional(t.numberPositive),
    onActivated = t.callback,
    onStateChanged = t.optional(t.callback),
    userInteractionEnabled = t.optional(t.boolean),
    standardSize = t.optional(StandardButtonSize.isEnumValue),
    maxWidth = t.optional(t.numberPositive),
    fitContent = t.optional(t.boolean),
    buttonTextOverride = t.optional(
        t.strictInterface({
            RichText = t.optional(t.boolean),
            Size = t.optional(t.UDim2),
            TextSize = t.optional(t.number),
            TextWrapped = t.optional(t.boolean),
            TextTruncate = t.optional(t.enum(Enum.TextTruncate)),
            TextXAlignment = t.optional(t.enum(Enum.TextXAlignment)),
        })
    ),
    forwardedRef = t.optional(t.union(t.table, t.callback)),
    feedbackType = t.optional(t.string),
})
u104.defaultProps = {
    fontStyle = "Header2",
    isDisabled = false,
    isLoading = false,
    isDelayedInput = false,
    enableInputDelayed = false,
    delayInputSeconds = 3,
    SliceCenter = Rect.new(8, 8, 9, 9),
}

function u104.didMount(a1) -- Line: 198
    a1:setState({
        targetLoadingProgress = if a1.state.isButtonUnfocused then
            1
        else
            if not a1.props.enableInputDelayed then 1 else 0,
    })
end

function u104.render(a1) -- Line: 206; upvalues: withAnimation (val)
    local isDelayedInput = a1.props.isDelayedInput
    local delayInputSeconds = a1.props.delayInputSeconds

    if isDelayedInput and not a1.state.isButtonUnfocused then
        return withAnimation(
            {loadingProgress = a1.state.targetLoadingProgress},
            function(a1_2) -- Line: 219; upvalues: a1 (val)
                return a1:renderButton((math.clamp(a1_2.loadingProgress, 0, 1)))
            end,
            {dampingRatio = 0.8, frequency = 1 / delayInputSeconds}
        )
    end

    if a1.state.isButtonUnfocused then
        return a1:renderButton(1)
    end

    return a1:renderButton()
end

function u104.renderButton(a1, a2)
    -- Line: 239
    -- upvalues: withStyle (val), t (val), u110 (val), getContentStyle (val), ControlState (val)
    -- upvalues: StandardButtonSize (val), Roact (val), Skeleton (val), getClosestRadius (val), getIconSize (val)
    -- upvalues: IconSize (val), ImageSetComponent (val), GenericTextLabel (val), Cryo (val), Interactable (val)
    -- upvalues: HoverButtonBackground (val), EventConnection (val), RunService (val)
    return withStyle(function(a1_2)
        -- Line: 240
        -- upvalues: t (upval), a1 (val), u110 (upval), a2 (val), getContentStyle (upval), ControlState (upval)
        -- upvalues: StandardButtonSize (upval), Roact (upval), Skeleton (upval), getClosestRadius (upval)
        -- upvalues: getIconSize (upval), IconSize (upval), ImageSetComponent (upval), GenericTextLabel (upval)
        -- upvalues: Cryo (upval), Interactable (upval), HoverButtonBackground (upval), EventConnection (upval)
        -- upvalues: RunService (upval)
        local v1, v2, v3, v4, v5, v6, v7, v8, v9
        assert(t.table(a1_2), "Style provider is missing.")

        local controlState = a1.state.controlState
        local text = a1.props.text
        local icon = a1.props.icon
        local inputIcon = a1.props.inputIcon
        local isLoading = a1.props.isLoading
        local isDisabled = a1.props.isDisabled
        local isDelayedInput = a1.props.isDelayedInput
        local userInteractionEnabled = a1.props.userInteractionEnabled
        local buttonImage = a1.props.buttonImage
        local fontStyle = a1.props.fontStyle
        local delayedInputImage = a1.props.delayedInputImage
        local buttonStateColorMap = a1.props.buttonStateColorMap
        local contentStateColorMap = a1.props.contentStateColorMap
        local v10 = a1.props.textStateColorMap or contentStateColorMap
        local v11 = a1.props.iconStateColorMap or contentStateColorMap
        local v12 = a1.props.inputIconStateColorMap or contentStateColorMap
        local Size = a1.props.Size
        local standardSize = a1.props.standardSize
        local v13 = a1.props.maxWidth or 640
        local fitContent = a1.props.fitContent

        if text then
            assert(u110(v10), "textStateColorMap is missing or invalid.")
        end

        if icon then
            assert(u110(v11), "iconStateColorMap is missing or invalid.")
        end

        if inputIcon then
            assert(u110(v12), "inputIconStateColorMap is missing or invalid.")
        end

        if isDelayedInput and delayedInputImage == nil then
            isDelayedInput = false
        end

        if isLoading then
            isDisabled = true
        end

        if isDisabled then
            isDelayedInput = false
        end

        if type(fontStyle) == "string" then
            fontStyle = a1_2.Font[fontStyle]
        end

        local v14 = delayedInputImage

        if a2 == 1 then
            v14 = buttonImage
        end

        if isDelayedInput and a2 ~= 0 then
            userInteractionEnabled = false
        end

        local v15 = getContentStyle(buttonStateColorMap, controlState, a1_2)
        local v16 = text and getContentStyle(v10, controlState, a1_2)
        local v17 = icon and getContentStyle(v11, controlState, a1_2)
        local v18 = inputIcon and getContentStyle(v12, controlState, a1_2)
        local v19 = false

        if controlState == ControlState.Hover then
            v19 = a1.props.isHoverBackgroundEnabled == true
        end

        local hoverImage = a1.props.hoverImage
        local v20 = 5

        if standardSize then
            v1 = nil
            v2 = nil

            if standardSize == StandardButtonSize.Regular then
                v1 = 48
                v20 = 12
                fontStyle = a1_2.Font.Header2
                v2 = false
            elseif standardSize == StandardButtonSize.Small then
                v1 = 36
                v20 = 8
                fontStyle = a1_2.Font.Header2
                v2 = false
            elseif standardSize == StandardButtonSize.XSmall then
                v1 = 28
                v20 = 8
                fontStyle = a1_2.Font.CaptionHeader
                v2 = true
            end

            if fitContent == nil then
                fitContent = v2
            end

            Size = UDim2.new(if not fitContent then 1 else 0, 0, 0, v1)
        end

        if not isLoading then
            local v21
            local X = a1.state.absoluteSize.X

            if standardSize and fitContent then
                X = v13
            end

            v3 = a1.state.absoluteSize.Y - 10
            v4 = X - v20 * 2

            if icon then
                v4 = v4 - (5 + getIconSize(IconSize.Medium))
            end

            v5 = Vector2.new(v4, v3)
            v6 = a1.props[Roact.Children]

            if not v6 then
                v6 = {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 5),
                        }
                    ),
                }
                v7 = icon
                    and Roact.createElement(
                        ImageSetComponent.Label,
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.new(0, getIconSize(IconSize.Medium), 0, getIconSize(IconSize.Medium)),
                            Image = icon,
                            ImageColor3 = v17.Color,
                            ImageTransparency = v17.Transparency,
                        }
                    )
                    or nil
                v6.Icon = v7

                if not text then
                    v7 = nil
                else
                    local createElement_4 = Roact.createElement
                    v8 = GenericTextLabel
                    local join = Cryo.Dictionary.join
                    v21 = {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Text = text,
                        fontStyle = fontStyle,
                        colorStyle = v16,
                        maxSize = v5,
                    }
                    v21.TextWrapped = if not standardSize then nil else false
                    v21.TextTruncate = if not standardSize then nil else Enum.TextTruncate.AtEnd
                    v21.TextXAlignment = if not standardSize then
                        nil
                    else
                        if not icon then nil else Enum.TextXAlignment.Left
                    local buttonTextOverride = a1.props.buttonTextOverride or {}
                    v7 = createElement_4(v8, join(v21, buttonTextOverride)) or nil
                end

                v6.Text = v7
            end

            v1 = v6
            v6 = a1.props[Roact.Children]

            if not v6 then
                v6 = {}
                local createElement_5 = Roact.createElement
                v9 = {
                    BackgroundTransparency = 1,
                    AutomaticSize = if not fitContent then nil else Enum.AutomaticSize.X,
                }
                v21 = if not fitContent then UDim2.fromScale(1, 1) else UDim2.fromScale(0, 1)
                v9.Size = v21
                v6.ButtonMiddleContent = createElement_5("Frame", v9, v1)
                v7 = inputIcon
                    and Roact.createElement(
                        ImageSetComponent.Label,
                        {
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(1, 0.5),
                            Position = UDim2.new(1, -4, 0.5, 0),
                            Size = UDim2.new(0, getIconSize(IconSize.Medium), 0, getIconSize(IconSize.Medium)),
                            Image = inputIcon,
                            ImageColor3 = v18.Color,
                            ImageTransparency = v18.Transparency,
                        }
                    )
                    or nil
                v6.ButtonIcon = v7
            end

            v1 = v6
        else
            v2 = {}
            local createElement = Roact.createElement
            v5 = {}
            v6 = if not standardSize then
                UDim2.new(1, 0, 1, 0)
            else
                UDim2.new(1, v20 * 2, 1, 0)
            v5.Size = v6
            v5.Position = if not standardSize then nil else UDim2.new(0, -v20, 0, 0)
            v5.radius = getClosestRadius(
                {
                    None = a1_2.Tokens.Radius.None,
                    Small = a1_2.Tokens.Radius.Small,
                    Medium = a1_2.Tokens.Radius.Medium,
                    Large = a1_2.Tokens.Size.Size_300,
                    XLarge = a1_2.Tokens.Radius.Large,
                    Circle = a1_2.Tokens.Radius.Circle,
                },
                UDim.new(0, 8)
            )
            v2.isLoadingShimmer = createElement(Skeleton, v5)
            v1 = v2
        end

        local createElement_7 = Roact.createElement
        v3 = Interactable
        local join_2 = Cryo.Dictionary.join
        local props = a1.props
        v6 = {
            forwardedRef = Cryo.None,
            icon = Cryo.None,
            text = Cryo.None,
            inputIcon = Cryo.None,
            buttonImage = Cryo.None,
            fontStyle = Cryo.None,
            delayedInputImage = Cryo.None,
            buttonStateColorMap = Cryo.None,
            contentStateColorMap = Cryo.None,
            textStateColorMap = Cryo.None,
            iconStateColorMap = Cryo.None,
            inputIconStateColorMap = Cryo.None,
            onActivated = Cryo.None,
            isLoading = Cryo.None,
            isHoverBackgroundEnabled = Cryo.None,
            hoverImage = Cryo.None,
            isDelayedInput = Cryo.None,
            enableInputDelayed = Cryo.None,
            delayInputSeconds = Cryo.None,
            standardSize = Cryo.None,
            maxWidth = Cryo.None,
            fitContent = Cryo.None,
            buttonTextOverride = Cryo.None,
        }
        v6[Roact.Children] = Cryo.None
        v6.Size = Size
        v6.AutomaticSize = if not fitContent then nil else Enum.AutomaticSize.X
        v6[Roact.Ref] = a1.props.forwardedRef
        v6.isDisabled = isDisabled
        v6.onStateChanged = a1.onStateChanged
        v6.userInteractionEnabled = userInteractionEnabled
        v6.Image = buttonImage
        v6.ScaleType = Enum.ScaleType.Slice
        v6.ImageColor3 = v15.Color
        v6.ImageTransparency = v15.Transparency
        v6.BackgroundTransparency = 1
        v6.AutoButtonColor = false
        v6[Roact.Event.Activated] = a1.props.onActivated
        v6[Roact.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
        v4 = join_2(props, v6)
        v5 = {}
        v5.UISizeConstraint = if not standardSize or not v13 then
            nil
        else
            Roact.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(v13, (1 / 0))}
            )
        v5.UIPadding = if not standardSize then
            nil
        else
            Roact.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, v20), PaddingRight = UDim.new(0, v20)}
            )
        local createElement_10 = Roact.createElement
        v8 = {
            BackgroundTransparency = 1,
            AutomaticSize = if not fitContent then nil else Enum.AutomaticSize.X,
        }
        v9 = if not fitContent then UDim2.fromScale(1, 1) else UDim2.fromScale(0, 1)
        v8.Size = v9
        v5.ButtonContent = createElement_10("Frame", v8, v1)
        v6 = isDelayedInput
            and Roact.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    ImageTransparency = 0.5,
                    Size = UDim2.new(a2, 0, 1, 0),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    AnchorPoint = Vector2.new(1, 0.5),
                    Image = v14,
                    ImageColor3 = Color3.new(0, 0, 0),
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = a1.props.SliceCenter,
                }
            )
        v5.LoadingImage = v6

        if not v19 then
            v6 = nil
        else
            v7 = HoverButtonBackground
            v6 = Roact.createElement(
                v7,
                {
                    sidePadding = if not standardSize then nil else UDim.new(0, v20),
                    image = hoverImage,
                    sliceCenter = a1.props.SliceCenter,
                }
            )
                or nil
        end

        v5.HoverBackground = v6
        v5.EventConnection = Roact.createElement(
            EventConnection,
            {
                event = RunService.RobloxGuiFocusedChanged,
                callback = a1.onRobloxGuiFocusedChanged,
            }
        )

        return createElement_7(v3, v4, v5)
    end)
end

function u104.didUpdate(a1, a2, a3) -- Line: 522
    if a1.props.enableInputDelayed ~= a2.enableInputDelayed then
        a1:setState({targetLoadingProgress = if not a1.props.enableInputDelayed then 1 else 0})
    end

    if not a1.state.isButtonUnfocused
        and a3.isButtonUnfocused
        and a1.state.targetLoadingProgress == 1
        and a1.props.enableInputDelayed then
        a1:setState({targetLoadingProgress = 0})
    end
end

return Roact.forwardRef(function(a1, a2) -- Line: 540; upvalues: Roact (val), u104 (val), Cryo (val)
    return Roact.createElement(
        u104,
        Cryo.Dictionary.join(
            a1,
            {forwardedRef = a2}
        )
    )
end)