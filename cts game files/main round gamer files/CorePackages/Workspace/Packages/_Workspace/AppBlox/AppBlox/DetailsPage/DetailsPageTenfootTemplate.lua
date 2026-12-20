-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.DetailsPageTenfootTemplate
-- Decompile time: 15.86 ms

local AppBlox = script:FindFirstAncestor("AppBlox")
local Parent = AppBlox.Parent
local Cryo = require(Parent.Cryo)
local AnimatedFlatList = (require(Parent.VirtualizedList)).AnimatedFlatList
local DetailsPageHeader = require(script.Parent.DetailsPageHeader)
local getPlatformConfig = require(script.Parent.getPlatformConfig)
local useDetailsPageRenderItems = require(script.Parent.Hooks.useDetailsPageRenderItems)
local useAnimateFullscreen = require(script.Parent.Hooks.useAnimateFullscreen)
local DetailsPageRenderItem = require(script.Parent.DetailsPageRenderItem)
local Display = require(Parent.Display)
local useSignalState = require(Parent.SignalsReact).useSignalState
local FullscreenFrame = require(AppBlox.FullscreenFrame)
local Signal = (require(Parent.AppCommonLib)).Signal
local UIBlox = require(Parent.UIBlox)
local Overlay = UIBlox.App.Dialog.Overlay
local LoadableImage = UIBlox.App.Loading.LoadableImage

require(Parent.RobloxAppEnums)
require(Parent.ReactOtter)
require(script.Parent.Types)

local React = require(Parent.React)
local FFlagLuaAppEdpConsoleMediaGalleryVideo = require(Parent.SharedFlags).FFlagLuaAppEdpConsoleMediaGalleryVideo
local u86 = {
    itemPadding = 36,
    trailingWhitespace = 3000,
    animationConfig = {dampingRatio = 1, frequency = 3},
    safeAreaSize = Vector2.new(96, 144),
}

