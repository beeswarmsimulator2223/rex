-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoPlayer
-- Decompile time: 54.12 ms

local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("VideoUtils").Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)

require(Parent.AppCommonLib)

local LoadableVideoFrame = require(script.Parent.LoadableVideoFrame)
local RoundIconButton = require(script.Parent.RoundIconButton)
local VideoActions = require(script.Parent.Analytics.Enums).VideoActions

require(script.Parent.Analytics.VideoAnalyticsTypes)

local VideoLogger = require(script.Parent.Analytics.VideoLogger)
local VideoPlayerBottomOverlay = require(script.Parent.VideoPlayerBottomOverlay)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local reportWarning = require(Parent.DiscoveryAnalytics).Points.reportWarning
local getVideoEdits = require(script.Parent.getVideoEdits)
local FFlagLuaAppEdpMediaGalleryAutoAdvance = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryAutoAdvance
local FFlagLuaAppEdpMediaGalleryFullScreen = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryFullScreen
local FFlagLuaAppVideoTileDisableActivation = require(Parent.SharedFlags).FFlagLuaAppVideoTileDisableActivation
local FFlagLuaAppVideoTileHideCenterPlayButton = require(Parent.SharedFlags).FFlagLuaAppVideoTileHideCenterPlayButton
local FFlagLuaAppEdpConsoleMediaGalleryVideo = require(Parent.SharedFlags).FFlagLuaAppEdpConsoleMediaGalleryVideo
local FFlagLuaAppMediaGalleryGamepadSupport = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppHomeMomentVideoFallback = require(Parent.SharedFlags).FFlagLuaAppHomeMomentVideoFallback
local FFlagLuaAppVideoLoadFailureFallback = require(Parent.SharedFlags).FFlagLuaAppVideoLoadFailureFallback
local FFlagLuaAppVideoPlayerTrimAndMusic = require(Parent.SharedFlags).FFlagLuaAppVideoPlayerTrimAndMusic
local FFlagPromptsVideoSheetSupport = require(Parent.SharedFlags).FFlagPromptsVideoSheetSupport
local u121 = (game:DefineFastInt("VideoPlayerPlaybackEndThresholdInMs", 100)) / 1000

