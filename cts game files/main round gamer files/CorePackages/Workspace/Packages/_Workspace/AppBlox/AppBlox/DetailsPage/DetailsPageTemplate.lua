-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.DetailsPageTemplate
-- Decompile time: 41.27 ms

local AppBlox = script:FindFirstAncestor("AppBlox")
local Parent = AppBlox.Parent
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local withStyle = UIBlox.Core.Style.withStyle
local LoadableImage = UIBlox.App.Loading.LoadableImage
local Images = UIBlox.App.ImageSet.Images
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local getIconSize = UIBlox.App.ImageSet.getIconSize
local getIconSizeUDim2 = UIBlox.App.ImageSet.getIconSizeUDim2
local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local ActionBar = UIBlox.App.Button.ActionBar
local StickyActionBar = require(script.Parent.Parent.StickyActionBar)
local DeviceType = require(Parent.RobloxAppEnums).DeviceType
local useLastInputMode = require(Parent.FocusNavigationUtils).useLastInputMode
local Signal = require(Parent.AppCommonLib).Signal
local getPlatformConfig = require(script.Parent.getPlatformConfig)
local DetailsPageHeader = require(script.Parent.DetailsPageHeader)
local DetailsPageBody = require(script.Parent.DetailsPageBody)
local validateDetailsPageComponentList = require(script.Parent.validateDetailsPageComponentList)
local useAnimateScrollViewToSelection = require(AppBlox.useAnimateScrollViewToSelection)
local getTestId = require(Parent.RoactUtils).getTestId
local FFlagLuaAppFixDetailsPageThumbnailRenderInPhone = require(Parent.SharedFlags).FFlagLuaAppFixDetailsPageThumbnailRenderInPhone
local FFlagLuaAppFixSDPLayout = require(Parent.SharedFlags).FFlagLuaAppFixSDPLayout
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local FFlagLuaAppEdpConsoleMediaGalleryVideo = require(Parent.SharedFlags).FFlagLuaAppEdpConsoleMediaGalleryVideo
local u119 = Roact.PureComponent:extend("DetailsPageTemplate")

local function applyTokenScaling(a1, a2) -- Line: 59; types: a1: number
    return a1 * a2.Stroke.Standard
end

u119.validateProps = t.strictInterface({
    foundationTokens = t.table,
    thumbnailImageUrl = t.optional(t.string),
    thumbnailHeight = t.optional(t.number),
    thumbnailAspectRatio = t.optional(t.Vector2),
    thumbnailShadowHeight = if not FFlagLuaAppFixDetailsPageThumbnailRenderInPhone then nil else t.optional(t.number),
    titleText = t.optional(t.string),
    subTitleText = t.optional(t.string),
    actionBarLabelText = t.optional(t.string),
    renderInfoContent = t.optional(t.callback),
    renderCustomHeader = t.optional(t.callback),
    actionBarProps = t.optional(t.table),
    actionBarWidth = t.optional(t.number),
    actionBarHeight = t.optional(t.number),
    renderActionBarLabelImpressionsDetector = t.optional(t.callback),
    componentList = t.optional(validateDetailsPageComponentList),
    dualPanelBreakpoint = t.optional(t.number),
    sideMargin = t.optional(t.number),
    bodyClipsDescendants = t.optional(t.boolean),
    maxContentWidth = t.optional(t.number),
    startingOffsetPosition = t.optional(t.number),
    headerBarBackgroundHeight = t.optional(t.number),
    onClose = t.callback,
    bannerPlaceholderGradient = t.optional(t.table),
    bannerImageUrl = t.optional(t.string),
    isFullscreen = t.optional(t.boolean),
    renderFullscreenContent = t.optional(t.callback),
    deviceType = t.optional(t.string),
    isMobile = t.optional(t.boolean),
    tokens = t.optional(t.table),
    containerRef = t.optional(t.union(t.table, t.callback)),
    backgroundFrameSize = t.optional(t.UDim2),
    scrollingFrameRef = t.optional(t.table),
    disableScrollingForFocusNav = t.optional(t.boolean),
    gradientHeight = t.optional(t.number),
    backgroundImageTransparency = t.optional(t.number),
    disableBackgroundAspectRatio = t.optional(t.boolean),
    bodyContainerSafeAreaSize = if not FFlagLuaAppFixSDPLayout then nil else t.optional(t.UDim2),
    backgroundImageSize = if not FFlagLuaAppFixSDPLayout then nil else t.optional(t.UDim2),
    headerPadding = if not FFlagLuaAppFixSDPLayout then nil else t.optional(t.number),
    disableStickyActionBar = t.optional(t.boolean),
    hideCloseButton = t.optional(t.boolean),
    backgroundContentOverride = if not FFlagLuaAppEdpConsoleMediaGalleryVideo then nil else t.optional(t.table),
})
u119.defaultProps = {isFullscreen = false, deviceType = DeviceType.Desktop}

