-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiMediaGallery
-- Decompile time: 14.77 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local VideoPlaybackCoordinator = (require(Parent.VideoUtils)).VideoPlaybackCoordinator
local getSduiComponentWrapper = (require(Parent.SduiCoreSystem)).getSduiComponentWrapper
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local sendMediaGalleryMediaChanged = DiscoveryAnalytics.Events.sendMediaGalleryMediaChanged
local openYouTubeVideoEvent = DiscoveryAnalytics.Events.openYouTubeVideoEvent
local MediaGallery = require(Parent.MediaGallery)
local MediaGalleryCarousel = MediaGallery.MediaGalleryCarousel
local isValidIdentifier = MediaGallery.isValidIdentifier
local isYouTubeVideo = MediaGallery.isYouTubeVideo
local openYouTubeVideoWithAgeCheck = MediaGallery.openYouTubeVideoWithAgeCheck
local useFilteredMediaItems = MediaGallery.useFilteredMediaItems
local useMediaGalleryVideoAnalytics = MediaGallery.useMediaGalleryVideoAnalytics
local useMediaGalleryFullscreen = require(script.Parent.useMediaGalleryFullscreen)
local FFlagLuaAppEdpMomentVideo = (require(Parent.SharedFlags)).FFlagLuaAppEdpMomentVideo

