-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useUnifiedPlayback
-- Decompile time: 7.37 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useAudioPlayback = require(MomentsCommon.Hooks.useAudioPlayback)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useImageDisplay = require(MomentsCommon.Hooks.useImageDisplay)
local useMemo = React.useMemo
local useRef = React.useRef
local useToggleState = require(MomentsCommon.Hooks.useToggleState)
local useVideoPlayback = require(MomentsCommon.Hooks.useVideoPlayback)
local Signal = require(MomentsCommon.Utils.Signal)
local Constants = require(MomentsCommon.Constants)

require(MomentsCommon.Types)

local u42 = {autoplay = false, looping = false, edits = {}}

return function(a1, a2)
    -- Line: 40
    -- upvalues: Cryo (val), u42 (val), useToggleState (val), useRef (val), Signal (val), useMemo (val), Constants (val)
    -- upvalues: useAudioPlayback (val), useVideoPlayback (val), useImageDisplay (val), useCallback (val)
    -- upvalues: useEffect (val)
    -- types: a1: boolean, a2: table
    local u7 = Cryo.Dictionary.union(u42, a2)
    local u10 = useToggleState(false)
    local u13 = useToggleState(false)
    local u18 = useRef(Signal.new())
    local v1 = {u7.edits}
    local u23 = useMemo(
        function() -- Line: 49; upvalues: u7 (val)
            if u7.edits.music then
                return u7.edits.music.assetId
            end

            return nil
        end,
        v1
    )
    local v2 = {u7.edits, u7.captureType}
    local u29 = useMemo(
        function() -- Line: 57; upvalues: u7 (val), Constants (upval)
            if u7.captureType == Enum.CaptureType.Screenshot then
                return NumberRange.new(0, Constants.ScreenshotMusicDuration)
            end

            if u7.edits.trim then
                return NumberRange.new(u7.edits.trim.startTime, u7.edits.trim.endTime)
            end

            return NumberRange.new(0, (1 / 0))
        end,
        v2
    )
    local v3 = {u7.edits, u29}
    local u41 = useAudioPlayback(
        a1,
        u23,
        {
            playbackRegion = useMemo(
                function() -- Line: 69; upvalues: u7 (val), u29 (val)
                    if u7.edits.music then
                        return NumberRange.new(u7.edits.music.startTime, u7.edits.music.startTime + (u29.Max - u29.Min))
                    end

                    return NumberRange.new(0, (1 / 0))
                end,
                v3
            ),
            looping = a2.looping,
        }
    )
    local u55 = useVideoPlayback(
        a1,
        if u7.captureType ~= Enum.CaptureType.Screenshot then u7.content else nil,
        {playbackRegion = u29, looping = a2.looping}
    )
    local u67 = useImageDisplay(a1, if u7.captureType ~= Enum.CaptureType.Screenshot then nil else u7.content)
    local v4 = {u55.timeline.seek, u41.timeline.seek}
    local v5 = useCallback(
        function(a1) -- Line: 94; upvalues: u55 (val), u41 (val); types: a1: number
            if u55.ref.current and u55.ref.current.IsLoaded then
                u55.timeline.seek(a1)
                u41.timeline.seek(a1)
            end
        end,
        v4
    )
    local v6 = {a1}

    useEffect(
        function() -- Line: 103; upvalues: u55 (val), u67 (val), a1 (val), u10 (val)
            if u55.ref.current and u55.ref.current.IsLoaded then
                if a1 then
                    u10.enable()
                    return
                end

                u10.disable()

                return
            end

            if u67.ref.current and u67.isLoadedRef.current then
                if a1 then
                    u10.enable()
                    return
                end

                u10.disable()
            end
        end,
        v6
    )

    v6 = {u10.enabled}
    useEffect(
        function() -- Line: 118; upvalues: u55 (val), u67 (val), u10 (val), u41 (val)
            if u55.ref.current and u55.ref.current.IsLoaded then
                if u10.enabled then
                    u55.playback.play()
                    u41.playback.play()

                    return
                end

                u55.playback.pause()
                u41.playback.pause()

                return
            end

            if u67.ref.current and u67.isLoadedRef.current then
                if u10.enabled then
                    u55.playback.play()
                    u41.playback.play()

                    return
                end

                u55.playback.pause()
                u41.playback.pause()
            end
        end,
        v6
    )

    v6 = {u13.enabled, u23}
    useEffect(
        function() -- Line: 135; upvalues: u13 (val), u41 (val), u23 (val), u55 (val)
            if not u13.enabled then
                u41.volume.unmute()
            else
                u41.volume.mute()
            end

            if not u23 and not u13.enabled then
                u55.volume.unmute()
                return
            end

            u55.volume.mute()
        end,
        v6
    )

    v6 = {a1, u7.autoplay}
    local u110 = useCallback(
        function(a1_2) -- Line: 149; upvalues: a1 (val), u7 (val), u10 (val), u18 (val)
            if a1 and u7.autoplay then
                u10.enable()
            end

            u18.current:fire(a1_2)
        end,
        v6
    )
    local v7 = {u110}
    local u115 = useCallback(
        function() -- Line: 156; upvalues: u110 (val)
            u110(Enum.AssetType.Image)
        end,
        v7
    )
    local v8 = {u110}
    local u120 = useCallback(
        function() -- Line: 160; upvalues: u110 (val)
            u110(Enum.AssetType.Video)
        end,
        v8
    )
    local v9 = {u41.timeline.seek}
    local u126 = useCallback(
        function() -- Line: 164; upvalues: u41 (val)
            u41.timeline.seek(0)
        end,
        v9
    )
    local v10 = {u120, u126, u115}

    useEffect(
        function() -- Line: 168; upvalues: u55 (val), u126 (val), u120 (val), u67 (val), u115 (val)
            local u0 = {}

            if u55.onVideoDidLoopSignalRef.current then
                table.insert(u0, (u55.onVideoDidLoopSignalRef.current:connect(u126)))
            end

            if u55.onVideoLoadedSignalRef.current then
                table.insert(u0, (u55.onVideoLoadedSignalRef.current:connect(u120)))
            end

            if u67.onImageLoadedSignalRef.current then
                table.insert(u0, (u67.onImageLoadedSignalRef.current:connect(u115)))
            end

            return function() -- Line: 183; upvalues: u0 (val)
                for i, j in u0 do
                    j.disconnect()
                end
            end
        end,
        v10
    )

    return {
        timeline = if u7.captureType ~= Enum.CaptureType.Video then
            {
                duration = Constants.ScreenshotMusicDuration,
                elapsed = u41.timeline.elapsed,
                seek = v5,
                timeLength = Constants.ScreenshotMusicDuration,
                timePosition = u41.timeline.timePosition,
            }
        else
            {
                duration = u55.timeline.duration,
                elapsed = u55.timeline.elapsed,
                seek = v5,
                timeLength = u55.timeline.timeLength,
                timePosition = u55.timeline.timePosition,
            },
        playback = {
            isPlaying = u10.enabled,
            pause = u10.disable,
            play = u10.enable,
            toggle = u10.toggle,
        },
        volume = {
            isMuted = u13.enabled,
            mute = u13.enable,
            unmute = u13.disable,
            toggle = u13.toggle,
        },
        audio = {
            timeLength = u41.timeline.timeLength,
            timePosition = u41.timeline.timePosition,
        },
        onContentLoadedSignalRef = u18,
        imageRef = u67.updateRef,
        videoRef = u55.updateRef,
        audioRef = u41.ref,
    }
end