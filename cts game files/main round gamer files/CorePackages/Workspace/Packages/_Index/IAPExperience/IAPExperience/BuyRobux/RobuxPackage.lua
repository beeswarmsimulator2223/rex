-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.BuyRobux.RobuxPackage
-- Decompile time: 18.96 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local LocalizationService = game:GetService("LocalizationService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local Roact = require(Parent_2.Roact)
local React = require(Parent_2.React)
local UIBlox = require(Parent_2.UIBlox)
local Foundation = require(Parent_2.Foundation)
local Skeleton = Foundation.Skeleton
local useTokens = Foundation.Hooks.useTokens
local useStyleMetadata = UIBlox.Core.Style.useStyleMetadata
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local withStyle = UIBlox.Core.Style.withStyle
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local useCursor = UIBlox.App.SelectionCursor.useCursor
local RoactGamepad = require(Parent_2.RoactGamepad)
local RoactFitComponents = require(Parent_2.RoactFitComponents)
local FitFrameHorizontal = RoactFitComponents.FitFrameHorizontal
local FitTextLabel = RoactFitComponents.FitTextLabel
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local FFlagBuyRobuxPageFitToViewport = require(Parent.Flags.FFlagBuyRobuxPageFitToViewport)
local formatNumber = require(Parent.Utility.formatNumber)
local u72 = Images["icons/common/robux"]
local u76 = Vector2.new(397, 440)
local u77 = {}
local u82 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function renderWithProviders(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 83
    -- upvalues: FFlagBuyRobuxPageFitToViewport (val), Roact (val), u76 (val), Skeleton (val), formatNumber (val)
    -- upvalues: LocalizationService (val), u77 (val), TextService (val), RoactGamepad (val), ImageSetButton (val)
    -- upvalues: ImageSetLabel (val), FitFrameHorizontal (val), u72 (val), FitTextLabel (val)
    -- types: a1: table
    local createElement_28, v1, v2, v3
    local fitToViewport = FFlagBuyRobuxPageFitToViewport and a1.fitToViewport

    if a1.robuxAmount == nil then
        local createElement = Roact.createElement
        v1 = {BackgroundTransparency = 1}
        v2 = if not fitToViewport then
            UDim2.new(0, a1.scale * 404, 0, a1.scale * 448)
        else
            UDim2.fromScale(0, 0.9)
        v1.Size = v2
        v1.LayoutOrder = if not fitToViewport then nil else a1.layoutOrder

        return createElement(
            "Frame",
            v1,
            {
                AspectRatio = if not fitToViewport then
                    nil
                else
                    Roact.createElement(
                        "UIAspectRatioConstraint",
                        {
                            AspectRatio = 0.9017857142857143,
                            AspectType = Enum.AspectType.ScaleWithParentSize,
                            DominantAxis = Enum.DominantAxis.Height,
                        }
                    ),
                SizeConstraint = fitToViewport and Roact.createElement(
                    "UISizeConstraint",
                    {MaxSize = u76}
                ),
                ShimmerPanel = Roact.createElement(
                    Skeleton,
                    {Size = UDim2.new(1, 0, 1, 0)}
                ),
            }
        )
    end

    local Theme = a3.Theme
    local Font = a3.Font
    v1 = a1.scale * 64
    v2 = formatNumber(LocalizationService.RobloxLocaleId, a1.robuxAmount)
    local X = 0

    if fitToViewport then
        local v4 = ("%*|%*"):format(v2, v1)
        X = u77[v4]

        if X == nil then
            X = TextService:GetTextSize(v2, v1, Font.Title.Font, (Vector2.new(10000, 10000))).X
            u77[v4] = X
        end
    end

    local Color3_2 = a6.Color.Surface.Surface_100.Color3

    if a1.selected then
        Color3_2 = Color3_2:Lerp(a6.Color.Surface.Surface_200.Color3, 0.5)
    end

    local createElement_5 = Roact.createElement
    local v5 = RoactGamepad.Focusable[ImageSetButton]
    local v6 = {
        LayoutOrder = a1.layoutOrder,
        BackgroundColor3 = Theme.UIEmphasis.Color,
        BackgroundTransparency = Theme.UIEmphasis.Transparency,
    }
    local v7 = if not fitToViewport then
        UDim2.new(0, a1.scale * 404, 0, a1.scale * 448)
    else
        UDim2.fromScale(0, 0.9)
    v6.Size = v7
    v6.Image = nil
    v6.SelectionImageObject = a4
    v6[Roact.Ref] = a1.forwardRef
    v6.NextSelectionUp = nil
    v6.NextSelectionDown = nil
    v6.NextSelectionLeft = a1.nextSelectionLeft
    v6.NextSelectionRight = a1.nextSelectionRight
    v6.inputBindings = {
        Activated = if a1.onActivated == nil then
            nil
        else
            RoactGamepad.Input.onBegin(
                Enum.KeyCode.ButtonA,
                function() -- Line: 163; upvalues: a1 (val)
                    a1.onActivated(a1.packageId)
                end
            ),
    }

    v6[Roact.Event.Activated] = function() -- Line: 168; upvalues: a1 (val)
        a1.onActivated(a1.packageId)
    end

    v6[Roact.Event.MouseMoved] = function() -- Line: 171; upvalues: a1 (val)
        a1.onHover(a1.forwardRef, true)
    end

    v6[Roact.Event.MouseEnter] = function() -- Line: 174; upvalues: a1 (val)
        a1.onHover(a1.forwardRef, true)
    end

    v6[Roact.Event.MouseLeave] = function() -- Line: 177; upvalues: a1 (val)
        a1.onHover(a1.forwardRef, false)
    end

    v6[Roact.Event.SelectionGained] = function() -- Line: 180; upvalues: a1 (val)
        a1.onSelect(a1.forwardRef)
    end

    v7 = {
        AspectRatio = if not fitToViewport then
            nil
        else
            Roact.createElement(
                "UIAspectRatioConstraint",
                {
                    AspectRatio = 0.9017857142857143,
                    AspectType = Enum.AspectType.ScaleWithParentSize,
                    DominantAxis = Enum.DominantAxis.Height,
                }
            ),
    }
    v7.SizeConstraint = fitToViewport and Roact.createElement(
        "UISizeConstraint",
        {MaxSize = u76}
    )
    v7.Corner = Roact.createElement(
        "UICorner",
        {CornerRadius = UDim.new(0, 8)}
    )
    local createElement_9 = Roact.createElement
    local v8 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3_2,
        Size = UDim2.new(1, -3, 1, -3),
    }
    local v9 = {
        Corner = Roact.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
    }
    local createElement_11 = Roact.createElement
    local v10 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)}
    local v11 = {}
    local createElement_12 = Roact.createElement
    local v12 = {}
    local v13 = if not fitToViewport then
        UDim.new(0, a1.scale * 24)
    else
        UDim.new(0.05, 0)
    v12.PaddingTop = v13
    v12.PaddingBottom = if not fitToViewport then nil else UDim.new(0.05, 0)
    v11.Padding = createElement_12("UIPadding", v12)
    v11[1] = (Roact.createElement(
        "UIListLayout",
        {
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, if not fitToViewport then a1.scale * 17.5 else 10),
        }
    ))
    local createElement_14 = Roact.createElement
    v12 = {LayoutOrder = 1, BackgroundTransparency = 1}
    v13 = if not fitToViewport then
        UDim2.fromOffset(a1.scale * 192, a1.scale * 192)
    else
        UDim2.fromScale(1, 0.5)
    v12.Size = v13
    v12.AnchorPoint = Vector2.new(0.5, 0.5)
    v13 = {
        AspectRatio = fitToViewport
            and Roact.createElement(
                "UIAspectRatioConstraint",
                {
                    AspectRatio = 1,
                    AspectType = Enum.AspectType.FitWithinMaxSize,
                    DominantAxis = Enum.DominantAxis.Width,
                }
            ),
    }
    v13.FlexItem = fitToViewport
        and Roact.createElement(
            "UIFlexItem",
            {FlexMode = Enum.UIFlexMode.Fill}
        )
    local createElement_17 = Roact.createElement
    local v14 = {}
    local v15 = if fitToViewport then
        UDim2.fromScale(1, 1)
    else
        if not a1.selected then
            UDim2.fromOffset(a1.scale * 192, a1.scale * 192)
        else
            UDim2.fromOffset(a1.scale * 192 * 1.6, a1.scale * 192 * 1.6)
    v14.Size = v15
    local v16 = if not fitToViewport then nil else a7
    v14[Roact.Ref] = v16
    v15 = if not a1.selected then
        UDim2.new(0.5, 0, 0.5, 0)
    else
        if fitToViewport then UDim2.new(0.5, 0, 0.5, 0) else UDim2.new(0.5, 0, 0.3, 0)
    v14.Position = v15
    v14.AnchorPoint = Vector2.new(0.5, 0.5)
    v14.BackgroundTransparency = 1
    v14.Image = a1.robuxImage
    v14.ImageTransparency = 0
    v13.RobuxImage = createElement_17(ImageSetLabel, v14)
    v11.RobuxImageFrame = createElement_14("Frame", v12, v13)
    local createElement_18 = Roact.createElement
    v12 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        height = if not fitToViewport then UDim.new(0, v1) else nil,
        Size = if not fitToViewport then nil else UDim2.fromScale(1, 0.18),
        contentPadding = if not fitToViewport then UDim.new(0, 0) else nil,
        FillDirection = if not fitToViewport then Enum.FillDirection.Horizontal else nil,
        VerticalAlignment = if not fitToViewport then Enum.VerticalAlignment.Center else nil,
    }
    v13 = {
        SizeConstraint = fitToViewport
            and Roact.createElement(
                "UISizeConstraint",
                {MinSize = Vector2.new(0, 40), MaxSize = Vector2.new((1 / 0), 64)}
            ),
        Layout = fitToViewport
            and Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
    }
    local createElement_21 = Roact.createElement
    v14 = {LayoutOrder = 1, BackgroundTransparency = 1}
    v15 = if not fitToViewport then UDim2.new(0, v1, 0, v1) else UDim2.fromScale(0, 1)
    v14.Size = v15
    v14.Image = u72
    v14.ImageColor3 = Theme.TextEmphasis.Color
    v14.ImageTransparency = Theme.TextEmphasis.Transparency
    v13.Icon = createElement_21(
        ImageSetLabel,
        v14,
        if not fitToViewport then
            nil
        else
            {
                AspectRatio = Roact.createElement(
                    "UIAspectRatioConstraint",
                    {
                        AspectRatio = 1,
                        AspectType = Enum.AspectType.ScaleWithParentSize,
                        DominantAxis = Enum.DominantAxis.Height,
                    }
                ),
            }
    )
    v13.RobuxAmountText = Roact.createElement(
        if not fitToViewport then FitTextLabel else "TextLabel",
        {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            width = if not fitToViewport then FitTextLabel.Width.FitToText else nil,
            Size = if not fitToViewport then nil else UDim2.fromScale(0, 1),
            TextScaled = if not fitToViewport then nil else true,
            Text = if not fitToViewport then v2 else string.gsub(v2, " ", " "),
            Font = Font.Title.Font,
            TextColor3 = Theme.TextEmphasis.Color,
            TextTransparency = Theme.TextEmphasis.Transparency,
            TextSize = v1,
        },
        {
            AspectRatio = fitToViewport
                and Roact.createElement(
                    "UIAspectRatioConstraint",
                    {
                        AspectRatio = X * 1.04 / v1,
                        AspectType = Enum.AspectType.ScaleWithParentSize,
                        DominantAxis = Enum.DominantAxis.Height,
                    }
                ),
        }
    )
    v11.RobuxAmount = createElement_18(if not fitToViewport then FitFrameHorizontal else "Frame", v12, v13)
    local createElement_25 = Roact.createElement
    v12 = {
        LayoutOrder = 3,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        width = if not fitToViewport then FitTextLabel.Width.FitToText else nil,
        Size = if not fitToViewport then nil else UDim2.fromScale(1, 0.18),
        TextScaled = if not fitToViewport then nil else true,
        TextWrapped = if not fitToViewport then nil else true,
        Text = a1.currencyAmountStr,
        Font = Font.Header1.Font,
        TextColor3 = Theme.TextEmphasis.Color,
        TextTransparency = Theme.TextEmphasis.Transparency,
        TextSize = a1.scale * 32,
    }
    v11.CurrencyAmmountText = createElement_25(
        if not fitToViewport then FitTextLabel else "TextLabel",
        v12,
        {
            SizeConstraint = fitToViewport
                and Roact.createElement(
                    "UISizeConstraint",
                    {MinSize = Vector2.new(0, 40), MaxSize = Vector2.new((1 / 0), 64)}
                ),
            Padding = fitToViewport
                and Roact.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0.25, 0),
                        PaddingBottom = UDim.new(0.25, 0),
                    }
                ),
        }
    )

    if fitToViewport then
        createElement_28 = Roact.createElement
        v12 = {LayoutOrder = 4, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5)}
        v12.width = if not fitToViewport then FitTextLabel.Width.FitToText else nil
        v12.Size = if not fitToViewport then nil else UDim2.fromScale(1, 0.09)
        v12.TextScaled = if not fitToViewport then nil else true
        v12.TextWrapped = if not fitToViewport then nil else true
        v12.Text = if not fitToViewport then
            a2.moreRobux
        else
            if a1.robuxMoreAmount ~= nil then a2.moreRobux else ""
        v12.Font = Font.Header2.Font
        v12.TextColor3 = Theme.TextEmphasis.Color
        v12.TextTransparency = Theme.TextEmphasis.Transparency
        v12.TextSize = a1.scale * 32
        v3 = createElement_28(
            if not fitToViewport then FitTextLabel else "TextLabel",
            v12,
            {
                SizeConstraint = fitToViewport
                    and Roact.createElement(
                        "UISizeConstraint",
                        {MinSize = Vector2.new(0, 22), MaxSize = Vector2.new((1 / 0), 40)}
                    ),
                Padding = fitToViewport
                    and Roact.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0.1, 0),
                            PaddingBottom = UDim.new(0.1, 0),
                        }
                    ),
                Gradient = Roact.createElement(
                    "UIGradient",
                    {
                        Rotation = 0,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 251, 103)),
                            (ColorSequenceKeypoint.new(1, Color3.fromRGB(243, 185, 34))),
                        }),
                    }
                ),
            }
        )
            or nil
    elseif not a1.robuxMoreAmount then
        v3 = nil
    else
        createElement_28 = Roact.createElement
        v12 = {LayoutOrder = 4, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5)}
        v12.width = if not fitToViewport then FitTextLabel.Width.FitToText else nil
        v12.Size = if not fitToViewport then nil else UDim2.fromScale(1, 0.09)
        v12.TextScaled = if not fitToViewport then nil else true
        v12.TextWrapped = if not fitToViewport then nil else true
        v12.Text = if not fitToViewport then
            a2.moreRobux
        else
            if a1.robuxMoreAmount ~= nil then a2.moreRobux else ""
        v12.Font = Font.Header2.Font
        v12.TextColor3 = Theme.TextEmphasis.Color
        v12.TextTransparency = Theme.TextEmphasis.Transparency
        v12.TextSize = a1.scale * 32
        v3 = createElement_28(
            if not fitToViewport then FitTextLabel else "TextLabel",
            v12,
            {
                SizeConstraint = fitToViewport
                    and Roact.createElement(
                        "UISizeConstraint",
                        {MinSize = Vector2.new(0, 22), MaxSize = Vector2.new((1 / 0), 40)}
                    ),
                Padding = fitToViewport
                    and Roact.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0.1, 0),
                            PaddingBottom = UDim.new(0.1, 0),
                        }
                    ),
                Gradient = Roact.createElement(
                    "UIGradient",
                    {
                        Rotation = 0,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 251, 103)),
                            (ColorSequenceKeypoint.new(1, Color3.fromRGB(243, 185, 34))),
                        }),
                    }
                ),
            }
        )
            or nil
    end

    v11.MoreText = v3
    v9.MiddleContent = createElement_11("Frame", v10, v11)
    v7.Outline = createElement_9("Frame", v8, v9)

    return createElement_5(v5, v6, v7)