return function(a1)
    -- Line: 99
    -- upvalues: FFlagLuaAppVideoPlayerTrimAndMusic (val), React (val), getVideoEdits (val)
    -- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (val), FFlagLuaAppVideoLoadFailureFallback (val)
    -- upvalues: DiscoveryEventErrorLogger (val), FFlagLuaAppEdpMediaGalleryAutoAdvance (val)
    -- upvalues: FFlagLuaAppEdpConsoleMediaGalleryVideo (val), FFlagLuaAppEnableNxMRoduxApportioning (val)
    -- upvalues: RunService (val), reportWarning (val), LoggingProtocol (val), VideoLogger (val), u121 (val)
    -- upvalues: Responsive (val), VideoActions (val), FFlagLuaAppMediaGalleryGamepadSupport (val)
    -- upvalues: FFlagLuaAppVideoTileDisableActivation (val), LoadableVideoFrame (val)
    -- upvalues: FFlagLuaAppHomeMomentVideoFallback (val), FFlagPromptsVideoSheetSupport (val)
    -- upvalues: FFlagLuaAppVideoTileHideCenterPlayButton (val), RoundIconButton (val), VideoPlayerBottomOverlay (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6
    local u14 = nil
    local u15 = nil

    if FFlagLuaAppVideoPlayerTrimAndMusic then
        local useMemo = React.useMemo
        local v7 = {
            a1.trimStartTime,
            a1.trimEndTime,
            a1.musicAssetId,
            a1.musicStartTime,
        }
        local v8, v9 = useMemo(
            function() -- Line: 103; upvalues: getVideoEdits (upval), a1 (val)
                return getVideoEdits.getVideoEdits({
                    trimStartTime = a1.trimStartTime,
                    trimEndTime = a1.trimEndTime,
                    musicAssetId = a1.musicAssetId,
                    musicStartTime = a1.musicStartTime,
                })
            end,
            v7
        )
        u14 = v8
        u15 = v9
    end

    local showMuteButton = a1.showMuteButton
        or FFlagLuaAppEdpMediaGalleryFullScreen and (a1.showPlayButton or a1.showProgressBar)
    local u24, u25 = React.useState(false)
    local u30, u31 = React.useState(a1.muted)
    local useCallback = React.useCallback
    local v10 = {a1.onVideoLoaded}
    local v11 = useCallback(
        function(a1_2, a2) -- Line: 119; upvalues: u25 (val), a1 (val); types: a1_2: number, a2: number
            u25(true)

            if a1.onVideoLoaded then
                a1.onVideoLoaded(a1_2, a2)
            end
        end,
        v10
    )
    local v12 = nil

    if FFlagLuaAppVideoLoadFailureFallback then
        local useCallback_2 = React.useCallback
        v1 = {
            a1.video,
            a1.accessContext,
            a1.videoAnalyticsContext,
            a1.onVideoLoadFailed,
        }
        v12 = useCallback_2(
            function(a1_2) -- Line: 129; upvalues: a1 (val), DiscoveryEventErrorLogger (upval); types: a1_2: string
                local v1 = string.match(a1.video, "^rbxassetid://(%d+)") or "unknown"
                local videoAnalyticsData = if not a1.videoAnalyticsContext then
                    nil
                else
                    a1.videoAnalyticsContext.videoAnalyticsData
                local v2 = ("Video asset %* failed to load: %*"):format(v1, a1_2)
                local reportError = DiscoveryEventErrorLogger.reportError
                local v3 = {message = v2, videoAssetId = v1, reason = a1_2}
                local v4 = false

                if a1.accessContext ~= nil then
                    v4 = a1.accessContext ~= ""
                end

                v3.hasAccessContext = tostring(v4)
                v3.source = if not videoAnalyticsData then nil else videoAnalyticsData.source
                v3.sourceId = if not videoAnalyticsData then nil else videoAnalyticsData.sourceId

                reportError("VideoLoadFailure", v2, v3)

                if a1.onVideoLoadFailed then
                    a1.onVideoLoadFailed(a1_2)
                end
            end,
            v1
        )
    end

    if FFlagLuaAppVideoPlayerTrimAndMusic then
        local u55 = React.useRef(v12)
        u55.current = v12
        local useEffect = React.useEffect
        v2 = {u15, a1.shouldStartPlayback, a1.video}

        useEffect(
            function() -- Line: 154; upvalues: u15 (ref), a1 (val), u55 (val)
                if not u15 and a1.shouldStartPlayback and u55.current then
                    u55.current("InvalidEdits")
                end
            end,
            v2
        )
    end

    local useEffect_2 = React.useEffect
    v1 = {a1.onMutedChanged, u30}

    useEffect_2(
        function() -- Line: 161; upvalues: a1 (val), u30 (val)
            if a1.onMutedChanged then
                a1.onMutedChanged(u30)
            end
        end,
        v1
    )

    local useCallback_3 = React.useCallback
    v1 = {a1.onMuteButtonActivated}
    local u85 = useCallback_3(
        function() -- Line: 167; upvalues: u31 (val), a1 (val)
            u31(function(a1_2) -- Line: 168; upvalues: a1 (upval)
                if a1.onMuteButtonActivated then
                    a1.onMuteButtonActivated(a1_2)
                end

                return not a1_2
            end)
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    v2 = {a1.showMuteButton, u30, u85}
    local v13 = useMemo_2(
        function() -- Line: 176; upvalues: a1 (val), u30 (val), u85 (val)
            if a1.showMuteButton then
                return {muted = u30, onMuteButtonActivated = u85}
            end

            return nil
        end,
        v2
    )
    local u103 = nil

    if FFlagLuaAppEdpMediaGalleryAutoAdvance
        or FFlagLuaAppEdpMediaGalleryFullScreen
        or FFlagLuaAppEdpConsoleMediaGalleryVideo
        or FFlagLuaAppEnableNxMRoduxApportioning then
        u103 = React.useRef(nil)
    end

    local u112 = nil
    local u113 = nil

    if FFlagLuaAppEdpMediaGalleryFullScreen then
        local v14, v15 = React.useBinding(0)
        u112 = v14
        u113 = v15
    end

    if FFlagLuaAppEdpMediaGalleryAutoAdvance or FFlagLuaAppEdpMediaGalleryFullScreen then
        local useEffect_3 = React.useEffect
        v3 = {
            a1.shouldStartPlayback,
            if not FFlagLuaAppEdpMediaGalleryAutoAdvance then nil else a1.onVideoProgressChanged,
            if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.showProgressBar,
            if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else u14,
        }

        useEffect_3(
            function()
                -- Line: 203
                -- upvalues: u103 (ref), a1 (val), FFlagLuaAppEdpMediaGalleryAutoAdvance (upval)
                -- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (upval), RunService (upval)
                -- upvalues: FFlagLuaAppVideoPlayerTrimAndMusic (upval), u14 (ref), getVideoEdits (upval), u113 (ref)
                local current = u103.current

                if a1.shouldStartPlayback then
                    local u17

                    if FFlagLuaAppEdpMediaGalleryAutoAdvance and a1.onVideoProgressChanged then
                        if not current then
                            return nil
                        end

                        u17 = RunService.RenderStepped:Connect(function()
                            -- Line: 211
                            -- upvalues: FFlagLuaAppVideoPlayerTrimAndMusic (upval), u14 (upval), getVideoEdits (upval)
                            -- upvalues: current (val), FFlagLuaAppEdpMediaGalleryAutoAdvance (upval), a1 (upval)
                            -- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (upval), u113 (upval)
                            local v1 = nil

                            if FFlagLuaAppVideoPlayerTrimAndMusic and u14 and u14.trim then
                                local v2, v3 = getVideoEdits.getPlaybackRange(current.TimeLength, u14.trim)
                                v1 = if not (v2 < v3) then
                                    0
                                else
                                    math.clamp((current.TimePosition - v2) / (v3 - v2), 0, 1)
                            end

                            if FFlagLuaAppEdpMediaGalleryAutoAdvance and a1.onVideoProgressChanged then
                                a1.onVideoProgressChanged(if not FFlagLuaAppVideoPlayerTrimAndMusic then if not (0 < current.TimeLength) then 0 else current.TimePosition / current.TimeLength else if v1 == nil then if not (0 < current.TimeLength) then 0 else current.TimePosition / current.TimeLength else v1)
                            end

                            if FFlagLuaAppEdpMediaGalleryFullScreen and a1.showProgressBar then
                                u113(if not FFlagLuaAppVideoPlayerTrimAndMusic then if not (0 < current.TimeLength) then 0 else current.TimePosition / current.TimeLength else if v1 == nil then if not (0 < current.TimeLength) then 0 else current.TimePosition / current.TimeLength else v1)
                            end
                        end)

                        return function()
                            -- Line: 240
                            -- upvalues: u17 (val), FFlagLuaAppEdpMediaGalleryAutoAdvance (upval), a1 (upval)
                            -- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (upval), u113 (upval)
                            u17:Disconnect()

                            if FFlagLuaAppEdpMediaGalleryAutoAdvance and a1.onVideoProgressChanged then
                                a1.onVideoProgressChanged(0)
                            end

                            if FFlagLuaAppEdpMediaGalleryFullScreen and a1.showProgressBar then
                                u113(0)
                            end
                        end
                    end

                    if FFlagLuaAppEdpMediaGalleryFullScreen and a1.showProgressBar and current then
                        u17 = RunService.RenderStepped:Connect(function()
                            -- Line: 211
                            -- upvalues: FFlagLuaAppVideoPlayerTrimAndMusic (upval), u14 (upval), getVideoEdits (upval)
                            -- upvalues: current (val), FFlagLuaAppEdpMediaGalleryAutoAdvance (upval), a1 (upval)
                            -- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (upval), u113 (upval)
                            local v1 = nil

                            if FFlagLuaAppVideoPlayerTrimAndMusic and u14 and u14.trim then
                                local v2, v3 = getVideoEdits.getPlaybackRange(current.TimeLength, u14.trim)
                                v1 = if not (v2 < v3) then
                                    0
                                else
                                    math.clamp((current.TimePosition - v2) / (v3 - v2), 0, 1)
                            end

                            if FFlagLuaAppEdpMediaGalleryAutoAdvance and a1.onVideoProgressChanged then
                                a1.onVideoProgressChanged(if not FFlagLuaAppVideoPlayerTrimAndMusic then if not (0 < current.TimeLength) then 0 else current.TimePosition / current.TimeLength else if v1 == nil then if not (0 < current.TimeLength) then 0 else current.TimePosition / current.TimeLength else v1)
                            end

                            if FFlagLuaAppEdpMediaGalleryFullScreen and a1.showProgressBar then
                                u113(if not FFlagLuaAppVideoPlayerTrimAndMusic then if not (0 < current.TimeLength) then 0 else current.TimePosition / current.TimeLength else if v1 == nil then if not (0 < current.TimeLength) then 0 else current.TimePosition / current.TimeLength else v1)
                            end
                        end)
                        return function()
                            -- Line: 240
                            -- upvalues: u17 (val), FFlagLuaAppEdpMediaGalleryAutoAdvance (upval), a1 (upval)
                            -- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (upval), u113 (upval)
                            u17:Disconnect()

                            if FFlagLuaAppEdpMediaGalleryAutoAdvance and a1.onVideoProgressChanged then
                                a1.onVideoProgressChanged(0)
                            end

                            if FFlagLuaAppEdpMediaGalleryFullScreen and a1.showProgressBar then
                                u113(0)
                            end
                        end
                    end
                end

                return nil
            end,
            v3
        )
    end

    if FFlagLuaAppEnableNxMRoduxApportioning then
        local useEffect_4 = React.useEffect
        v3 = {a1.onAspectRatioChanged}

        useEffect_4(
            function() -- Line: 265; upvalues: a1 (val), u103 (ref)
                local onAspectRatioChanged = a1.onAspectRatioChanged
                local current = u103

                if current then
                    current = u103.current
                end

                if onAspectRatioChanged and current then
                    local u7 = nil
                    local u16 = (current:GetPropertyChangedSignal("Resolution")):Connect(function()
                        -- Line: 273
                        -- upvalues: current (val), u7 (ref), onAspectRatioChanged (val)
                        local Resolution = current.Resolution

                        if 0 < Resolution.X and 0 < Resolution.Y then
                            local v1 = Resolution.X / Resolution.Y

                            if v1 ~= u7 then
                                u7 = v1
                                onAspectRatioChanged(v1)
                            end
                        end
                    end)
                    local Resolution = current.Resolution

                    if 0 < Resolution.X and 0 < Resolution.Y then
                        local v1 = Resolution.X / Resolution.Y

                        if v1 ~= u7 then
                            u7 = v1
                            onAspectRatioChanged(v1)
                        end
                    end

                    return function() -- Line: 287; upvalues: u16 (val)
                        u16:Disconnect()
                    end
                end
            end,
            v3
        )
    end

    local u197 = nil
    local u254 = nil
    local v16 = nil
    local v17 = nil
    local v18 = nil
    local v19 = nil

    if FFlagLuaAppEdpMediaGalleryFullScreen or FFlagLuaAppEdpConsoleMediaGalleryVideo then
        local v20
        v20, v4 = React.useState(false)
        u197 = v20
        local u198 = v4
        local useCallback_4 = React.useCallback
        v5 = {
            a1.video,
            a1.videoAnalyticsContext,
            if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else u14,
            if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else u30,
        }
        local u243 = useCallback_4(
            function(a1_2)
                -- Line: 304
                -- upvalues: u103 (ref), reportWarning (upval), LoggingProtocol (upval), a1 (val)
                -- upvalues: FFlagLuaAppVideoPlayerTrimAndMusic (upval), u14 (ref), getVideoEdits (upval)
                -- upvalues: VideoLogger (upval), u30 (val)
                local v1, v2, v3
                local current = u103.current

                if not current then
                    reportWarning(LoggingProtocol.default, "EventLogging", "reportVideoAction requires a valid videoFrame")
                    return
                end

                local source = nil
                local sourceId = nil
                local v4 = nil

                if a1.videoAnalyticsContext then
                    source = a1.videoAnalyticsContext.videoAnalyticsData.source
                    sourceId = a1.videoAnalyticsContext.videoAnalyticsData.sourceId
                    v4 = a1.videoAnalyticsContext.getPlaybackSessionId()

                    if not source or not sourceId or not v4 then
                        v1 = if source then "" else "source "
                        v2 = if sourceId then "" else "sourceId "
                        v3 = if v4 then "" else "playbackSessionId"

                        reportWarning(LoggingProtocol.default, "EventLogging", (("reportVideoAction requires a valid %*%*%*"):format(v1, v2, v3)))
                    end
                end

                v1 = nil

                if FFlagLuaAppVideoPlayerTrimAndMusic and u14 then
                    v2, v3 = getVideoEdits.getPlaybackRange(current.TimeLength, u14.trim)
                    v1 = v3 - v2
                end

                local reportVideoAction = VideoLogger.reportVideoAction
                local v5 = {
                    isVisible = true,
                    videoAssetId = a1.video,
                    source = source or "",
                    sourceId = sourceId or "",
                    playbackSessionId = v4 or "",
                }
                v5.videoAssetDuration = if not FFlagLuaAppVideoPlayerTrimAndMusic then
                    current.TimeLength
                else
                    if v1 == nil then current.TimeLength else v1
                v5.isAudible = if not FFlagLuaAppVideoPlayerTrimAndMusic then
                    current.Volume ~= 0
                else
                    not u30
                v5.volumeLevel = if not FFlagLuaAppVideoPlayerTrimAndMusic then
                    if current.Volume ~= 0 then 1 else 0
                else
                    if not u30 then 1 else 0

                reportVideoAction(a1_2, nil, v5)
            end,
            v5
        )
        v6 = {u197}
        u254 = React.useCallback(
            function() -- Line: 367; upvalues: u103 (ref), u197 (ref), u121 (upval)
                local current = u103.current

                if not current then
                    return
                end

                if u197 then
                    current:Pause()
                    return
                end

                if (math.abs(current.TimePosition - current.TimeLength)) <= u121 then
                    current.TimePosition = 0
                end

                current:Play()
            end,
            v6
        )
        v19 = Responsive.usePreferredInput() == Responsive.Input.Directional
        local useEffect_5 = React.useEffect
        v6 = {a1.toggleVideoPlaybackSignal, a1.toggleMuteSignal, u254, u85}

        useEffect_5(
            function() -- Line: 387; upvalues: a1 (val), u254 (ref), u85 (val)
                local u0 = {}

                if a1.toggleVideoPlaybackSignal then
                    table.insert(u0, (a1.toggleVideoPlaybackSignal:connect(u254)))
                end

                if a1.toggleMuteSignal then
                    table.insert(u0, (a1.toggleMuteSignal:connect(u85)))
                end

                return function() -- Line: 395; upvalues: u0 (val)
                    for i, j in u0 do
                        if j then
                            j:disconnect()
                        end
                    end
                end
            end,
            v6
        )

        local useCallback_6 = React.useCallback
        v6 = {a1.onVideoPlayerActivated, u254}
        v16 = useCallback_6(
            function() -- Line: 406; upvalues: a1 (val), u254 (ref)
                if a1.onVideoPlayerActivated then
                    a1.onVideoPlayerActivated()
                    return
                end

                u254()
            end,
            v6
        )
        local useMemo_3 = React.useMemo
        v6 = {a1.showPlayButton, u197, u254}
        v17 = useMemo_3(
            function() -- Line: 416; upvalues: a1 (val), u197 (ref), u254 (ref)
                if a1.showPlayButton then
                    return {isVideoPlaying = u197, onPlayButtonActivated = u254}
                end

                return nil
            end,
            v6
        )
        local useMemo_4 = React.useMemo
        v6 = {a1.showProgressBar, u112}
        v18 = useMemo_4(
            function() -- Line: 425; upvalues: a1 (val), u112 (ref)
                if a1.showProgressBar then
                    return {progressBinding = u112}
                end

                return nil
            end,
            v6
        )
        local useEffect_6 = React.useEffect
        v6 = {a1.shouldStartPlayback, u243}

        useEffect_6(
            function() -- Line: 433; upvalues: u103 (ref), a1 (val), u198 (ref), u243 (val), VideoActions (upval)
                local current = u103.current

                if a1.shouldStartPlayback and current then
                    local u8 = current.Played:Connect(function()
                        -- Line: 440
                        -- upvalues: u198 (upval), u243 (upval), VideoActions (upval)
                        u198(true)
                        u243(VideoActions.play)
                    end)
                    local u13 = current.Paused:Connect(function()
                        -- Line: 445
                        -- upvalues: u198 (upval), u243 (upval), VideoActions (upval)
                        u198(false)
                        u243(VideoActions.pause)
                    end)
                    local u18 = current.Ended:Connect(function() -- Line: 450; upvalues: u198 (upval)
                        u198(false)
                    end)

                    return function() -- Line: 454; upvalues: u8 (val), u13 (val), u18 (val)
                        u8:Disconnect()
                        u13:Disconnect()
                        u18:Disconnect()
                    end
                end

                return nil
            end,
            v6
        )

        local useEffect_7 = React.useEffect
        v6 = {a1.shouldStartPlayback}

        useEffect_7(
            function() -- Line: 462; upvalues: a1 (val), u25 (val), u198 (ref)
                if not a1.shouldStartPlayback then
                    u25(false)
                    u198(false)
                end

                return nil
            end,
            v6
        )

        if FFlagLuaAppMediaGalleryGamepadSupport then
            local useEffect_8 = React.useEffect
            v6 = {a1.onPlayingChanged, u197}

            useEffect_8(
                function() -- Line: 473; upvalues: a1 (val), u197 (ref)
                    if a1.onPlayingChanged then
                        a1.onPlayingChanged(u197)
                    end
                end,
                v6
            )

            local useEffect_9 = React.useEffect
            v6 = {a1.onVideoLoadedChanged, u24}

            useEffect_9(
                function() -- Line: 480; upvalues: a1 (val), u24 (val)
                    if a1.onVideoLoadedChanged then
                        a1.onVideoLoadedChanged(u24)
                    end
                end,
                v6
            )
        end
    end

    local createElement = React.createElement
    v4 = if not FFlagLuaAppVideoTileDisableActivation then
        if not FFlagLuaAppEdpMediaGalleryFullScreen then "Frame" else "TextButton"
    else
        if not a1.disableActivation then
            if not FFlagLuaAppEdpMediaGalleryFullScreen then "Frame" else "TextButton"
        else
            "Frame"
    v5 = {}
    v5.Size = a1.Size
    v5.BackgroundTransparency = 1
    v5.BorderSizePixel = 0
    v5.ClipsDescendants = true
    v5.ZIndex = a1.ZIndex
    v5.Text = if not FFlagLuaAppVideoTileDisableActivation then
        if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else ""
    else
        if not a1.disableActivation then
            if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else ""
        else
            nil
    local Activated = React.Event.Activated
    v5[Activated] = if not FFlagLuaAppVideoTileDisableActivation then
        if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else v16
    else
        if not a1.disableActivation then
            if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else v16
        else
            nil
    v5.Selectable = false
    v6 = {}
    v6.Corner = if not a1.cornerRadius then
        nil
    else
        React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, a1.cornerRadius)}
        )
    local createElement_3 = React.createElement
    local v21 = {video = a1.video}
    v21.accessContext = if not FFlagLuaAppHomeMomentVideoFallback then nil else a1.accessContext
    v21.edits = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else u14
    v21.thumbnail = a1.thumbnail
    v21.thumbnailComponentOverride = a1.thumbnailComponentOverride
    local shouldStartPlayback_2 = a1.shouldStartPlayback
        and (if not FFlagLuaAppVideoPlayerTrimAndMusic then true else u15)
    v21.shouldStartPlayback = shouldStartPlayback_2
    v21.muted = u30
    v21.looped = a1.looped
    v21.ScaleType = a1.ScaleType
    v21.cornerRadius = a1.cornerRadius
    v21.onVideoLoaded = v11
    v21.onVideoLooped = a1.onVideoLooped
    v21.onVideoEnded = if not FFlagLuaAppEdpMediaGalleryAutoAdvance then nil else a1.onVideoEnded
    v21.onExclusiveVideoEnded = if not FFlagPromptsVideoSheetSupport then nil else a1.onExclusiveVideoEnded
    v21.onVideoLoadFailed = if not FFlagLuaAppVideoLoadFailureFallback then nil else v12
    v21.ref = if FFlagLuaAppEdpMediaGalleryAutoAdvance then
        u103
    else
        if FFlagLuaAppEdpMediaGalleryFullScreen then
            u103
        else
            if FFlagLuaAppEdpConsoleMediaGalleryVideo then
                u103
            else
                if not FFlagLuaAppEnableNxMRoduxApportioning then nil else u103
    v6.Video = createElement_3(LoadableVideoFrame, v21)
    v6.PlayButton = if FFlagLuaAppVideoTileHideCenterPlayButton then
        if a1.hideCenterPlayButton then
            nil
        else
            if FFlagLuaAppEdpMediaGalleryFullScreen then
                if not u24 or u197 then
                    nil
                else
                    if not FFlagLuaAppMediaGalleryGamepadSupport then
                        React.createElement(
                            RoundIconButton,
                            {
                                icon = "play-large",
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                Selectable = if not v19 then nil else false,
                                onActivated = u254,
                            }
                        )
                    else
                        if u254 == nil then
                            nil
                        else
                            React.createElement(
                                RoundIconButton,
                                {
                                    icon = "play-large",
                                    ZIndex = 2,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    Selectable = if not v19 then nil else false,
                                    onActivated = u254,
                                }
                            )
            else
                if not FFlagLuaAppMediaGalleryGamepadSupport or not u24 or u197 then
                    nil
                else
                    if not FFlagLuaAppMediaGalleryGamepadSupport then
                        React.createElement(
                            RoundIconButton,
                            {
                                icon = "play-large",
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                Selectable = if not v19 then nil else false,
                                onActivated = u254,
                            }
                        )
                    else
                        if u254 == nil then
                            nil
                        else
                            React.createElement(
                                RoundIconButton,
                                {
                                    icon = "play-large",
                                    ZIndex = 2,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    Selectable = if not v19 then nil else false,
                                    onActivated = u254,
                                }
                            )
    else
        if not FFlagLuaAppEnableNxMRoduxApportioning then
            if FFlagLuaAppEdpMediaGalleryFullScreen then
                if not u24 or u197 then
                    nil
                else
                    if not FFlagLuaAppMediaGalleryGamepadSupport then
                        React.createElement(
                            RoundIconButton,
                            {
                                icon = "play-large",
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                Selectable = if not v19 then nil else false,
                                onActivated = u254,
                            }
                        )
                    else
                        if u254 == nil then
                            nil
                        else
                            React.createElement(
                                RoundIconButton,
                                {
                                    icon = "play-large",
                                    ZIndex = 2,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    Selectable = if not v19 then nil else false,
                                    onActivated = u254,
                                }
                            )
            else
                if not FFlagLuaAppMediaGalleryGamepadSupport or not u24 or u197 then
                    nil
                else
                    if not FFlagLuaAppMediaGalleryGamepadSupport then
                        React.createElement(
                            RoundIconButton,
                            {
                                icon = "play-large",
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                Selectable = if not v19 then nil else false,
                                onActivated = u254,
                            }
                        )
                    else
                        if u254 == nil then
                            nil
                        else
                            React.createElement(
                                RoundIconButton,
                                {
                                    icon = "play-large",
                                    ZIndex = 2,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    Selectable = if not v19 then nil else false,
                                    onActivated = u254,
                                }
                            )
        else
            if a1.hideCenterPlayButton then
                nil
            else
                if FFlagLuaAppEdpMediaGalleryFullScreen then
                    if not u24 or u197 then
                        nil
                    else
                        if not FFlagLuaAppMediaGalleryGamepadSupport then
                            React.createElement(
                                RoundIconButton,
                                {
                                    icon = "play-large",
                                    ZIndex = 2,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    Selectable = if not v19 then nil else false,
                                    onActivated = u254,
                                }
                            )
                        else
                            if u254 == nil then
                                nil
                            else
                                React.createElement(
                                    RoundIconButton,
                                    {
                                        icon = "play-large",
                                        ZIndex = 2,
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.fromScale(0.5, 0.5),
                                        Selectable = if not v19 then nil else false,
                                        onActivated = u254,
                                    }
                                )
                else
                    if not FFlagLuaAppMediaGalleryGamepadSupport or not u24 or u197 then
                        nil
                    else
                        if not FFlagLuaAppMediaGalleryGamepadSupport then
                            React.createElement(
                                RoundIconButton,
                                {
                                    icon = "play-large",
                                    ZIndex = 2,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    Selectable = if not v19 then nil else false,
                                    onActivated = u254,
                                }
                            )
                        else
                            if u254 == nil then
                                nil
                            else
                                React.createElement(
                                    RoundIconButton,
                                    {
                                        icon = "play-large",
                                        ZIndex = 2,
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.fromScale(0.5, 0.5),
                                        Selectable = if not v19 then nil else false,
                                        onActivated = u254,
                                    }
                                )
    v6.BottomOverlay = if not showMuteButton then
        nil
    else
        React.createElement(
            VideoPlayerBottomOverlay,
            {
                ZIndex = 10,
                cornerRadius = a1.cornerRadius,
                videoLoaded = u24,
                muteButtonConfig = v13,
                playButtonConfig = if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else v17,
                progressBarConfig = if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else v18,
            }
        )

    return (createElement(v4, v5, v6))
end