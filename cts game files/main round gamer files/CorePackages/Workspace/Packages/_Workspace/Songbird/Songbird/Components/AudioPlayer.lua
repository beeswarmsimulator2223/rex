-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.AudioPlayer
-- Decompile time: 22.16 ms

local Songbird = script:FindFirstAncestor("Songbird")
local Cryo = require(Songbird.Parent.Cryo)
local Foundation = require(Songbird.Parent.Foundation)
local MediaPlayback = require(Songbird.Parent.MediaPlayback)
local React = require(Songbird.Parent.React)
local ReactUtils = require(Songbird.Parent.ReactUtils)
local SignalsReact = require(Songbird.Parent.SignalsReact)
local useLocalization = require(Songbird.Parent.Localization).Hooks.useLocalization
local RoundIconButton = require(Songbird.Components.RoundIconButton)
local AudioPlaybackTimeline = require(Songbird.Components.AudioPlaybackTimeline)

require(Songbird.types)

local AnalyticActions = require(Songbird.Analytics.AnalyticActions)
local sendAudioPlayerAnalytics = require(Songbird.Analytics.sendAudioPlayerAnalytics)
local useStopSongOnPageNavigation = require(Songbird.Hooks.useStopSongOnPageNavigation)
local GetFFlagAudioPlayerCanSkipTracks = require(Songbird.Parent.SharedFlags).GetFFlagAudioPlayerCanSkipTracks
local getFFlagAudioPreviewLua = MediaPlayback.getFFlagAudioPreviewLua
local getAudioPlaybackStore = MediaPlayback.getAudioPlaybackStore
local useAudioStore = MediaPlayback.useAudioStore
local useCallback = React.useCallback
local useRef = React.useRef
local useEffect = React.useEffect
local createNextOrder = ReactUtils.createNextOrder
local usePrevious = ReactUtils.usePrevious
local useSignalState = SignalsReact.useSignalState
local useSignalBinding = SignalsReact.useSignalBinding
local u73 = {isNavigationFocus = true}
local u77 = Vector2.new(320, 320)