local function getHeaderPaddingHeight(a1, a2) -- Line: 173; upvalues: getPlatformConfig (val); types: a2: number
    local v1 = getPlatformConfig(a1.deviceType)
    local headerBarBackgroundHeight = if not a1.headerBarBackgroundHeight then
        v1.headerBarBackgroundHeight * a1.foundationTokens.Stroke.Standard
    else
        a1.headerBarBackgroundHeight

    return a2 - headerBarBackgroundHeight
end

function u119.init(a1) -- Line: 182; upvalues: Roact (val), Signal (val), getPlatformConfig (val), DeviceType (val)
    a1.containerRef = Roact.createRef()
    a1.scrollingFrameRef = a1.props.scrollingFrameRef
    a1.scrolled = false
    a1.scrollViewPositionChangedSignal = Signal.new()
    a1.state = {
        showStickyActionTopBar = false,
        backgroundHeight = 500,
        backgroundComponentPosition = 250,
        containerSize = Vector2.new(500, 500),
    }

    function a1.onContainerSizeChange(a1_2) -- Line: 194; upvalues: a1 (val)
        a1:setState({containerSize = a1_2.AbsoluteSize})
    end

    function a1.onBackgroundComponentFrameSizeChange(a1_2) -- Line: 200; upvalues: a1 (val), getPlatformConfig (upval)
        a1:setState(function(a1, a2) -- Line: 202; upvalues: a1_2 (val), getPlatformConfig (upval)
            local Y = a1_2.AbsoluteSize.Y
            local v1 = getPlatformConfig(a2.deviceType)
            local headerBarBackgroundHeight = if not a2.headerBarBackgroundHeight then
                v1.headerBarBackgroundHeight * a2.foundationTokens.Stroke.Standard
            else
                a2.headerBarBackgroundHeight

            return {
                backgroundHeight = Y,
                backgroundComponentPosition = math.max(0, Y - headerBarBackgroundHeight) / 2,
            }
        end)
    end

    function a1.canvasPositionChange(a1_2)
        -- Line: 213
        -- upvalues: a1 (val), getPlatformConfig (upval), DeviceType (upval)
        a1.scrollViewPositionChangedSignal:fire()

        a1.scrolled = true
        a1:setState(function(a1_3, a2)
            -- Line: 217
            -- upvalues: getPlatformConfig (upval), a1_2 (val), a1 (upval), DeviceType (upval)
            local backgroundHeight = a1_3.backgroundHeight
            local v1 = getPlatformConfig(a2.deviceType)
            local headerBarBackgroundHeight = if not a2.headerBarBackgroundHeight then
                v1.headerBarBackgroundHeight * a2.foundationTokens.Stroke.Standard
            else
                a2.headerBarBackgroundHeight
            local v2 = backgroundHeight - headerBarBackgroundHeight
            local v3 = math.max(0, v2 - a1_2.CanvasPosition.Y) / 2

            if not (v2 < a1_2.CanvasPosition.Y) then
                if a1_3.showStickyActionTopBar == true then
                    return {showStickyActionTopBar = false, backgroundComponentPosition = v3}
                end

                return {backgroundComponentPosition = v3}
            end

            if a1_3.showStickyActionTopBar == false
                and a1.props.deviceType ~= DeviceType.Phone
                and not a1.props.disableStickyActionBar then
                return {showStickyActionTopBar = true}
            end

            return nil
        end)
    end
end

