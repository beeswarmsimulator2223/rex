-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiTile
-- Decompile time: 64.37 ms

local ContentProvider = game:GetService("ContentProvider")
local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local GetInputModeStore = Responsive.GetInputModeStore
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local TextSize = require(Parent.TextSize)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SignalsReact = require(Parent.SignalsReact)
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local HoldDetector = require(Parent.HoldToPlay).HoldDetector
local SduiDefaultTileImage = require(script.Parent.SduiDefaultTileImage)
local useTileHoldAction = require(script.Parent.useTileHoldAction)
local FFlagSduiTileDisableLegacyHover = require(ServerDrivenUi.Flags).FFlagSduiTileDisableLegacyHover
local FFlagSduiGameTileEnableHoverInVR = require(Parent.SharedFlags).FFlagSduiGameTileEnableHoverInVR
local FFlagLuaAppHomePageFirstImageLoadObserver = require(Parent.SharedFlags).FFlagLuaAppHomePageFirstImageLoadObserver
local FFlagSduiPreloadImageClientHint = (require(Parent.SharedFlags)).FFlagSduiPreloadImageClientHint
local FFlagSduiTileThumbnailPadding = require(Parent.SharedFlags).FFlagSduiTileThumbnailPadding
local FFlagLuaAppSduiGameTileFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileFeedback
local FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay = require(Parent.SharedFlags).FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay
local SduiTileInsetImage = require(script.Parent.SduiTileInsetImage)
local u91 = {}
local isRobloxContentUrl = if not FFlagSduiPreloadImageClientHint then
    function(a1) -- Line: 50; types: a1: string
        local v1 = true

        if string.match(a1, "^rbxthumb://") == nil then
            v1 = string.match(a1, "^rbxasset") ~= nil
        end

        return v1
    end
else
    require(Parent.SduiSharedUtilities).isRobloxContentUrl

local function maybeLayoutForButton(a1, a2, a3, a4, a5)
    -- Line: 155
    -- upvalues: React (val), Cryo (val)
    -- types: a1: table, a3: number, a4: number, a5: boolean?
    if a2 ~= nil and not a5 then
        return {
            Content = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            HorizontalFlex = Enum.UIFlexAlignment.None,
                            SortOrder = Enum.SortOrder.Name,
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, a3 or 0),
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            VerticalAlignment = Enum.VerticalAlignment.Bottom,
                        }
                    ),
                    UIPadding = if not (a4 > 0) then
                        nil
                    else
                        React.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, a4),
                                PaddingRight = UDim.new(0, a4),
                                PaddingBottom = UDim.new(0, a4),
                            }
                        ),
                    LeftContent = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.XY,
                        },
                        Cryo.Dictionary.join(
                            {
                                UIFlexItem = React.createElement(
                                    "UIFlexItem",
                                    {FlexMode = Enum.UIFlexMode.Shrink}
                                ),
                            },
                            a1
                        )
                    ),
                    RightContent = a2,
                }
            ),
        }
    end

    return a1
end

