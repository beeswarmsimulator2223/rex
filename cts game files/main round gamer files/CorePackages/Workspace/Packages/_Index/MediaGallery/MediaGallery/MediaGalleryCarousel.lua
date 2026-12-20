-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.MediaGalleryCarousel
-- Decompile time: 34.37 ms

local UserInputService = game:GetService("UserInputService")
local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local CursorType = Foundation.Enums.CursorType
local AppCommonLib = require(Parent.AppCommonLib)
local Signal = AppCommonLib.Signal
local FFlagLuaAppMediaGalleryGamepadSupport = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppEdpMomentVideo = require(Parent.SharedFlags).FFlagLuaAppEdpMomentVideo
local FFlagLuaAppVideoPlayerTrimAndMusic = require(Parent.SharedFlags).FFlagLuaAppVideoPlayerTrimAndMusic
local Responsive = require(Parent.Responsive)
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local useLastInput = Responsive.useLastInput
local FFlagLuaAppMediaGalleryHideScrollArrowsOnTouch = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryHideScrollArrowsOnTouch
local FFlagLuaAppMediaGalleryPageIndicatorOpacity = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryPageIndicatorOpacity
local useGamepadSupports = require(Parent.RoactUtils).Hooks.useGamepadSupports
local u62 = game:DefineFastFlag("LuaAppMediaGalleryGamepadSupportsPagingIcons", false)
local u66 = if not FFlagLuaAppMediaGalleryGamepadSupport then
    {Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1}
else
    {Enum.KeyCode.ButtonL2, Enum.KeyCode.ButtonR2}
local u69 = {Enum.KeyCode.ButtonR3}
local CarouselScrollButtons = (require(Parent.CollectionViews)).CarouselScrollButtons
local VideoUtils = require(Parent.VideoUtils)
local VideoPlaybackCoordinator = VideoUtils.VideoPlaybackCoordinator
local RoundIconButton = VideoUtils.RoundIconButton
local enableAudioPlaybackInApp = require(Parent.MediaPlayback).enableAudioPlaybackInApp
local MediaGalleryPageIndicators = require(MediaGallery.MediaGalleryPageIndicators)
local MediaGalleryConstants = require(MediaGallery.MediaGalleryConstants)

require(MediaGallery.MediaGalleryTypes)

local MediaGalleryImageItem = require(MediaGallery.MediaGalleryImageItem)
local MediaGalleryVideoItem = require(MediaGallery.MediaGalleryVideoItem)
local isYouTubeVideo = require(MediaGallery.isYouTubeVideo)
local isValidIdentifier = require(MediaGallery.isValidIdentifier)
local useSnapScroll = require(MediaGallery.Hooks.useSnapScroll)
local useAutoAdvance = require(MediaGallery.Hooks.useAutoAdvance)
local useTouchDragScroll = require(MediaGallery.Hooks.useTouchDragScroll)
local useCarouselGamepadInput = require(MediaGallery.Hooks.useCarouselGamepadInput)
local isAudioPlaybackAllowedForDevice = require(MediaGallery.isAudioPlaybackAllowedForDevice)
local FFlagLuaAppVideoLoadFailureFallback = (require(Parent.SharedFlags)).FFlagLuaAppVideoLoadFailureFallback
local SLIDING_WINDOW_SIZE = MediaGalleryConstants.SLIDING_WINDOW_SIZE

local function getVisibleIndices(a1, a2)
    -- Line: 65
    -- upvalues: SLIDING_WINDOW_SIZE (val)
    -- types: a1: number, a2: number
    local v1
    local v2 = {}
    local v3, v4 = a2, a1

    for i = 1, SLIDING_WINDOW_SIZE do
        v1 = v3 + i - math.floor(SLIDING_WINDOW_SIZE / 2) - 1

        if v1 >= 1 and v1 <= v4 then
            table.insert(v2, v1)
        end
    end

    return v2
end