function u119.render(a1)
    -- Line: 254
    -- upvalues: DeviceType (val), getPlatformConfig (val), FFlagLuaAppFixSDPLayout (val), withStyle (val)
    -- upvalues: getIconSize (val), IconSize (val), Roact (val), getIconSizeUDim2 (val), React (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), getTestId (val), IconButton (val), Images (val)
    -- upvalues: LoadableImage (val), StickyActionBar (val), VerticalScrollView (val), DetailsPageHeader (val)
    -- upvalues: FFlagLuaAppFixDetailsPageThumbnailRenderInPhone (val), DetailsPageBody (val), ActionBar (val)
    local backgroundHeight, headerBarBackgroundHeight_2, headerPadding, props, v1
    local u6 = a1.props.deviceType == DeviceType.Phone
    local v2 = getPlatformConfig(a1.props.deviceType)
    local thumbnailHeight = if not a1.props.thumbnailHeight then
        v2.thumbnailHeight * a1.props.foundationTokens.Stroke.Standard
    else
        a1.props.thumbnailHeight
    local headerBarBackgroundHeight = if not a1.props.headerBarBackgroundHeight then
        v2.headerBarBackgroundHeight * a1.props.foundationTokens.Stroke.Standard
    else
        a1.props.headerBarBackgroundHeight
    local sideMargin = if not a1.props.sideMargin then
        v2.sideMargin
    else
        a1.props.sideMargin
    local dualPanelBreakpoint = if not a1.props.dualPanelBreakpoint then
        v2.dualPanelBreakpoint
    else
        a1.props.dualPanelBreakpoint

    if not FFlagLuaAppFixSDPLayout then
        props = a1.props
        backgroundHeight = a1.state.backgroundHeight
        v1 = getPlatformConfig(props.deviceType)
        headerBarBackgroundHeight_2 = if not props.headerBarBackgroundHeight then
            v1.headerBarBackgroundHeight * props.foundationTokens.Stroke.Standard
        else
            props.headerBarBackgroundHeight
        headerPadding = backgroundHeight - headerBarBackgroundHeight_2
    else
        headerPadding = a1.props.headerPadding

        if not headerPadding then
            props = a1.props
            backgroundHeight = a1.state.backgroundHeight
            v1 = getPlatformConfig(props.deviceType)
            headerBarBackgroundHeight_2 = if not props.headerBarBackgroundHeight then
                v1.headerBarBackgroundHeight * props.foundationTokens.Stroke.Standard
            else
                props.headerBarBackgroundHeight
            headerPadding = backgroundHeight - headerBarBackgroundHeight_2
        end
    end

    local backgroundComponentPosition = a1.state.backgroundComponentPosition
    local containerSize = a1.state.containerSize
    local isFullscreen = a1.props.isFullscreen
    local renderFullscreenContent = a1.props.renderFullscreenContent
    local u88 = if u6 then false else if not isFullscreen then false else not not renderFullscreenContent

    return withStyle(function(a1_2)
        -- Line: 278
        -- upvalues: a1 (val), u6 (val), getIconSize (upval), IconSize (upval), headerBarBackgroundHeight (val)
        -- upvalues: Roact (upval), getIconSizeUDim2 (upval), React (upval), FFlagLuaAppAddTestIdsForArrow (upval)
        -- upvalues: getTestId (upval), IconButton (upval), u88 (val), Images (upval), LoadableImage (upval)
        -- upvalues: backgroundComponentPosition (val), FFlagLuaAppFixSDPLayout (upval), containerSize (val)
        -- upvalues: StickyActionBar (upval), VerticalScrollView (upval), headerPadding (val), DetailsPageHeader (upval)
        -- upvalues: thumbnailHeight (val), FFlagLuaAppFixDetailsPageThumbnailRenderInPhone (upval), sideMargin (val)
        -- upvalues: DetailsPageBody (upval), dualPanelBreakpoint (val), renderFullscreenContent (val)
        -- upvalues: ActionBar (upval)
        local v1, v2, v3, v4, v5, v6
        local Theme = a1_2.Theme
        local v7 = a1.props.bannerImageUrl == nil
        local bannerPlaceholderGradient = a1.props.bannerPlaceholderGradient
            or {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Theme.BackgroundMuted.Color),
                    (ColorSequenceKeypoint.new(1, Theme.BackgroundUIDefault.Color)),
                }),
            }
        local v8 = u6 and (getIconSize(IconSize.Large) + 22) / 2 or headerBarBackgroundHeight / 2
        local actionBarProps = u6 and a1.props.actionBarProps
        local createElement = Roact.createElement
        local v9 = {
            Text = "",
            Selectable = false,
            AutoButtonColor = false,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.BackgroundDefault.Color,
            BackgroundTransparency = Theme.BackgroundDefault.Transparency,
            BorderSizePixel = 0,
            ClipsDescendants = true,
        }
        local Ref = Roact.Ref
        local containerRef = if not a1.props.containerRef then
            a1.containerRef
        else
            a1.props.containerRef
        v9[Ref] = containerRef
        v9[Roact.Change.AbsoluteSize] = a1.onContainerSizeChange
        local v10 = {}

        if a1.props.hideCloseButton then
            v1 = nil
        else
            local createElement_2 = Roact.createElement
            v2 = {
                BackgroundTransparency = 1,
                Size = getIconSizeUDim2(IconSize.Large),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 22, 0, v8),
                ZIndex = 2,
            }
            local Tag = React.Tag
            v2[Tag] = if not FFlagLuaAppAddTestIdsForArrow then nil else getTestId("details-close-button")
            v3 = {}
            local createElement_3 = Roact.createElement
            v5 = {size = UDim2.fromScale(1, 1)}
            v6 = u88 and Images["icons/navigation/pushBack"] or Images["icons/navigation/close"]
            v5.icon = v6
            v5.iconColor3 = a1_2.Theme.UIEmphasis.Color
            v5.iconSize = IconSize.Medium
            v5.onActivated = a1.props.onClose
            v5.showBackground = a1.state.showStickyActionTopBar == false
            v5.backgroundColor = a1_2.Theme.BackgroundUIDefault
            v3.CloseButton = createElement_3(IconButton, v5)
            v1 = createElement_2("Frame", v2, v3)
        end

        v10.CloseButtonFrame = v1
        local createElement_4 = Roact.createElement
        v2 = {}
        v2.BackgroundColor3 = Theme.BackgroundMuted.Color
        v2.BackgroundTransparency = Theme.BackgroundMuted.Transparency
        local backgroundFrameSize = if not a1.props.backgroundFrameSize then
            UDim2.fromScale(1, 1)
        else
            a1.props.backgroundFrameSize
        v2.Size = backgroundFrameSize
        v2.AnchorPoint = Vector2.new(0.5, 0)
        v2.Position = UDim2.fromScale(0.5, 0)
        v2[Roact.Change.AbsoluteSize] = a1.onBackgroundComponentFrameSizeChange
        v3 = {}
        v3.GradientPlaceholder = v7 and Roact.createElement("UIGradient", bannerPlaceholderGradient)
            or nil
        v3.UIAspectRatioConstraint = if v7 then
            nil
        else
            if not a1.props.disableBackgroundAspectRatio then
                Roact.createElement(
                    "UIAspectRatioConstraint",
                    {AspectRatio = 1.7777777777777777}
                )
            else
                nil

        if v7 then
            v4 = nil
        else
            local createElement_5 = Roact.createElement
            local v11 = LoadableImage
            v5 = {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0, backgroundComponentPosition),
            }
            local backgroundImageSize = FFlagLuaAppFixSDPLayout and a1.props.backgroundImageSize
                or UDim2.new(0, containerSize.x, 1, 0)
            v5.Size = backgroundImageSize
            v5.Image = a1.props.bannerImageUrl
            v5.ScaleType = Enum.ScaleType.Crop
            v5.BackgroundTransparency = a1.props.backgroundImageTransparency
            v4 = createElement_5(v11, v5) or nil
        end

        v3.BackgroundImage = v4
        v10.BackgroundDetailsFrame = createElement_4("Frame", v2, v3)
        v1 = if a1.state.showStickyActionTopBar then
            Roact.createElement(
                "TextButton",
                {
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, headerBarBackgroundHeight),
                    BackgroundColor3 = Theme.BackgroundUIDefault.Color,
                    BackgroundTransparency = Theme.BackgroundUIDefault.Transparency,
                },
                {
                    StickyActionBar = Roact.createElement(
                        StickyActionBar,
                        {
                            actionBarProps = a1.props.actionBarProps,
                            actionBarWidth = a1.props.actionBarWidth,
                            infoProps = {
                                icon = a1.props.thumbnailImageUrl,
                                title = a1.props.titleText,
                            },
                        }
                    ),
                }
            )
                or nil
        else
            u88
                and not a1.props.disableStickyActionBar
                    and Roact.createElement(
                        "TextButton",
                        {
                            Text = "",
                            AutoButtonColor = false,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, headerBarBackgroundHeight),
                            BackgroundColor3 = Theme.BackgroundUIDefault.Color,
                            BackgroundTransparency = Theme.BackgroundUIDefault.Transparency,
                        },
                        {
                            StickyActionBar = Roact.createElement(
                                StickyActionBar,
                                {
                                    actionBarProps = a1.props.actionBarProps,
                                    actionBarWidth = a1.props.actionBarWidth,
                                    infoProps = {
                                        icon = a1.props.thumbnailImageUrl,
                                        title = a1.props.titleText,
                                    },
                                }
                            ),
                        }
                    )
                or nil
        v10.StickyActionBarFrame = v1
        local createElement_8 = Roact.createElement
        v2 = {
            size = UDim2.fromScale(1, 1),
            canvasSizeY = UDim.new(1, 0),
            useAutomaticCanvasSize = true,
        }
        v2.scrollingEnabled = not a1.props.disableScrollingForFocusNav and not u88
        v2[Roact.Change.CanvasPosition] = a1.canvasPositionChange
        v2.scrollingFrameRef = a1.scrollingFrameRef
        v2.isGamepadFocusable = false
        v2.selectable = false
        v3 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                }
            ),
        }
        v3.Padding = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, headerPadding),
            }
        )
        local createElement_11 = Roact.createElement
        v5 = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        v6 = {}
        v6.Layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
            }
        )
        local createElement_13 = Roact.createElement
        local v12 = {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, headerBarBackgroundHeight),
        }
        local v13 = {}
        local createElement_14 = Roact.createElement
        local v14 = {
            thumbnailImageUrl = a1.props.thumbnailImageUrl,
            thumbnailAspectRatio = a1.props.thumbnailAspectRatio,
            thumbnailHeight = thumbnailHeight,
        }
        v14.thumbnailShadowHeight = if not FFlagLuaAppFixDetailsPageThumbnailRenderInPhone then
            nil
        else
            a1.props.thumbnailShadowHeight
        v14.titleText = a1.props.titleText
        v14.subTitleText = a1.props.subTitleText
        v14.actionBarLabelText = a1.props.actionBarLabelText
        v14.renderInfoContent = a1.props.renderInfoContent
        v14.renderCustomHeader = a1.props.renderCustomHeader
        v14.actionBarProps = if a1.state.showStickyActionTopBar then
            nil
        else
            if a1.props.disableStickyActionBar then
                a1.props.actionBarProps
            else
                if u88 then nil else a1.props.actionBarProps
        v14.actionBarWidth = a1.props.actionBarWidth
        v14.actionBarHeight = a1.props.actionBarHeight
        v14.headerBarBackgroundHeight = headerBarBackgroundHeight
        v14.sideMargin = sideMargin
        v14.maxContentWidth = a1.props.maxContentWidth
        v14.deviceType = a1.props.deviceType
        v14.gradientHeight = a1.props.gradientHeight
        v14.renderActionBarLabelImpressionsDetector = a1.props.renderActionBarLabelImpressionsDetector
        v14.scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal
        v13.DetailsPageHeader = createElement_14(DetailsPageHeader, v14)
        v6.HeaderContainer = createElement_13("Frame", v12, v13)
        local createElement_15 = Roact.createElement
        v12 = {
            LayoutOrder = 2,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0),
            BackgroundColor3 = Theme.BackgroundDefault.Color,
            BackgroundTransparency = Theme.BackgroundDefault.Transparency,
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        v13 = {}
        local createElement_16 = Roact.createElement
        v14 = {BackgroundTransparency = 1}
        local bodyContainerSafeAreaSize = FFlagLuaAppFixSDPLayout and a1.props.bodyContainerSafeAreaSize
            or UDim2.fromOffset(math.min(containerSize.x, containerSize.y * 1.7777777777777777), 0)
        v14.Size = bodyContainerSafeAreaSize
        v14.AnchorPoint = Vector2.new(0.5, 0)
        v14.Position = UDim2.fromScale(0.5, 0)
        v14.AutomaticSize = Enum.AutomaticSize.Y
        local v15 = {}
        local createElement_17 = Roact.createElement
        local v16 = {
            bottomPadding = 100,
            titleText = a1.props.titleText,
            subTitleText = a1.props.subTitleText,
            renderInfoContent = a1.props.renderInfoContent,
            bodyClipsDescendants = a1.props.bodyClipsDescendants,
            componentList = a1.props.componentList,
            dualPanelBreakpoint = dualPanelBreakpoint,
            sideMargin = sideMargin,
            maxContentWidth = a1.props.maxContentWidth,
            deviceType = a1.props.deviceType,
            showPageDetails = u6 and a1.props.renderCustomHeader == nil,
        }
        v15.DetailsPageBody = createElement_17(DetailsPageBody, v16)
        v13.BodyContainerSafeArea = createElement_16("Frame", v14, v15)
        v6.BodyContainer = createElement_15("Frame", v12, v13)
        v3.MainView = createElement_11("Frame", v5, v6)
        v3.MobileActionViewPadding = actionBarProps
            and Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 72)}
            )
        v10.ContentScrollingFrame = createElement_8(VerticalScrollView, v2, v3)
        v1 = u88
            and Roact.createElement(
                "TextButton",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    ClipsDescendants = true,
                    ZIndex = 2,
                    Size = UDim2.new(1, 0, 1, -headerBarBackgroundHeight),
                    Position = UDim2.fromOffset(0, headerBarBackgroundHeight),
                },
                {FullscreenContent = renderFullscreenContent()}
            )
            or nil
        v10.FullscreenFrame = v1
        v10.MobileActionBarFrame = actionBarProps
            and Roact.createElement(
                "TextButton",
                {
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromScale(0, 1),
                    Size = UDim2.new(1, 0, 0, 72),
                    BackgroundColor3 = Theme.BackgroundDefault.Color,
                    BackgroundTransparency = Theme.BackgroundDefault.Transparency,
                },
                {
                    GradientBar = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            LayoutOrder = 1,
                            Size = UDim2.new(1, 0, 0, 24),
                            BackgroundColor3 = Theme.BackgroundDefault.Color,
                            AnchorPoint = Vector2.new(0, 1),
                        },
                        {
                            Gradient = Roact.createElement(
                                "UIGradient",
                                {
                                    Rotation = 270,
                                    Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0.25),
                                        (NumberSequenceKeypoint.new(1, 0.9999)),
                                    }),
                                }
                            ),
                        }
                    ),
                    ActionBar = Roact.createElement(
                        ActionBar,
                        {
                            button = a1.props.actionBarProps.button,
                            icons = a1.props.actionBarProps.icons,
                        }
                    ),
                }
            )

        return createElement("TextButton", v9, v10)
    end)
