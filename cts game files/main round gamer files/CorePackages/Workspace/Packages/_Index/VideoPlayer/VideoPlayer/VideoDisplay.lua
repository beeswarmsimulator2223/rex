-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoPlayer.VideoPlayer.VideoDisplay
-- Decompile time: 12.12 ms

local Parent = script:FindFirstAncestor("VideoPlayer").Parent
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)
local VideoPlayerWrapper = require(script.Parent.VideoPlayerWrapper)
local VideoLoadingState = require(script.Parent.VideoLoadingState)

return function(a1)
    -- Line: 56
    -- upvalues: React (val), VideoLoadingState (val), UserGameSettings (val), ArgCheck (val), RunService (val)
    -- upvalues: VideoPlayerWrapper (val)
    -- types: a1: table
    local v1
    local v2 = React.useRef(nil)
    local v3 = React.useRef(nil)
    local u10 = a1.videoPlayerRef or v3
    local u14 = React.useRef(0)
    local u18 = React.useRef(0)
    local u22 = React.useRef(false)
    local u26, u27 = React.useState(false)
    local v4, u33 = React.useState(VideoLoadingState.Idle)
    local shouldStartPlayback = a1.shouldStartPlayback

    if not shouldStartPlayback then
        shouldStartPlayback = a1.loadImmediately == true
    end

    local u41 = React.useRef(nil)
    u41.current = a1.onLoadingStateChanged
    local u47 = React.useRef(nil)
    u47.current = a1.onVideoLoaded
    local u52 = React.useRef(nil)
    u52.current = a1.onAspectRatioChanged
    local u57 = React.useRef(nil)
    u57.current = a1.onVideoProgressChanged
    local u62 = React.useRef(a1.startPlaybackProgress)
    u62.current = a1.startPlaybackProgress
    local u67 = React.useRef(false)
    local u73 = React.useCallback(
        function(a1) -- Line: 80; upvalues: u33 (val), u41 (val)
            u33(a1)

            if u41.current then
                u41.current(a1)
            end
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.onVideoLooped}
    local v6 = useCallback_2(
        function() -- Line: 87; upvalues: u14 (val), a1 (val)
            u14.current = u14.current + 1

            if a1.onVideoLooped then
                a1.onVideoLooped()
            end
        end,
        v5
    )
    local useEffect = React.useEffect
    local v7 = {a1.video}

    useEffect(
        function() -- Line: 94; upvalues: u14 (val), u18 (val), u22 (val)
            u14.current = 0
            u18.current = 0
            u22.current = false
        end,
        v7
    )

    local useEffect_2 = React.useEffect
    v7 = {a1.videoPlaybackStateRef}

    useEffect_2(
        function() -- Line: 100; upvalues: a1 (val), u10 (val), u14 (val), u18 (val), UserGameSettings (upval)
            local videoPlaybackStateRef = a1.videoPlaybackStateRef

            if videoPlaybackStateRef == nil then
                return
            end

            local function u2()
                -- Line: 106
                -- upvalues: u10 (upval), u14 (upval), u18 (upval), UserGameSettings (upval)
                local current = u10.current

                if not current then
                    return nil
                end

                return {
                    isPlaying = current.IsPlaying,
                    playbackPositionMs = math.round((math.max(0, current.TimePosition)) * 1000),
                    videoLengthMs = if not (0 < current.TimeLength) then
                        nil
                    else
                        math.round(current.TimeLength * 1000),
                    loopCount = u14.current,
                    endedCount = u18.current,
                    audioLevel = math.clamp(current.Volume * UserGameSettings.MasterVolume, 0, 1),
                }
            end

            videoPlaybackStateRef.current = u2

            return function() -- Line: 123; upvalues: videoPlaybackStateRef (val), u2 (val)
                if videoPlaybackStateRef.current == u2 then
                    videoPlaybackStateRef.current = nil
                end
            end
        end,
        v7
    )

    local useEffect_3 = React.useEffect
    v7 = {a1.video, shouldStartPlayback}

    useEffect_3(
        function()
            -- Line: 130
            -- upvalues: u27 (val), shouldStartPlayback (val), u73 (val), VideoLoadingState (upval), u10 (val)
            -- upvalues: ArgCheck (upval), u62 (val), u67 (val), u47 (val), u52 (val)
            u27(false)

            if not shouldStartPlayback then
                u73(VideoLoadingState.Idle)
                return
            end

            local current = u10.current
            ArgCheck.assert(current ~= nil, "VideoDisplay expects videoPlayer ref to be set before loading")
            u73(VideoLoadingState.Loading)

            local u22 = false
            task.spawn(function()
                -- Line: 140
                -- upvalues: current (val), u22 (ref), u73 (upval), VideoLoadingState (upval), u62 (upval), u67 (upval)
                -- upvalues: u47 (upval), u52 (upval), u27 (upval)
                local v1 = tick()
                local success, err = pcall(function() -- Line: 142; upvalues: current (upval)
                    return current:LoadAsync()
                end)

                if u22 then
                    return
                end

                if success and err == Enum.AssetFetchStatus.Success then
                    local current_2 = u62.current

                    if current_2 ~= nil then
                        current.TimePosition = (math.clamp(current_2, 0, 1)) * current.TimeLength
                        u67.current = true
                    end

                    if u47.current then
                        u47.current(current.TimeLength, tick() - v1)
                    end

                    local Resolution = current.Resolution

                    if u52.current and Resolution and 0 < Resolution.Y then
                        u52.current(Resolution.X / Resolution.Y)
                    end

                    u27(true)
                    u73(VideoLoadingState.Loaded)

                    return
                end

                u73(VideoLoadingState.Failed)
            end)

            return function() -- Line: 167; upvalues: u22 (ref)
                u22 = true
            end
        end,
        v7
    )

    local useCallback_3 = React.useCallback
    v7 = {a1.onVideoEnded}
    local v8 = useCallback_3(
        function() -- Line: 172; upvalues: u22 (val), u18 (val), a1 (val)
            u22.current = true
            u18.current = u18.current + 1

            if a1.onVideoEnded then
                a1.onVideoEnded()
            end
        end,
        v7
    )
    local useEffect_4 = React.useEffect
    local v9 = {u26, a1.preservePlaybackPosition, a1.shouldStartPlayback}

    useEffect_4(
        function() -- Line: 181; upvalues: u26 (val), u10 (val), ArgCheck (upval), u67 (val), u22 (val), a1 (val)
            if not u26 then
                return
            end

            local current = u10.current
            ArgCheck.assert(current ~= nil, "VideoDisplay expects videoPlayer ref to be set before playback")

            if u67.current then
                u67.current = false
            elseif not u22.current then
                if a1.shouldStartPlayback and not a1.preservePlaybackPosition then
                    current.TimePosition = 0
                end
            elseif a1.shouldStartPlayback then
                current.TimePosition = 0
                u22.current = false
            elseif a1.shouldStartPlayback and not a1.preservePlaybackPosition then
                current.TimePosition = 0
            end

            if a1.shouldStartPlayback then
                current:Play()
                return
            end

            current:Pause()
        end,
        v9
    )

    v9 = {u26}
    React.useEffect(
        function() -- Line: 210; upvalues: u26 (val), u10 (val), ArgCheck (upval), RunService (upval), u57 (val)
            if not u26 then
                return
            end

            local current = u10.current
            ArgCheck.assert(current ~= nil, "VideoDisplay expects videoPlayer ref to be set before reporting progress")

            local u17 = RunService.RenderStepped:Connect(function() -- Line: 216; upvalues: u57 (upval), current (val)
                local current_2 = u57.current

                if current_2 then
                    current_2(if not (0 < current.TimeLength) then 0 else current.TimePosition / current.TimeLength)
                end
            end)

            return function() -- Line: 224; upvalues: u17 (val)
                u17:Disconnect()
            end
        end,
        v9
    )

    local createElement = React.createElement
    v9 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Selectable = false,
        Size = a1.Size,
        ZIndex = a1.ZIndex,
    }
    local v10 = {
        Corner = if not a1.cornerRadius then
            nil
        else
            React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, a1.cornerRadius)}
            ),
    }

    if not a1.thumbnail or a1.thumbnail == "" then
        v1 = nil
    else
        v1 = React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 1,
                Image = a1.thumbnail,
                Size = UDim2.fromScale(1, 1),
                ScaleType = a1.ScaleType,
            },
            {
                Corner = if not a1.cornerRadius then
                    nil
                else
                    React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, a1.cornerRadius)}
                    ),
            }
        )
    end

    v10.Thumbnail = v1
    local createElement_5 = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1),
        ScaleType = a1.ScaleType,
    }
    local shouldStartPlayback_2 = false

    if v4 ~= VideoLoadingState.Failed then
        shouldStartPlayback_2 = a1.shouldStartPlayback or a1.showVideoWhenPaused == true
    end

    v11.Visible = shouldStartPlayback_2
    v11.ref = v2
    v10.VideoDisplay = createElement_5(
        "VideoDisplay",
        v11,
        {
            Corner = if not a1.cornerRadius then
                nil
            else
                React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, a1.cornerRadius)}
                ),
            VideoPlayer = React.createElement(
                VideoPlayerWrapper,
                {
                    video = a1.video,
                    muted = a1.muted,
                    looped = a1.looped,
                    internalVideoUsage = a1.internalVideoUsage,
                    videoPlayerRef = u10,
                    videoDisplayRef = v2,
                    onVideoLooped = v6,
                    onVideoEnded = v8,
                }
            ),
        }
    )

    return createElement("Frame", v9, v10)
end