return function(a1)
    -- Line: 61
    -- upvalues: Cryo (val), u73 (val), createNextOrder (val), useLocalization (val), useAudioStore (val)
    -- upvalues: getFFlagAudioPreviewLua (val), useSignalState (val), useSignalBinding (val)
    -- upvalues: GetFFlagAudioPlayerCanSkipTracks (val), getAudioPlaybackStore (val), useCallback (val)
    -- upvalues: sendAudioPlayerAnalytics (val), AnalyticActions (val), useRef (val), useStopSongOnPageNavigation (val)
    -- upvalues: usePrevious (val), useEffect (val), React (val), Foundation (val), u77 (val)
    -- upvalues: AudioPlaybackTimeline (val), RoundIconButton (val)
    -- types: a1: table
    local v1, v2
    local u6 = Cryo.Dictionary.join(u73, a1)
    local v3 = createNextOrder()
    local v4 = useLocalization({songPreview = "Feature.SongDetails.Label.SongPreview"})
    local u23 = useAudioStore(u6.audio.assetId, if not getFFlagAudioPreviewLua() then nil else u6.audio.isPrivate)
    local u26 = useSignalState(u23.getIsPlaying)
    local u29 = useSignalState(u23.getIsElapsed)
    local u32 = useSignalState(u23.getDuration)
    local u35 = useSignalBinding(u23.getElapsed)
    local u41 = if not GetFFlagAudioPlayerCanSkipTracks() then
        nil
    else
        useSignalState(getAudioPlaybackStore)
    local v5 = if not GetFFlagAudioPlayerCanSkipTracks() then nil else useSignalState(u41.hasNextSong)
    local v6 = if not GetFFlagAudioPlayerCanSkipTracks() then nil else useSignalState(u41.hasPrevSong)
    local v7 = v5 or v6
    local v8 = {u6.audio.assetId, u6.audio.thumbnail, u6.analyticsSource, u35}
    local u76 = useCallback(
        function(a1) -- Line: 90; upvalues: u6 (val), sendAudioPlayerAnalytics (upval), u35 (val)
            local v1 = u6.audio.assetId:gsub("rbxassetid://", "")
            local v2 = if not u6.audio.thumbnailAssetId then
                nil
            else
                u6.audio.thumbnailAssetId:gsub("rbxassetid://", "")

            sendAudioPlayerAnalytics({
                action = a1,
                songId = v1,
                thumbnailId = v2 or "-1",
                source = u6.analyticsSource,
                listenDurationSeconds = u35:getValue(),
            })
        end,
        v8
    )
    local v9 = {u76}
    local u81 = useCallback(
        function() -- Line: 117; upvalues: u76 (val), AnalyticActions (upval)
            u76(AnalyticActions.AudioElapsed)
            u76(AnalyticActions.AudioStopped)
        end,
        v9
    )
    local u84 = useRef(false)
    local v10 = {u23.pause, u26}
    v9 = useCallback(
        function() -- Line: 124; upvalues: u84 (val), u26 (val), u23 (val)
            u84.current = u26
            u23.pause()
        end,
        v10
    )
    local v11 = {u23.seek, u32}
    local v12 = useCallback(
        function(a1) -- Line: 129; upvalues: u23 (val), u32 (val); types: a1: number
            u23.seek(u32 * a1)
        end,
        v11
    )
    local v13 = {u23.play}
    v10 = useCallback(
        function() -- Line: 133; upvalues: u84 (val), u23 (val)
            if u84.current then
                u23.play()
            end
        end,
        v13
    )
    local v14 = {}
    local play = u23.play
    local pause = u23.pause
    local v15 = if not GetFFlagAudioPlayerCanSkipTracks() then nil else u41
    v14[1] = play
    v14[2] = pause
    v14[3] = u26
    v14[4] = v15
    v11 = useCallback(
        function()
            -- Line: 140
            -- upvalues: u26 (val), u76 (val), AnalyticActions (upval), u23 (val)
            -- upvalues: GetFFlagAudioPlayerCanSkipTracks (upval), u41 (val), getAudioPlaybackStore (upval)
            if u26 then
                u76(AnalyticActions.AudioPause)
                u76(AnalyticActions.AudioStopped)
                u23.pause()

                return
            end

            u76(AnalyticActions.AudioPlay)

            if not GetFFlagAudioPlayerCanSkipTracks() then
                getAudioPlaybackStore(false).pauseAll()
            else
                u41.pauseAll()
            end

            u23.play()
        end,
        v14
    )
    local v16 = {u76}

    useStopSongOnPageNavigation(
        u6.isNavigationFocus,
        (useCallback(
            function() -- Line: 163; upvalues: u76 (val), AnalyticActions (upval)
                u76(AnalyticActions.AudioStopped)
            end,
            v16
        ))
    )

    local u147 = usePrevious(u29)
    local v17 = {u29}

    useEffect(
        function() -- Line: 169; upvalues: u29 (val), u147 (val), u81 (val)
            if u29 and not u147 then
                u81()
            end
        end,
        v17
    )

    local createElement = React.createElement
    local View = Foundation.View
    v17 = {tag = "auto-xy col align-x-center gap-large", LayoutOrder = u6.LayoutOrder}
    v15 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v18 = {
        AlbumArt = React.createElement(
            Foundation.Image,
            {
                tag = "size-full shrink bg-surface-100 radius-medium",
                aspectRatio = 1,
                sizeConstraint = {MaxSize = u77},
                Image = u6.audio.thumbnail,
                LayoutOrder = v3(),
            }
        ),
    }
    local createElement_4 = React.createElement
    local View_3 = Foundation.View
    local v19 = {tag = "size-full-0 auto-y grow col align-x-center gap-medium", LayoutOrder = v3()}
    local v20 = {
        Title = React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy text-heading-small content-emphasis text-truncate-end",
                Text = u6.audio.title,
                LayoutOrder = v3(),
            }
        ),
    }
    v20.Artist = if getFFlagAudioPreviewLua() then
        nil
    else
        React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy text-body-large content-default text-truncate-end",
                Text = u6.audio.artist,
                LayoutOrder = v3(),
            }
        )

    if not getFFlagAudioPreviewLua() then
        v2 = nil
    else
        v2 = React.createElement(
            Foundation.View,
            {tag = "row align-x-center align-y-center gap-xsmall auto-xy", LayoutOrder = v3()},
            {
                Artist = React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy text-body-large text-truncate-end content-default",
                        LayoutOrder = 1,
                        Text = u6.audio.artist,
                    }
                ),
                SongPreviewSeparator = if not u6.audio.isPrivate then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {tag = "auto-xy text-body-large content-default", Text = "·", LayoutOrder = 2}
                    ),
                SongPreviewLabel = if not u6.audio.isPrivate then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-body-large content-default",
                            LayoutOrder = 3,
                            Text = v4.songPreview,
                        }
                    ),
            }
        )
    end

    v20.ArtistRow = v2
    v18.Info = createElement_4(View_3, v19, v20)
    v15.AudioDetails = createElement_2(
        View_2,
        {tag = "size-full-0 auto-y col align-x-center gap-xlarge"},
        v18
    )
    v15.PlaybackProgress = React.createElement(
        AudioPlaybackTimeline,
        {
            LayoutOrder = v3(),
            duration = u32,
            elapsed = u35,
            onDragTimeline = v12,
            onDragTimelineStart = v9,
            onDragTimelineEnd = v10,
        }
    )
    local createElement_11 = React.createElement
    local View_5 = Foundation.View
    local v21 = {tag = "auto-xy row gap-medium align-y-center", LayoutOrder = v3()}
    v18 = {
        PrevButton = if not GetFFlagAudioPlayerCanSkipTracks() or not v7 then
            nil
        else
            React.createElement(
                Foundation.IconButton,
                {
                    icon = Foundation.Enums.IconName.SkipStartLarge,
                    isDisabled = not v6,
                    onActivated = u41.playPrevSong,
                    LayoutOrder = v3(),
                }
            ),
    }

    if not GetFFlagAudioPlayerCanSkipTracks() then
        v1 = React.createElement(
            RoundIconButton,
            {
                icon = if not u26 then "icons/controls/media-play-medium" else "icons/controls/media-pause-medium",
                onActivated = v11,
                LayoutOrder = v3(),
            }
        )
    else
        local createElement_13 = React.createElement
        local IconButton_2 = Foundation.IconButton
        v19 = {isCircular = true}
        local PauseLarge = if not u26 then
            Foundation.Enums.IconName.PlayLarge
        else
            Foundation.Enums.IconName.PauseLarge
        v19.icon = PauseLarge
        v19.variant = Foundation.Enums.ButtonVariant.Emphasis
        v19.onActivated = v11
        v19.LayoutOrder = v3()
        v1 = createElement_13(IconButton_2, v19)
    end

    v18.PlaybackToggleButton = v1
    v18.NextButton = if not GetFFlagAudioPlayerCanSkipTracks() or not v7 then
        nil
    else
        React.createElement(
            Foundation.IconButton,
            {
                icon = Foundation.Enums.IconName.SkipEndLarge,
                isDisabled = not v5,
                onActivated = u41.playNextSong,
                LayoutOrder = v3(),
            }
        )
    v15.PlaybackControls = createElement_11(View_5, v21, v18)

    return createElement(View, v17, v15)
end