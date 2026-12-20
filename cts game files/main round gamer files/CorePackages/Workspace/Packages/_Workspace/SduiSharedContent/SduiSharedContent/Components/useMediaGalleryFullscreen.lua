-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useMediaGalleryFullscreen
-- Decompile time: 11.93 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local DetailsPageLayoutContext = require(Parent.AppBlox).DetailsPageLayout.DetailsPageLayoutContext
local sendMediaGalleryFullscreenEvent = require(Parent.DiscoveryAnalytics).Events.sendMediaGalleryFullscreenEvent

require(Parent.VideoUtils)

local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiFocusTags = SduiSharedUtilities.SduiFocusTags
local useOnNavigateBack = SduiSharedUtilities.useOnNavigateBack
local MediaGallery = require(Parent.MediaGallery)
local MediaGalleryCarousel = MediaGallery.MediaGalleryCarousel
local MediaGalleryConstants = MediaGallery.MediaGalleryConstants
local isValidIdentifier = MediaGallery.isValidIdentifier
local isYouTubeVideo = MediaGallery.isYouTubeVideo
local ITEM_ASPECT_RATIO = MediaGalleryConstants.ITEM_ASPECT_RATIO

return function(a1)
    -- Line: 56
    -- upvalues: React (val), DetailsPageLayoutContext (val), useOnNavigateBack (val), isValidIdentifier (val)
    -- upvalues: isYouTubeVideo (val), sendMediaGalleryFullscreenEvent (val), View (val), ITEM_ASPECT_RATIO (val)
    -- upvalues: MediaGalleryCarousel (val), FocusNavigableSurfaceWrapper (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), SduiFocusTags (val)
    -- types: a1: table
    local v1 = React.useContext(DetailsPageLayoutContext)
    local setFullscreenContent = v1.setFullscreenContent
    local setOnExitFullscreenOverlay = v1.setOnExitFullscreenOverlay
    local v2, u11 = React.useState(false)
    local v3, u16 = React.useState(1)
    local u20 = React.useRef(1)
    local u24 = React.useRef(nil)
    local u32 = useOnNavigateBack(
        (React.useCallback(
            function() -- Line: 68; upvalues: u24 (val), u20 (val)
                if u24.current then
                    u24.current(u20.current)
                end
            end,
            {}
        ))
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.onFullscreenMediaChanged}
    local u38 = useCallback_2(
        function(a1_2, a2) -- Line: 75; upvalues: u20 (val), a1 (val); types: a1_2: number, a2: boolean?
            u20.current = a1_2

            if a1.onFullscreenMediaChanged then
                a1.onFullscreenMediaChanged(a1_2, a2)
            end
        end,
        v4
    )
    local u42 = React.useRef(setFullscreenContent)
    u42.current = setFullscreenContent
    local u46 = React.useRef(setOnExitFullscreenOverlay)
    u46.current = setOnExitFullscreenOverlay

    React.useEffect(
        function() -- Line: 87; upvalues: u42 (val), u46 (val)
            return function() -- Line: 88; upvalues: u42 (upval), u46 (upval)
                if u42.current then
                    u42.current(nil)
                end

                if u46.current then
                    u46.current(nil)
                end
            end
        end,
        {}
    )

    local useCallback_3 = React.useCallback
    local v5 = {
        setFullscreenContent,
        setOnExitFullscreenOverlay,
        a1.filteredItems,
        a1.eventIngest,
        a1.placeId,
        a1.universeId,
        a1.mediaGalleryAnalyticsContext,
    }
    local u63 = useCallback_3(
        function(a1_2)
            -- Line: 99
            -- upvalues: u24 (val), u16 (val), setFullscreenContent (val), setOnExitFullscreenOverlay (val), u11 (val)
            -- upvalues: a1 (val), isValidIdentifier (upval), isYouTubeVideo (upval)
            -- upvalues: sendMediaGalleryFullscreenEvent (upval)
            -- types: a1_2: number
            u24.current = nil
            u16(a1_2)

            if setFullscreenContent then
                setFullscreenContent(nil)
            end

            if setOnExitFullscreenOverlay then
                setOnExitFullscreenOverlay(nil)
            end

            u11(false)

            local v1 = a1.filteredItems[a1_2]
            local v2 = false

            if v1 ~= nil then
                v2 = isValidIdentifier(v1.videoId) or isYouTubeVideo(v1.assetTypeId)
            end

            sendMediaGalleryFullscreenEvent(a1.eventIngest, a1.mediaGalleryAnalyticsContext, "mediaGalleryExitFullscreen", a1.placeId, a1.universeId, a1_2, v2)
        end,
        v5
    )
    local u68 = React.useCallback(
        function() -- Line: 132; upvalues: u24 (val), u20 (val)
            if u24.current then
                u24.current(u20.current)
            end
        end,
        {}
    )
    local useCallback_5 = React.useCallback
    local v6 = {
        a1.fullscreenEnabled,
        setFullscreenContent,
        setOnExitFullscreenOverlay,
        u68,
        a1.filteredItems,
        a1.universeId,
        u63,
        a1.onYouTubeVideoPlay,
        a1.videoPlaybackCoordinator,
        a1.videoAnalytics,
        u38,
        a1.cornerRadius,
        a1.overlay,
        a1.eventIngest,
        a1.placeId,
        a1.mediaGalleryAnalyticsContext,
        u32,
    }

    return {
        isFullscreen = v2,
        onFullscreenToggle = useCallback_5(
            function(a1_2)
                -- Line: 139
                -- upvalues: a1 (val), setFullscreenContent (val), u24 (val), u63 (val), u16 (val), u20 (val), u11 (val)
                -- upvalues: setOnExitFullscreenOverlay (val), u68 (val), React (upval), View (upval)
                -- upvalues: ITEM_ASPECT_RATIO (upval), MediaGalleryCarousel (upval), u38 (val)
                -- upvalues: FocusNavigableSurfaceWrapper (upval), FocusNavigableSurfaceIdentifierEnum (upval)
                -- upvalues: u32 (val), SduiFocusTags (upval), isValidIdentifier (upval), isYouTubeVideo (upval)
                -- upvalues: sendMediaGalleryFullscreenEvent (upval)
                -- types: a1_2: number
                if a1.fullscreenEnabled ~= false and setFullscreenContent then
                    u24.current = u63
                    u16(a1_2)

                    u20.current = a1_2
                    u11(true)

                    if setOnExitFullscreenOverlay then
                        setOnExitFullscreenOverlay(function() -- Line: 148; upvalues: u68 (upval)
                            return u68
                        end)
                    end

                    local v1, u24_2 = React.createBinding(UDim2.fromOffset(0, 0))
                    local v2 = React.createElement(
                        View,
                        {
                            tag = "size-full bg-surface-0",
                            onAbsoluteSizeChanged = function(a1)
                                -- Line: 157
                                -- upvalues: ITEM_ASPECT_RATIO (upval), u24_2 (val)
                                -- types: a1: userdata
                                local X = a1.AbsoluteSize.X
                                local v1 = a1.AbsoluteSize.Y
                                local v2 = math.floor(v1 * ITEM_ASPECT_RATIO)

                                if X < v2 then
                                    v1 = math.floor(X / ITEM_ASPECT_RATIO)
                                end

                                u24_2(UDim2.fromOffset(v2, v1))
                            end,
                        },
                        {
                            MediaGallery = React.createElement(
                                MediaGalleryCarousel,
                                {
                                    itemPadding = 0,
                                    isFullscreen = true,
                                    showGradient = false,
                                    showPlayButton = true,
                                    showProgressBar = true,
                                    items = a1.filteredItems,
                                    Size = v1,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    startIndex = a1_2,
                                    onYouTubeVideoPlay = a1.onYouTubeVideoPlay,
                                    onFullscreenToggle = u63,
                                    onMediaChanged = u38,
                                    videoPlaybackCoordinator = a1.videoPlaybackCoordinator,
                                    videoAnalytics = a1.videoAnalytics,
                                    analyticsSourceId = a1.universeId,
                                    cornerRadius = a1.cornerRadius,
                                    overlay = a1.overlay,
                                }
                            ),
                        }
                    )
                    local createElement_3 = React.createElement
                    local v3 = FocusNavigableSurfaceWrapper
                    local v4 = {
                        isIsolated = true,
                        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                    }
                    local v5 = {}
                    local createElement_4 = React.createElement
                    local v6 = {ref = u32, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1}
                    v6[React.Tag] = SduiFocusTags.SuppressBindings
                    v5.NavigateBackFrame = createElement_4(
                        "Frame",
                        v6,
                        {Content = v2}
                    )

                    setFullscreenContent(createElement_3(v3, v4, v5))

                    local v7 = a1.filteredItems[a1_2]
                    local v8 = false

                    if v7 ~= nil then
                        v8 = isValidIdentifier(v7.videoId) or isYouTubeVideo(v7.assetTypeId)
                    end

                    sendMediaGalleryFullscreenEvent(a1.eventIngest, a1.mediaGalleryAnalyticsContext, "mediaGalleryEnterFullscreen", a1.placeId, a1.universeId, a1_2, v8)
                end
            end,
            v6
        ),
        previewStartIndex = math.clamp(v3, 1, (math.max(1, #a1.filteredItems))),
    }
end