end

return function(a1)
    -- Line: 402
    -- upvalues: useCursor (val), useTokens (val), useStyleMetadata (val), React (val)
    -- upvalues: FFlagBuyRobuxPageFitToViewport (val), TweenService (val), u82 (val), Roact (val)
    -- upvalues: MultiTextLocalizer (val), formatNumber (val), LocalizationService (val), withStyle (val)
    -- upvalues: renderWithProviders (val)
    -- types: a1: table
    local u6 = useCursor(UDim.new(0, 8))
    local u8 = useTokens()
    local ThemeName = useStyleMetadata().ThemeName
    local u15 = React.useRef(nil)
    local fitToViewport = FFlagBuyRobuxPageFitToViewport

    if fitToViewport then
        fitToViewport = a1.fitToViewport
    end

    local useEffect = React.useEffect
    local v1 = {}
    local selected = a1.selected
    local v2 = a1.robuxAmount ~= nil
    v1[1] = selected
    v1[2] = fitToViewport
    v1[3] = v2

    useEffect(
        function() -- Line: 411; upvalues: u15 (val), fitToViewport (val), a1 (val), TweenService (upval), u82 (upval)
            local current = u15.current

            if fitToViewport and current ~= nil then
                local v1 = if not a1.selected then 1 else 1.2
                local v2 = UDim2.fromScale(v1, v1)

                if current.Size == v2 then
                    return nil
                end

                local u21 = TweenService:Create(
                    current,
                    u82,
                    {Size = v2}
                )
                u21:Play()

                return function() -- Line: 423; upvalues: u21 (val)
                    u21:Cancel()
                end
            end

            return nil
        end,
        v1
    )

    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                moreRobux = {
                    key = "IAPExperience.BuyRobux.Text.MoreRobux2",
                    params = {
                        robux = formatNumber(LocalizationService.RobloxLocaleId, a1.robuxMoreAmount or 0),
                    },
                },
            },
            render = function(a1_2)
                -- Line: 438
                -- upvalues: withStyle (upval), a1 (val), renderWithProviders (upval), u6 (val), ThemeName (val)
                -- upvalues: u8 (val), u15 (val)
                -- types: a1_2: table
                return withStyle(function(a1_3)
                    -- Line: 439
                    -- upvalues: a1 (upval), renderWithProviders (upval), a1_2 (val), u6 (upval), ThemeName (upval)
                    -- upvalues: u8 (upval), u15 (upval)
                    if a1.scale == nil then
                        a1.scale = 0.65
                    end

                    return renderWithProviders(a1, a1_2, a1_3, u6, ThemeName, u8, u15)
                end)
            end,
        }
    )
end