return React.memo(function(a1)
    -- Line: 79
    -- upvalues: React (val), VideoPlaybackCoordinator (val), FFlagLuaAppEdpMomentVideo (val)
    -- upvalues: getSduiComponentWrapper (val), useFilteredMediaItems (val), useMediaGalleryVideoAnalytics (val)
    -- upvalues: openYouTubeVideoWithAgeCheck (val), openYouTubeVideoEvent (val), sendMediaGalleryMediaChanged (val)
    -- upvalues: isYouTubeVideo (val), useMediaGalleryFullscreen (val), isValidIdentifier (val)
    -- upvalues: MediaGalleryCarousel (val)
    -- types: a1: table
    local eventIngest = a1.sduiContext.dependencies.eventIngest
    local appPage = a1.sduiContext.appPage
    local u7 = a1.universeId or ""
    local placeId = a1.placeId
    local u10 = a1.mediaGalleryAnalyticsContext or "ExperienceDetailsPage"
    local v1 = React.useMemo(
        function() -- Line: 86; upvalues: VideoPlaybackCoordinator (upval)
            return VideoPlaybackCoordinator.new()
        end,
        {}
    )
    local v2 = nil

    if FFlagLuaAppEdpMomentVideo then
        local useMemo_2 = React.useMemo
        local v3 = {a1.items, a1.sduiContext}
        v2 = useMemo_2(
            function() -- Line: 92; upvalues: a1 (val), React (upval), getSduiComponentWrapper (upval)
                local attributionComponentConfig, v1
                local v2 = table.create(#a1.items)

                for i, j in a1.items do
                    attributionComponentConfig = j.attributionComponentConfig

                    if attributionComponentConfig ~= nil then
                        v1 = table.clone(j)
                        v1.attributionComponent = React.createElement(
                            getSduiComponentWrapper(attributionComponentConfig),
                            {
                                debugName = "SduiMediaGallery.AttributionComponent",
                                componentConfig = attributionComponentConfig,
                                sduiContext = a1.sduiContext,
                            }
                        )
                        v2[i] = v1
                    else
                        v2[i] = j
                    end
                end

                return v2
            end,
            v3
        )
    end

    local u40 = useFilteredMediaItems(if not FFlagLuaAppEdpMomentVideo then a1.items else v2, u7, appPage)
    local v4 = useMediaGalleryVideoAnalytics(u7, placeId or "", u40)
    local dispatch = a1.sduiContext.dependencies.dispatch
    local v5 = {eventIngest, u7, dispatch}
    local v6 = React.useCallback(
        function(a1)
            -- Line: 121
            -- upvalues: openYouTubeVideoWithAgeCheck (upval), dispatch (val), openYouTubeVideoEvent (upval)
            -- upvalues: eventIngest (val), u7 (val)
            openYouTubeVideoWithAgeCheck(
                a1.videoHash,
                a1.videoTitle,
                dispatch,
                function()
                    -- Line: 122
                    -- upvalues: openYouTubeVideoEvent (upval), eventIngest (upval), a1 (val), u7 (upval)
                    openYouTubeVideoEvent(eventIngest, "gameDetailsAccordianImage", a1.videoTitle, a1.videoHash, u7, "play")
                end
            )
        end,
        v5
    )
    local v7 = {u40, eventIngest, u7, placeId, u10}
    local v8 = React.useCallback(
        function(a1, a2)
            -- Line: 134
            -- upvalues: u40 (val), sendMediaGalleryMediaChanged (upval), eventIngest (val), u10 (val), u7 (val)
            -- upvalues: isYouTubeVideo (upval), placeId (val)
            -- types: a1: number, a2: boolean?
            local v1 = u40[a1]

            if not v1 then
                return
            end

            sendMediaGalleryMediaChanged(eventIngest, u10, v1, u7, a2, isYouTubeVideo(v1.assetTypeId), placeId)
        end,
        v7
    )
    local v9 = {u40, eventIngest, u7, placeId}
    v7 = useMediaGalleryFullscreen({
        fullscreenEnabled = a1.fullscreenEnabled,
        filteredItems = u40,
        universeId = u7,
        placeId = placeId,
        mediaGalleryAnalyticsContext = u10,
        eventIngest = eventIngest,
        onYouTubeVideoPlay = v6,
        onFullscreenMediaChanged = React.useCallback(
            function(a1, a2)
                -- Line: 150
                -- upvalues: u40 (val), sendMediaGalleryMediaChanged (upval), eventIngest (val), u7 (val), placeId (val)
                -- types: a1: number, a2: boolean?
                local v1 = u40[a1]

                if not v1 then
                    return
                end

                sendMediaGalleryMediaChanged(eventIngest, "MediaGallerySnappingFull", v1, u7, a2, nil, placeId)
            end,
            v9
        ),
        videoPlaybackCoordinator = v1,
        videoAnalytics = v4,
        cornerRadius = a1.cornerRadius,
        overlay = a1.overlay,
    })
    local useMemo_3 = React.useMemo
    local v10 = {u40, a1.fallbackImageId, placeId}
    v9 = useMemo_3(
        function() -- Line: 181; upvalues: u40 (val), a1 (val), isValidIdentifier (upval), placeId (val)
            if #u40 > 0 then
                return u40
            end

            local fallbackImageId = a1.fallbackImageId

            if not fallbackImageId and isValidIdentifier(placeId) then
                fallbackImageId = ("rbxthumb://type=GameThumbnail&id=%*&w=768&h=432"):format(placeId)
            end

            if fallbackImageId then
                return {{imageId = fallbackImageId}}
            end

            return u40
        end,
        v10
    )
    local v11 = {eventIngest, u40, u7}

    React.useEffect(
        function()
            -- Line: 195
            -- upvalues: u40 (val), isYouTubeVideo (upval), openYouTubeVideoEvent (upval), eventIngest (val), u7 (val)
            for i, j in u40 do
                if isYouTubeVideo(j.assetTypeId) and j.videoHash then
                    openYouTubeVideoEvent(eventIngest, "gameDetailsAccordianImage", j.videoTitle, j.videoHash, u7, "view")
                    return
                end
            end
        end,
        v11
    )

    local u109 = #v9 == 0
    local u113 = React.useRef(false)
    local useCallback_4 = React.useCallback
    local v12 = {a1.onFirstMediaResolved}
    local u120 = useCallback_4(
        function(a1_2) -- Line: 214; upvalues: u113 (val), a1 (val); types: a1_2: boolean
            if not u113.current and a1.onFirstMediaResolved then
                u113.current = true
                a1.onFirstMediaResolved(
                    nil,
                    nil,
                    {metadata = {mediaFound = a1_2}}
                )
            end
        end,
        v12
    )
    local useEffect_2 = React.useEffect
    local v13 = {u109, u120, a1.onFirstMediaResolved}

    useEffect_2(
        function() -- Line: 221; upvalues: u109 (val), u113 (val), a1 (val), u120 (val)
            if u109 and not u113.current and a1.onFirstMediaResolved then
                u120(false)
            end
        end,
        v13
    )

    if u109 then
        return nil
    end

    local createElement = React.createElement
    v13 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = a1.anchorPoint,
        Position = a1.position,
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v14 = {}
    local createElement_2 = React.createElement
    local v15 = {
        items = v9,
        startIndex = v7.previewStartIndex,
        analyticsSourceId = u7,
        itemPadding = a1.itemPadding,
        aspectRatio = a1.aspectRatio,
    }
    local v16 = false

    if a1.autoAdvanceEnabled ~= false then
        v16 = not v7.isFullscreen
    end

    v15.autoAdvanceEnabled = v16
    v15.autoAdvanceIntervalSeconds = a1.autoAdvanceIntervalSeconds
    v15.showPageIndicators = a1.showPageIndicators
    v15.isMediaGalleryOccluded = v7.isFullscreen
    v15.autoplay = a1.autoplay
    v15.muted = a1.muted
    v15.looped = a1.looped
    v15.showPlayButton = a1.showPlayButton
    v15.showProgressBar = a1.showProgressBar
    v15.showGradient = a1.showGradient
    v15.gradientOverlayHeight = a1.gradientOverlayHeight
    v15.onYouTubeVideoPlay = v6
    v15.onFullscreenToggle = v7.onFullscreenToggle
    v15.onMediaChanged = v8
    v15.onMediaResolved = u120
    v15.videoPlaybackCoordinator = v1
    v15.videoAnalytics = v4
    v15.cornerRadius = a1.cornerRadius
    v15.fullscreenEnabled = a1.fullscreenEnabled
    v15.overlay = a1.overlay
    v15.Size = UDim2.fromScale(1, 0)
    v15.AnchorPoint = a1.anchorPoint
    v15.Position = a1.position
    v14.MediaGallery = createElement_2(MediaGalleryCarousel, v15)

    return createElement("Frame", v13, v14)
end)