local function DirectionalFocusThumbnailOverlay(a1)
    -- Line: 210
    -- upvalues: SignalsReact (val), GetInputModeStore (val), Responsive (val), React (val)
    -- upvalues: getSduiComponentWrapper (val)
    -- types: a1: table
    if (SignalsReact.useSignalState(GetInputModeStore(false).getLastInputType))
        ~= Responsive.Input.Directional then
        return nil
    end

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)},
        {
            Content = React.createElement(
                getSduiComponentWrapper(a1.componentConfig),
                {
                    debugName = "SduiTile.FocusThumbnailOverlay",
                    componentConfig = a1.componentConfig,
                    sduiContext = a1.sduiContext,
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 232
    -- upvalues: React (val), isRobloxContentUrl (val), ContentProvider (val), TextSize (val), useTokens (val)
    -- upvalues: FFlagSduiGameTileEnableHoverInVR (val), GetInputModeStore (val), Responsive (val)
    -- upvalues: FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay (val), useTileHoldAction (val)
    -- upvalues: FFlagLuaAppSduiGameTileFeedback (val), FFlagSduiTileDisableLegacyHover (val), SduiTileInsetImage (val)
    -- upvalues: FFlagSduiTileThumbnailPadding (val), FFlagLuaAppHomePageFirstImageLoadObserver (val)
    -- upvalues: ImageSetLabel (val), SduiDefaultTileImage (val), getSduiComponentWrapper (val)
    -- upvalues: DirectionalFocusThumbnailOverlay (val), maybeLayoutForButton (val), normalizeFontFace (val), Cryo (val)
    -- upvalues: u91 (val), HoldDetector (val)
    -- types: a1: table
    local Color3, backgroundStyle, titleComponent, v1, v2, v3, v4
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local automaticSize = a1.automaticSize
    local size = a1.size
    local zIndex = a1.zIndex
    local position = a1.position
    local backgroundColor3 = a1.backgroundColor3
    local selectionOrder = a1.selectionOrder
    local useLayoutEffect = React.useLayoutEffect
    local v5 = {a1.image}

    useLayoutEffect(
        function() -- Line: 242; upvalues: a1 (val), isRobloxContentUrl (upval), ContentProvider (upval)
            local image = a1.image

            if image and isRobloxContentUrl(image) then
                task.spawn(function() -- Line: 245; upvalues: ContentProvider (upval), image (val)
                    ContentProvider:PreloadAsync({image})
                end)
            end
        end,
        v5
    )

    local v6 = TextSize.getTextSizeStore(false).getTextSizeOffset(false)
    local v7 = useTokens()
    v5 = if not a1.imageAspectRatio then
        a1.imageAspectRatio or 1
    else
        a1.imageAspectRatio ~= 0 and a1.imageAspectRatio or 1
    local v8 = a1.titleLines or 1
    local cornerRadius = a1.cornerRadius or v7.Radius.Medium
    local titleFont = a1.titleFont or v7.Typography.TitleMedium
    local Emphasis = v7.Color.Content.Emphasis
    local v9 = math.ceil(v8 * (titleFont.LineHeight * titleFont.FontSize + v6))
    local v10 = a1.ctaButtonComponent ~= nil
    local v11, u69 = React.useState(false)
    local isContained = a1.isContained

    if a1.backgroundStyle == nil then
        backgroundStyle = v7.Color.Surface.Surface_100
        Color3 = backgroundColor3 or backgroundStyle.Color3
    else
        Color3 = a1.backgroundStyle.Color3
    end

    local containmentPadding = a1.containmentPadding or v7.Padding.Small
    local v12, u101 = React.useState(false)
    local isHovered = if a1.isHovered == nil then v12 else a1.isHovered
    local useCallback = React.useCallback
    local v13 = {a1.onMouseEnter, a1.setCustomConditionState}
    local v14 = useCallback(
        function()
            -- Line: 289
            -- upvalues: FFlagSduiGameTileEnableHoverInVR (upval), GetInputModeStore (upval), Responsive (upval)
            -- upvalues: u101 (val), a1 (val)
            local v1 = if not FFlagSduiGameTileEnableHoverInVR then
                GetInputModeStore(false).getLastInputType(false)
            else
                GetInputModeStore(false).getPreferredInputType(false)

            if v1 == Responsive.Input.Pointer then
                u101(true)

                if a1.onMouseEnter then
                    a1.onMouseEnter()
                    return
                end

                if a1.setCustomConditionState then
                    a1.setCustomConditionState("hovered", true)
                end
            end
        end,
        v13
    )
    local useCallback_2 = React.useCallback
    local v15 = {a1.onMouseLeave, a1.setCustomConditionState}
    local v16 = useCallback_2(
        function() -- Line: 304; upvalues: u101 (val), a1 (val)
            u101(false)

            if a1.onMouseLeave then
                a1.onMouseLeave()
                return
            end

            if a1.setCustomConditionState then
                a1.setCustomConditionState("hovered", false)
            end
        end,
        v15
    )
    local isSelected = nil
    local u132 = nil
    local u135 = nil

    if FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay then
        v1, v2 = React.useState(false)
        isSelected = v1
        u132 = v2
        u135 = a1.isSelected == nil

        if a1.isSelected ~= nil then
            isSelected = a1.isSelected
        end
    end

    local useCallback_3 = React.useCallback
    local v17 = {
        a1.onSelectionGained,
        a1.setCustomConditionState,
        if not FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay then nil else u132,
        if not FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay then nil else u135,
    }
    v1 = useCallback_3(
        function()
            -- Line: 325
            -- upvalues: FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay (upval), u132 (ref), u135 (ref), a1 (val)
            if FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay and u132 and u135 then
                u132(true)
            end

            if a1.onSelectionGained then
                a1.onSelectionGained()
                return
            end

            if a1.setCustomConditionState then
                a1.setCustomConditionState("selected", true)
            end
        end,
        v17
    )
    local useCallback_4 = React.useCallback
    local v18 = {
        a1.onSelectionLost,
        a1.setCustomConditionState,
        if not FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay then nil else u132,
    }
    v2 = useCallback_4(
        function()
            -- Line: 344
            -- upvalues: FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay (upval), u132 (ref), a1 (val)
            if FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay and u132 then
                u132(false)
            end

            if a1.onSelectionLost then
                a1.onSelectionLost()
                return
            end

            if a1.setCustomConditionState then
                a1.setCustomConditionState("selected", false)
            end
        end,
        v18
    )
    local u196 = useTileHoldAction(a1.holdActionConfig, a1.setGuiObject, a1.onActivated)
    v18 = nil
    local v19 = nil
    local v20 = nil

    if FFlagLuaAppSduiGameTileFeedback then
        local u204 = React.useRef(false)
        local useCallback_5 = React.useCallback
        v3 = {a1.onGuiStateChanged}
        v18 = useCallback_5(
            function(...) -- Line: 369; upvalues: u204 (val), a1 (val)
                u204.current = false

                if a1.onGuiStateChanged then
                    a1.onGuiStateChanged(...)
                end
            end,
            v3
        )
        local useCallback_6 = React.useCallback
        v3 = {u196, a1.onActivated}
        v20 = useCallback_6(
            function() -- Line: 377; upvalues: u204 (val), u196 (val), a1 (val)
                if u204.current then
                    u204.current = false
                    return
                end

                if u196 then
                    u196.onActivated()
                    return
                end

                if a1.onActivated then
                    a1.onActivated()
                end
            end,
            v3
        )
        local useCallback_7 = React.useCallback
        v3 = {a1.onTouchLongPress, a1.isDisabled}
        v19 = useCallback_7(
            function() -- Line: 390; upvalues: a1 (val), u204 (val)
                if a1.onTouchLongPress and not a1.isDisabled then
                    local current = u204.current
                    u204.current = true

                    if not current then
                        a1.onTouchLongPress()
                    end
                end
            end,
            v3
        )
    end

    local v21 = nil
    local v22 = nil
    local v23 = nil
    v3 = nil

    if not FFlagSduiTileDisableLegacyHover and a1.enableLegacyHoverState then
        v21 = isHovered
        v22 = a1.containmentPadding or v7.Padding.Medium
        v23 = if not isHovered then nil else UDim2.new(1, v22 * 2, 1, v22 * 2)
        v3 = if not isHovered then nil else UDim2.new(0, -v22, 0, -v22)
    end

    local Transparency = backgroundStyle.Transparency
    local v24 = nil

    if a1.imagePadding ~= nil then
        v24 = React.createElement(
            SduiTileInsetImage,
            {
                image = a1.image,
                imageComponent = a1.imageComponent,
                imagePadding = a1.imagePadding,
                imageCornerRadius = a1.imageCornerRadius or 1000,
                cardCornerRadius = cornerRadius,
                isContained = isContained,
                backgroundStyle = a1.thumbnailBackgroundStyle,
            }
        )
    end

    local createElement_2 = React.createElement
    local v25 = {}
    local Tag = React.Tag
    v25[Tag] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    local tileRef = if not u196 then a1.setGuiObject else u196.tileRef
    v25.ref = tileRef
    v25.Size = v23 or size or UDim2.new(1, 0, 1, 0)
    v25.Position = v3 or position
    v25.AnchorPoint = anchorPoint
    v25.LayoutOrder = layoutOrder
    v25.ZIndex = zIndex
    v25.SelectionImageObject = a1.sduiContext.dependencies.cursors.tileCursor
    v25.Active = if not FFlagLuaAppSduiGameTileFeedback then a1.isDisabled else not a1.isDisabled
    v25.Selectable = if not FFlagLuaAppSduiGameTileFeedback then nil else a1.selectable
    local GuiState = React.Change.GuiState
    v25[GuiState] = if not FFlagLuaAppSduiGameTileFeedback then a1.onGuiStateChanged else v18
    local Activated = React.Event.Activated
    v25[Activated] = if not FFlagLuaAppSduiGameTileFeedback then
        if not u196 then a1.onActivated else u196.onActivated
    else
        v20
    v25[React.Event.MouseEnter] = v14
    v25[React.Event.MouseLeave] = v16
    v25[React.Event.SelectionGained] = v1
    v25[React.Event.SelectionLost] = v2
    local TouchLongPress = React.Event.TouchLongPress
    v25[TouchLongPress] = if not FFlagLuaAppSduiGameTileFeedback then
        nil
    else
        if not a1.onTouchLongPress then nil else v19
    v25.ClipsDescendants = false
    v25.Text = ""
    v25.TextTransparency = 1
    v25.BackgroundTransparency = if isContained then Transparency else if not v21 then 1 else Transparency
    v25.AutoButtonColor = false
    v25.AutomaticSize = automaticSize or Enum.AutomaticSize.Y
    v25.BackgroundColor3 = Color3
    v25.BorderSizePixel = 0
    v25.SelectionOrder = selectionOrder
    local v26 = {
        UIPadding = if FFlagSduiTileDisableLegacyHover or not v21 then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, v22),
                    PaddingRight = UDim.new(0, v22),
                    PaddingTop = UDim.new(0, v22),
                }
            ),
    }
    v26.UICorner = if isContained then
        React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, cornerRadius)}
        )
    else
        if FFlagSduiTileDisableLegacyHover or not v21 then
            nil
        else
            React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, cornerRadius)}
            )
    v26.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, v7.Gap.Medium),
            HorizontalAlignment = if not FFlagSduiTileThumbnailPadding then nil else Enum.HorizontalAlignment.Center,
        }
    )
    local createElement_6 = React.createElement
    local v27 = {}
    local v28 = if not FFlagLuaAppHomePageFirstImageLoadObserver then nil else "observed-image"
    v27[React.Tag] = v28
    v27.BackgroundTransparency = 1
    v27.BorderSizePixel = 0
    local v29 = if not FFlagSduiTileThumbnailPadding or a1.thumbnailPadding == nil then
        UDim2.new(1, 0, 1 / v5, 0)
    else
        UDim2.new(1, a1.thumbnailPadding * -2, 1 / v5, 0)
    v27.Size = v29
    v27.ZIndex = -1
    v27.LayoutOrder = 1
    v27.ClipsDescendants = if not isContained then nil else true
    v27.SizeConstraint = Enum.SizeConstraint.RelativeXX
    v29 = {
        BackgroundImage = if a1.backgroundImageComponent then
            a1.backgroundImageComponent
        else
            if not a1.backgroundImage then
                nil
            else
                React.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        ZIndex = -3,
                        Size = UDim2.new(1, 0, 1, 0),
                        Image = a1.backgroundImage,
                    },
                    {
                        UICorner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, cornerRadius)}
                        ),
                    }
                ),
    }
    v29.Thumbnail = if v24 then
        v24
    else
        if a1.imageComponent then
            a1.imageComponent
        else
            if not a1.image then
                nil
            else
                React.createElement(
                    SduiDefaultTileImage,
                    {
                        image = a1.image,
                        thumbnailBackgroundStyle = a1.thumbnailBackgroundStyle,
                        isContained = isContained,
                        cardCornerRadius = cornerRadius,
                    }
                )
    v29.UIAspectRatioConstraint = React.createElement(
        "UIAspectRatioConstraint",
        {AspectRatio = v5 or 1}
    )
    v29.ThumbnailOverlay = a1.thumbnailOverlayComponent
    v29.OverflowMenu = if not FFlagLuaAppSduiGameTileFeedback then
        nil
    else
        a1.thumbnailOverflowMenuComponent
    v29.HoverOverlay = if not isHovered or v11 then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundColor3 = v7.Color.State.Hover.Color3,
                BackgroundTransparency = v7.Color.State.Hover.Transparency,
                Size = UDim2.new(1, 0, 1, if not isContained then 0 else cornerRadius),
            },
            {
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, cornerRadius)}
                ),
            }
        )
    v29.HoverThumbnailOverlay = if not FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay
        or not isHovered or a1.isDisabled or not a1.hoverThumbnailOverlayComponent then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)},
            {
                Content = React.createElement(
                    getSduiComponentWrapper(a1.hoverThumbnailOverlayComponent),
                    {
                        debugName = "SduiTile.HoverThumbnailOverlay",
                        componentConfig = a1.hoverThumbnailOverlayComponent,
                        sduiContext = a1.sduiContext,
                    }
                ),
            }
        )
    v29.FocusThumbnailOverlay = if not FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay
        or not isSelected
            or isHovered or a1.isDisabled or not a1.focusThumbnailOverlayComponent then
        nil
    else
        React.createElement(
            DirectionalFocusThumbnailOverlay,
            {
                componentConfig = a1.focusThumbnailOverlayComponent,
                sduiContext = a1.sduiContext,
            }
        )
    v26.ImageFrame = createElement_6("Frame", v27, v29)
    local createElement_16 = React.createElement
    v27 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        ZIndex = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
    }
    v28 = {
        UIPadding = if not isContained or v10 then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, containmentPadding),
                    PaddingRight = UDim.new(0, containmentPadding),
                    PaddingBottom = UDim.new(0, containmentPadding),
                }
            ),
    }
    local createElement_18 = React.createElement
    local v30 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.Name,
        HorizontalFlex = Enum.UIFlexAlignment.Fill,
    }
    v28.UIListLayout = createElement_18("UIListLayout", v30)

    if a1.titleComponent then
        titleComponent = a1.titleComponent
    elseif not a1.titleText or a1.titleText == "" then
        titleComponent = nil
    else
        local createElement_19 = React.createElement
        v30 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v9),
            Text = a1.titleText,
            FontFace = normalizeFontFace(titleFont.Font),
            TextSize = titleFont.FontSize,
            TextTransparency = Emphasis.Transparency,
            TextColor3 = Emphasis.Color3,
        }
        v30.TextWrapped = v8 > 1
        v30.TextTruncate = Enum.TextTruncate.SplitWord
        local titleTextXAlignment = a1.titleTextXAlignment or Enum.TextXAlignment.Left
        v30.TextXAlignment = titleTextXAlignment
        v30.TextYAlignment = Enum.TextYAlignment.Top
        v30.AutomaticSize = v10 and Enum.AutomaticSize.X or nil
        titleComponent = createElement_19("TextLabel", v30)
    end

    v28["1_Title"] = titleComponent
    v28["2_Footer"] = if not a1.footerComponent then nil else a1.footerComponent

    if not a1.bottomButtonComponent then
        v4 = nil
    else
        local createElement_20 = React.createElement
        v30 = {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
        }

        v30[React.Event.MouseEnter] = function() -- Line: 621; upvalues: u69 (val)
            if u69 then
                u69(true)
            end
        end

        v30[React.Event.MouseLeave] = function() -- Line: 626; upvalues: u69 (val)
            if u69 then
                u69(false)
            end
        end

        v4 = createElement_20(
            "Frame",
            v30,
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, a1.bottomButtonGap or v7.Gap.Small),
                    }
                ),
                Content = a1.bottomButtonComponent,
            }
        )
    end

    v28["3_BottomButton"] = v4
    v28.Z_3_ExtraOverflow = if FFlagSduiTileDisableLegacyHover
        or not v21 or not a1.renderLegacyHoverState then
        nil
    else
        React.createElement(
            "Frame",
            {ZIndex = -1, Size = UDim2.new(1, 0, 0, 0)},
            {ExtraOverflow = a1.renderLegacyHoverState(v22, Color3, cornerRadius)}
        )
    v26.BottomContent = createElement_16("Frame", v27, (maybeLayoutForButton(v28, a1.ctaButtonComponent, v7.Gap.Small, if not isContained then 0 else containmentPadding, v21)))
    v26.ExtraChildren = if a1.focusNavActionsComponent then
        React.createElement(
            React.Fragment,
            nil,
            Cryo.Dictionary.join(
                a1.children or u91,
                {focusNavActions = a1.focusNavActionsComponent}
            )
        )
    else
        if not a1.children then
            nil
        else
            React.createElement(
                React.Fragment,
                nil,
                Cryo.Dictionary.join(
                    a1.children or u91,
                    {focusNavActions = a1.focusNavActionsComponent}
                )
            )
    v26.HoldDetector = if not u196 then
        nil
    else
        if not u196.holdDetectorProps then
            nil
        else
            React.createElement(HoldDetector, u196.holdDetectorProps)

    return (createElement_2("TextButton", v25, v26))
end)