return React.memo(function(a1)
    -- Line: 128
    -- upvalues: useTokens (val), MediaGalleryConstants (val), React (val), isValidIdentifier (val)
    -- upvalues: isYouTubeVideo (val), isAudioPlaybackAllowedForDevice (val), enableAudioPlaybackInApp (val)
    -- upvalues: useSnapScroll (val), getVisibleIndices (val), Signal (val), VideoPlaybackCoordinator (val)
    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (val), useAutoAdvance (val)
    -- upvalues: FFlagLuaAppVideoLoadFailureFallback (val), useBreakpointXOrSmaller (val), Responsive (val)
    -- upvalues: useLastInput (val), AppCommonLib (val), u62 (val), useGamepadSupports (val), u66 (val)
    -- upvalues: FFlagLuaAppMediaGalleryHideScrollArrowsOnTouch (val), u69 (val), useCursor (val), CursorType (val)
    -- upvalues: useCarouselGamepadInput (val), useTouchDragScroll (val), FFlagLuaAppEdpMomentVideo (val)
    -- upvalues: FFlagLuaAppVideoPlayerTrimAndMusic (val), MediaGalleryVideoItem (val), MediaGalleryImageItem (val)
    -- upvalues: UserInputService (val), MediaGalleryPageIndicators (val)
    -- upvalues: FFlagLuaAppMediaGalleryPageIndicatorOpacity (val), CarouselScrollButtons (val), RoundIconButton (val)
    -- types: a1: table
    local Pointer, v1, v2, v3, v4, v5, v6, v7
    local v8 = useTokens()
    local itemPadding = a1.itemPadding or v8.Padding.Medium
    local aspectRatio = a1.aspectRatio

    if not aspectRatio then
        aspectRatio = MediaGalleryConstants.ITEM_ASPECT_RATIO
    end

    local cornerRadius = a1.cornerRadius or v8.Radius.Medium
    local v9 = #a1.items
    local useMemo = React.useMemo
    local v10 = {a1.items}
    local u24 = useMemo(
        function() -- Line: 135; upvalues: a1 (val), isValidIdentifier (upval), isYouTubeVideo (upval)
            for i, j in a1.items do
                if isValidIdentifier(j.videoId) and not isYouTubeVideo(j.assetTypeId) then
                    return true
                end
            end

            return false
        end,
        v10
    )
    local v11 = {u24}

    React.useEffect(
        function()
            -- Line: 144
            -- upvalues: u24 (val), isAudioPlaybackAllowedForDevice (upval), enableAudioPlaybackInApp (upval)
            if u24 and isAudioPlaybackAllowedForDevice() then
                task.delay(0, enableAudioPlaybackInApp)
            end
        end,
        v11
    )

    local useCallback = React.useCallback
    v11 = {a1.onMediaChanged}
    local u1504 = useSnapScroll({
        itemCount = v9,
        itemPadding = itemPadding,
        springConfig = MediaGalleryConstants.SPRING_CONFIG,
        targetIndex = a1.startIndex,
        onScrollComplete = useCallback(
            function(a1_2, a2) -- Line: 150; upvalues: a1 (val); types: a1_2: number, a2: boolean?
                if a1.onMediaChanged then
                    a1.onMediaChanged(a1_2, a2)
                end
            end,
            v11
        ),
    })
    v11 = getVisibleIndices(v9, u1504.currentIndex)
    local u1679 = React.useMemo(
        function() -- Line: 167; upvalues: Signal (upval)
            return Signal.new()
        end,
        {}
    )
    local v12 = React.useMemo(
        function() -- Line: 170; upvalues: Signal (upval)
            return Signal.new()
        end,
        {}
    )
    local v13, v14 = React.useState(true)
    local u1738, v15 = React.useState(false)
    local v16 = React.useMemo(
        function() -- Line: 177; upvalues: VideoPlaybackCoordinator (upval)
            return VideoPlaybackCoordinator.new()
        end,
        {}
    )
    local u1786 = a1.videoPlaybackCoordinator or v16
    local v17 = nil
    local v18 = nil
    local v19 = nil
    local v20 = nil

    if FFlagLuaAppMediaGalleryGamepadSupport then
        local v21
        v1, v21 = React.useState(false)
        v17 = v1
        local u90 = v21
        v19 = React.useCallback(
            function(a1) -- Line: 190; upvalues: u90 (ref); types: a1: boolean
                u90(a1)
            end,
            {}
        )
        v1, v21 = React.useState(false)
        v18 = v1
        local u103 = v21
        v20 = React.useCallback(
            function(a1) -- Line: 197; upvalues: u103 (ref); types: a1: boolean
                u103(a1)
            end,
            {}
        )
        v2 = {u1738}

        React.useEffect(
            function() -- Line: 202; upvalues: u1738 (val), u90 (ref), u103 (ref)
                if not u1738 then
                    u90(false)
                    u103(false)
                end
            end,
            v2
        )
    end

    local useCallback_4 = React.useCallback
    v2 = {u1504.scrollInDirection}
    v1 = useCallback_4(
        function() -- Line: 209; upvalues: u1504 (val)
            u1504.scrollInDirection("Right", true)
        end,
        v2
    )
    local u1864 = useAutoAdvance({
        enabled = a1.autoAdvanceEnabled ~= false,
        intervalSeconds = a1.autoAdvanceIntervalSeconds,
        galleryRef = u1504.scrollingFrameRef,
        isMediaGalleryOccluded = a1.isMediaGalleryOccluded,
        isAutoAdvanceTimerSuspended = u1738,
        scrollRight = v1,
    })
    local useCallback_5 = React.useCallback
    local v22 = {u1864.resetProgress, u1504.scrollInDirection}
    local u147 = useCallback_5(
        function(a1, a2) -- Line: 222; upvalues: u1864 (val), u1504 (val)
            u1864.resetProgress()
            u1504.scrollInDirection(a1, a2)
        end,
        v22
    )
    local v23 = nil

    if FFlagLuaAppVideoLoadFailureFallback then
        local v24 = {u147}
        v23 = React.useCallback(
            function() -- Line: 229; upvalues: u147 (val)
                u147("Right", true)
            end,
            v24
        )
    end

    v22 = useBreakpointXOrSmaller(Responsive.Keys.Small)
    local Size_200 = v8.Size.Size_200
    local Size_400 = if not v22 then v8.Size.Size_700 else v8.Size.Size_400
    local gradientOverlayHeight = a1.gradientOverlayHeight
        or Size_200 + Size_400 + v8.Size.Size_1000
    local useMemo_5 = React.useMemo
    local v25 = {a1.analyticsSource, a1.analyticsSourceId, u1786}
    local v26 = useMemo_5(
        function() -- Line: 243; upvalues: a1 (val), u1786 (val)
            return {
                videoAnalyticsData = {
                    source = a1.analyticsSource or "MediaGallery",
                    sourceId = a1.analyticsSourceId or nil,
                },
                getPlaybackSessionId = function() -- Line: 254; upvalues: u1786 (upval)
                    return u1786.currentPlaybackSessionId
                end,
            }
        end,
        v25
    )
    local onFullscreenToggle = if a1.fullscreenEnabled ~= false then a1.onFullscreenToggle else nil
    local useCallback_7 = React.useCallback
    local v27 = {onFullscreenToggle, u1504.currentIndex}
    v25 = useCallback_7(
        function() -- Line: 262; upvalues: onFullscreenToggle (val), u1504 (val)
            if onFullscreenToggle then
                onFullscreenToggle(u1504.currentIndex)
            end
        end,
        v27
    )
    local v28 = useLastInput()
    local v29 = (if not FFlagLuaAppMediaGalleryGamepadSupport or not AppCommonLib.isSpatial() then
        v28
    else
        Responsive.Input.Pointer)
        == Responsive.Input.Directional
    local v30 = false

    if u62 then
        v30 = useGamepadSupports(u66, Pointer)
    end

    local v31 = if not u62 then v29 else v29 and v30

    if not FFlagLuaAppMediaGalleryHideScrollArrowsOnTouch then
        v3 = true

        if Pointer ~= Responsive.Input.Pointer then
            v3 = u62 and not v30
        end
    else
        v3 = true

        if Pointer ~= Responsive.Input.Pointer then
            if Pointer ~= Responsive.Input.Touch then
                v3 = u62 and v29 and not v30
            else
                v3 = true

                if a1.isFullscreen ~= true then
                    v3 = u62 and v29 and not v30
                end
            end
        end
    end

    local v32 = false

    if FFlagLuaAppMediaGalleryGamepadSupport then
        v4 = useGamepadSupports(u69, v28)
        v32 = v29 and v4
    end

    local v33 = {u147}
    v4 = React.useCallback(
        function() -- Line: 294; upvalues: u147 (val)
            u147("Left")
        end,
        v33
    )
    local v34 = {u147}
    local v35 = React.useCallback(
        function() -- Line: 298; upvalues: u147 (val)
            u147("Right")
        end,
        v34
    )
    v33 = useCursor(CursorType.Invisible)
    local v36 = {u1738, u1679}
    v34 = React.useCallback(
        function() -- Line: 304; upvalues: u1738 (val), u1679 (val)
            if u1738 then
                u1679:fire()
            end
        end,
        v36
    )
    local v37 = useCarouselGamepadInput({
        isFullscreen = a1.isFullscreen,
        isVideoActive = u1738,
        isVideoPlaying = if not FFlagLuaAppMediaGalleryGamepadSupport then nil else v17,
        isVideoReady = if not FFlagLuaAppMediaGalleryGamepadSupport then nil else v18,
        isMuted = v13,
        toggleMuteSignal = v12,
        onFullscreenToggle = v25,
        scrollLeft = v4,
        scrollRight = v35,
    })

    useTouchDragScroll(u1504.scrollingFrameRef, if not FFlagLuaAppMediaGalleryHideScrollArrowsOnTouch then u1504.scrollInDirection else u147)

    v36 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, itemPadding),
            }
        ),
    }
    local v38 = nil
    local v39 = nil

    for i, j in v11, v38, v39 do
        v5 = a1.items[j]

        if v5 then
            if not isValidIdentifier(v5.videoId) then
                v7 = {
                    imageId = v5.imageId,
                    isYouTubeVideo = isYouTubeVideo(v5.assetTypeId),
                    videoHash = v5.videoHash,
                    videoTitle = v5.videoTitle,
                    Size = UDim2.fromScale(1, 1),
                    itemIndex = j,
                    overlay = v5.overlay,
                    cornerRadius = cornerRadius,
                    showGradient = a1.showGradient,
                    onYouTubeVideoPlay = a1.onYouTubeVideoPlay,
                    gradientOverlayHeight = gradientOverlayHeight,
                }
                v7.onMediaResolved = if j ~= 1 then nil else a1.onMediaResolved

                if v5.itemProps then
                    for k, n in v5.itemProps do
                        v7[k] = n
                    end
                end

                v6 = React.createElement(MediaGalleryImageItem, v7)
            elseif isYouTubeVideo(v5.assetTypeId) then
                v7 = {
                    imageId = v5.imageId,
                    isYouTubeVideo = isYouTubeVideo(v5.assetTypeId),
                    videoHash = v5.videoHash,
                    videoTitle = v5.videoTitle,
                    Size = UDim2.fromScale(1, 1),
                    itemIndex = j,
                    overlay = v5.overlay,
                    cornerRadius = cornerRadius,
                    showGradient = a1.showGradient,
                    onYouTubeVideoPlay = a1.onYouTubeVideoPlay,
                    gradientOverlayHeight = gradientOverlayHeight,
                }
                v7.onMediaResolved = if j ~= 1 then nil else a1.onMediaResolved

                if v5.itemProps then
                    for m, i5 in v5.itemProps do
                        v7[m] = i5
                    end
                end

                v6 = React.createElement(MediaGalleryImageItem, v7)
            else
                v7 = {videoId = v5.videoId}
                v7.videoAccessContext = if not FFlagLuaAppEdpMomentVideo then nil else v5.videoAccessContext
                v7.trimStartTime = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else v5.trimStartTime
                v7.trimEndTime = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else v5.trimEndTime
                v7.musicAssetId = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else v5.musicAssetId
                v7.musicStartTime = if not FFlagLuaAppVideoPlayerTrimAndMusic then
                    nil
                else
                    v5.musicStartTime
                v7.attributionComponent = if not FFlagLuaAppEdpMomentVideo then
                    nil
                else
                    v5.attributionComponent
                v7.thumbnail = v5.imageId
                v7.Size = UDim2.fromScale(1, 1)
                v7.itemIndex = j
                v7.overlay = v5.overlay
                v7.currentIndex = u1504.currentIndex
                v7.videoPlaybackCoordinator = u1786
                v7.toggleVideoPlaybackSignal = u1679
                v7.toggleMuteSignal = v12
                v7.onVideoEnded = u1864.onVideoEnded
                v7.onVideoLoadFailed = if not FFlagLuaAppVideoLoadFailureFallback then nil else v23
                v7.onVideoProgressChanged = u1864.onVideoProgressChanged
                v7.onMutedChanged = v14
                v7.onPlayingChanged = if not FFlagLuaAppMediaGalleryGamepadSupport then nil else v19
                v7.onVideoReadyChanged = if not FFlagLuaAppMediaGalleryGamepadSupport then nil else v20
                v7.setIsVideoActive = v15
                v7.isFullscreen = a1.isFullscreen
                v7.isMediaGalleryOccluded = a1.isMediaGalleryOccluded
                v7.videoAnalytics = a1.videoAnalytics
                v7.videoAnalyticsContext = v26
                v7.videoDwellTimeHundredthsSec = a1.videoDwellTimeHundredthsSec
                v7.videoVisiblePercent = a1.videoVisiblePercent
                v7.autoplay = a1.autoplay
                v7.muted = a1.muted
                v7.looped = a1.looped
                v7.showPlayButton = a1.showPlayButton
                v7.showProgressBar = a1.showProgressBar
                v7.cornerRadius = cornerRadius
                v7.onMediaResolved = if j ~= 1 then nil else a1.onMediaResolved

                if v5.itemProps then
                    for i6, i7 in v5.itemProps do
                        v7[i6] = i7
                    end
                end

                v6 = React.createElement(MediaGalleryVideoItem, v7)
            end

            v7 = "Item" .. j
            v36[v7] = (React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = j,
                    Size = u1504.absoluteSizeBinding:map(function(a1)
                        -- Line: 412
                        -- upvalues: aspectRatio (val)
                        -- types: a1: userdata
                        return UDim2.new(1, 0, 0, a1.X / aspectRatio)
                    end),
                },
                {Content = v6}
            ))
        end
    end

    local Size_500 = v8.Size.Size_500
    local Size_350 = v8.Size.Size_350
    v39 = {}
    local createElement_2 = React.createElement
    v5 = {}
    v5.BackgroundTransparency = 1
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v5.Size = Size
    v5.AnchorPoint = a1.AnchorPoint
    v5.Position = a1.Position
    v5.ref = v37
    v5.AutoButtonColor = false
    v5.Text = ""
    v5[React.Event.Activated] = v34
    v5.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
    v5.SelectionImageObject = if not a1.isFullscreen then nil else v33
    v5.SelectionGroup = true
    v6 = {}
    local createElement_3 = React.createElement
    local v40 = {
        Selectable = false,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = u1504.absoluteSizeBinding:map(function(a1) -- Line: 442; upvalues: aspectRatio (val); types: a1: userdata
            return UDim2.new(1, 0, 0, a1.X / aspectRatio)
        end),
        AutomaticCanvasSize = Enum.AutomaticSize.XY,
        CanvasPosition = u1504.canvasPosition,
        ScrollingEnabled = false,
        ScrollBarImageTransparency = 1,
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ClipsDescendants = true,
        ZIndex = 1,
    }
    v40[React.Change.AbsoluteSize] = u1504.onAbsoluteSizeChanged
    v40.ref = u1504.scrollingFrameRef
    v6.ScrollingFrame = createElement_3("ScrollingFrame", v40, v36)

    if not (v9 > 1) or a1.showPageIndicators == false or a1.isFullscreen then
        v7 = nil
    else
        local createElement_4 = React.createElement
        v40 = {
            BackgroundTransparency = 1,
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, v8.Size.Size_200),
            Position = UDim2.new(0.5, 0, 1, -Size_400),
        }
        local v41 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, Size_350),
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        v41.PageLeftGamepadIcon = if not v31 then
            nil
        else
            React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    Image = UserInputService:GetImageForKeyCode(if not FFlagLuaAppMediaGalleryGamepadSupport then Enum.KeyCode.ButtonL1 else Enum.KeyCode.ButtonL2),
                    ImageTransparency = if not (u1504.currentIndex <= 1) then nil else 0.5,
                    Size = UDim2.fromOffset(Size_500, Size_500),
                }
            )
        local createElement_7 = React.createElement
        local v42 = {useSpring = true, numberOfItems = v9, startIndex = a1.startIndex or 1}
        v42.currentItemProgressBinding = if not FFlagLuaAppMediaGalleryPageIndicatorOpacity then
            u1864.progressBinding
        else
            if a1.autoAdvanceEnabled ~= false then
                u1864.progressBinding
            else
                if u1738 then u1864.progressBinding else nil
        v42.mediaGalleryScrolledSignal = u1504.scrolledSignal
        v42.springConfig = MediaGalleryConstants.SPRING_CONFIG
        v41.Indicators = createElement_7(MediaGalleryPageIndicators, v42)
        v41.PageRightGamepadIcon = if not v31 then
            nil
        else
            React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Image = UserInputService:GetImageForKeyCode(if not FFlagLuaAppMediaGalleryGamepadSupport then Enum.KeyCode.ButtonR1 else Enum.KeyCode.ButtonR2),
                    ImageTransparency = if not (v9 <= u1504.currentIndex) then nil else 0.5,
                    Size = UDim2.fromOffset(Size_500, Size_500),
                }
            )
        v7 = createElement_4("Frame", v40, v41)
    end

    v6.PageIndicators = v7
    v6.ScrollButtons = if not v3 or a1.isMediaGalleryOccluded then
        nil
    else
        React.createElement(
            CarouselScrollButtons,
            {
                ZIndex = 10,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0),
                Size = UDim2.new(1, if not a1.isFullscreen then v8.Size.Size_1000 else 0, 1, 0),
                buttonOffsetFromEdge = if not a1.isFullscreen then nil else v8.Size.Size_500,
                leftScrollingEnabled = 1 < u1504.currentIndex,
                rightScrollingEnabled = u1504.currentIndex < v9,
                handleScrollLeft = v4,
                handleScrollRight = v35,
            }
        )
    v6.FullscreenButton = if not onFullscreenToggle then
        nil
    else
        if not FFlagLuaAppMediaGalleryGamepadSupport then
            React.createElement(
                RoundIconButton,
                {
                    ZIndex = 4,
                    Selectable = false,
                    icon = if not a1.isFullscreen then "two-arrows-from-center" else "two-arrows-to-center",
                    onActivated = v25,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -v8.Size.Size_500, 0, v8.Size.Size_500),
                }
            )
        else
            if v32 then
                nil
            else
                React.createElement(
                    RoundIconButton,
                    {
                        ZIndex = 4,
                        Selectable = false,
                        icon = if not a1.isFullscreen then "two-arrows-from-center" else "two-arrows-to-center",
                        onActivated = v25,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, -v8.Size.Size_500, 0, v8.Size.Size_500),
                    }
                )
    v6.CarouselOverlay = if not a1.overlay then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 15, Size = UDim2.fromScale(1, 1)},
            {Overlay = a1.overlay}
        )
    v6.SizeConstraint = React.createElement(
        "UISizeConstraint",
        {
            MinSize = u1504.absoluteSizeBinding:map(function(a1)
                -- Line: 550
                -- upvalues: aspectRatio (val)
                -- types: a1: userdata
                return Vector2.new(0, a1.X / aspectRatio)
            end),
        }
    )
    v39.Carousel = createElement_2("TextButton", v5, v6)

    return v39
end)