return function(a1)
    -- Line: 160
    -- upvalues: u86 (val), Cryo (val), React (val), getPlatformConfig (val), Signal (val), useAnimateFullscreen (val)
    -- upvalues: DetailsPageHeader (val), useDetailsPageRenderItems (val), DetailsPageRenderItem (val)
    -- upvalues: useSignalState (val), Display (val), FullscreenFrame (val)
    -- upvalues: FFlagLuaAppEdpConsoleMediaGalleryVideo (val), LoadableImage (val), Overlay (val)
    -- upvalues: AnimatedFlatList (val)
    -- types: a1: table
    local u33
    local u9 = u86

    if a1.tokens then
        u9 = Cryo.Dictionary.join(u9, a1.tokens)
    end

    local v1, u14 = React.useState(true)
    local useMemo = React.useMemo
    local v2 = {a1.deviceType}
    local v3 = useMemo(
        function() -- Line: 171; upvalues: getPlatformConfig (upval), a1 (val)
            return getPlatformConfig(a1.deviceType)
        end,
        v2
    )
    local u25 = React.useRef(nil)
    v2, u33 = React.useState(Vector2.new(0, 0))
    local v4 = React.useCallback(
        function(a1) -- Line: 177; upvalues: u33 (val); types: a1: userdata
            u33(a1.AbsoluteSize)
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 180; upvalues: u25 (val), u33 (val)
            if u25.current then
                u33(u25.current.AbsoluteSize)
            end
        end,
        {}
    )

    local thumbnailHeight = if not a1.thumbnailHeight then
        v3.thumbnailHeight
    else
        a1.thumbnailHeight
    local headerBarBackgroundHeight = if a1.headerBarBackgroundHeight == nil then
        v3.headerBarBackgroundHeight
    else
        a1.headerBarBackgroundHeight
    local sideMargin = if not a1.sideMargin then v3.sideMargin else a1.sideMargin
    local u61 = React.useMemo(
        function() -- Line: 192; upvalues: Signal (upval)
            return Signal.new()
        end,
        {}
    )
    local isFullscreen = if a1.isFullscreen ~= nil then a1.isFullscreen else false
    local renderFullscreenContent = a1.renderFullscreenContent
    local v5, v6 = useAnimateFullscreen(isFullscreen, renderFullscreenContent, u9.animationConfig)
    local useMemo_3 = React.useMemo
    local v7 = {
        a1.thumbnailImageUrl,
        a1.thumbnailAspectRatio,
        thumbnailHeight,
        a1.titleText,
        a1.subTitleText,
        a1.actionBarLabelText,
        a1.renderInfoContent,
        a1.actionBarProps,
        sideMargin,
        headerBarBackgroundHeight,
        a1.deviceType,
        u9.thumbnailShadowHeight,
        u9.headerGradientHeight,
        u9.thumbnailMargin,
        u9.headerBottomMargin,
        u9.actionBarHeight,
        u9.actionBarWidth,
        a1.actionBarWidth,
        a1.renderActionBarLabelImpressionsDetector,
        u61,
    }
    local u124 = useDetailsPageRenderItems(
        a1.componentList,
        useMemo_3(
            function()
                -- Line: 204
                -- upvalues: React (upval), DetailsPageHeader (upval), a1 (val), thumbnailHeight (val), u61 (val)
                -- upvalues: sideMargin (val), headerBarBackgroundHeight (val), u9 (ref)
                local createElement = React.createElement
                local v1 = DetailsPageHeader
                local v2 = {
                    thumbnailImageUrl = a1.thumbnailImageUrl,
                    thumbnailAspectRatio = a1.thumbnailAspectRatio,
                    thumbnailHeight = thumbnailHeight,
                    titleText = a1.titleText,
                    subTitleText = a1.subTitleText,
                    actionBarLabelText = a1.actionBarLabelText,
                    renderActionBarLabelImpressionsDetector = a1.renderActionBarLabelImpressionsDetector,
                    scrollViewPositionChangedSignal = u61,
                    renderInfoContent = a1.renderInfoContent,
                    actionBarProps = a1.actionBarProps,
                    sideMargin = sideMargin,
                    headerBarBackgroundHeight = headerBarBackgroundHeight,
                    deviceType = a1.deviceType,
                    thumbnailShadowHeight = u9.thumbnailShadowHeight,
                    gradientHeight = u9.headerGradientHeight,
                    actionBarHeight = u9.actionBarHeight,
                }
                local actionBarWidth = a1.actionBarWidth or u9.actionBarWidth
                v2.actionBarWidth = actionBarWidth
                v2.itemPadding = u9.thumbnailMargin
                v2.bottomMargin = u9.headerBottomMargin

                return createElement(v1, v2)
            end,
            v7
        ),
        v2,
        u9.safeAreaSize
    )
    local useCallback_2 = React.useCallback
    local v8 = {u9.itemPadding, u9.safeAreaSize}
    v7 = useCallback_2(
        function(a1) -- Line: 255; upvalues: React (upval), DetailsPageRenderItem (upval), u9 (ref)
            return React.createElement(
                DetailsPageRenderItem,
                {
                    item = a1.item,
                    itemPadding = u9.itemPadding,
                    safeArea = u9.safeAreaSize,
                }
            )
        end,
        v8
    )
    local useCallback_3 = React.useCallback
    local v9 = {u9.itemPadding}
    local v10 = useCallback_3(
        function() -- Line: 263; upvalues: React (upval), u9 (ref)
            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, u9.itemPadding),
                }
            )
        end,
        v9
    )
    local v11 = {u124, u61}
    v8 = React.useCallback(
        function(a1) -- Line: 272; upvalues: u61 (val), u124 (val), u14 (val)
            u61:fire()

            if u124[a1].showCornerGradient == false then
                u14(false)
                return
            end

            u14(true)
        end,
        v11
    )
    v9 = useSignalState(Display.GetDisplayStore().getDeviceSafePadding)

    return (React.createElement(
        FullscreenFrame,
        {
            [React.Change.AbsoluteSize] = v4,
            ["BackgroundTransparency"] = 1,
            ["ref"] = u25,
        },
        {
            BackgroundImage = React.createElement(
                "Frame",
                {ZIndex = 1, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                {
                    BackgroundImage = if not FFlagLuaAppEdpConsoleMediaGalleryVideo then
                        React.createElement(
                            LoadableImage,
                            {
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                Size = UDim2.new(1, 0, 1, 0),
                                Image = a1.bannerImageUrl,
                                ScaleType = Enum.ScaleType.Crop,
                            }
                        )
                    else
                        nil,
                    BackgroundContent = if not FFlagLuaAppEdpConsoleMediaGalleryVideo then
                        nil
                    else
                        if not a1.backgroundContentOverride then
                            React.createElement(
                                LoadableImage,
                                {
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    Size = UDim2.new(1, 0, 1, 0),
                                    Image = a1.bannerImageUrl,
                                    ScaleType = Enum.ScaleType.Crop,
                                }
                            )
                        else
                            a1.backgroundContentOverride,
                }
            ),
            Overlay = React.createElement(
                Overlay,
                {ZIndex = 2, gradientDirection = "topRight", showGradient = v1}
            ),
            Content = React.createElement(
                AnimatedFlatList,
                {
                    animated = true,
                    UNSTABLE_forceSiblingLayoutUpdate = true,
                    overrideAutomaticCanvasSize = false,
                    isSequentiallySelectable = true,
                    onSelectedIndexChanged = v8,
                    initialNumToRender = #u124,
                    data = u124,
                    renderItem = v7,
                    ItemSeparatorComponent = v10,
                    ListFooterComponent = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, u9.trailingWhitespace),
                        }
                    ),
                    ListHeaderComponent = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, u9.safeAreaSize.Y),
                        }
                    ),
                    viewOffset = u9.safeAreaSize.Y,
                    contentContainerStyle = {BackgroundTransparency = 1},
                    style = {
                        BackgroundTransparency = 1,
                        ScrollBarThickness = 0,
                        ScrollingEnabled = true,
                        Selectable = false,
                        ZIndex = 3,
                        Position = UDim2.fromOffset(0, -v9.top),
                        Size = UDim2.new(1, 0, 1, v9.top + v9.bottom),
                        VerticalScrollBarInset = Enum.ScrollBarInset.None,
                    },
                    animationConfig = u9.animationConfig,
                }
            ),
            Fullscreen = React.createElement(
                "CanvasGroup",
                {
                    BorderSizePixel = 0,
                    ZIndex = 4,
                    Size = UDim2.fromScale(1, 1),
                    GroupTransparency = v6,
                },
                {FullscreenContent = if not v5 then nil else renderFullscreenContent()}
            ),
        }
    ))
end