end

function u119.didMount(a1) -- Line: 528
    if a1.containerRef.current then
        a1.onContainerSizeChange(a1.containerRef.current)
    end
end

function u119.didUpdate(a1) -- Line: 534; upvalues: getPlatformConfig (val)
    local v1 = getPlatformConfig(a1.props.deviceType)

    if a1.scrolled == false and a1.scrollingFrameRef.current then
        local startingOffsetPosition = if not a1.props.startingOffsetPosition then
            v1.startingOffsetPosition
        else
            a1.props.startingOffsetPosition
        local props = a1.props
        local backgroundHeight = a1.state.backgroundHeight
        local v2 = getPlatformConfig(props.deviceType)
        local v3 = math.max(0, backgroundHeight - (if not props.headerBarBackgroundHeight then v2.headerBarBackgroundHeight * props.foundationTokens.Stroke.Standard else props.headerBarBackgroundHeight) - startingOffsetPosition)
        a1.scrollingFrameRef.current.CanvasPosition = Vector2.new(0, v3)
    end
end

return function(a1)
    -- Line: 548
    -- upvalues: React (val), useAnimateScrollViewToSelection (val), useTokens (val), useLastInputMode (val), u119 (val)
    -- upvalues: Cryo (val)
    local v1 = React.useRef(nil)
    useAnimateScrollViewToSelection(v1, 0.4)

    return React.createElement(
        u119,
        Cryo.Dictionary.join(
            a1,
            {
                foundationTokens = useTokens(),
                scrollingFrameRef = v1,
                disableScrollingForFocusNav = useLastInputMode() ~= "Cursor",
            }
        )
    )
end