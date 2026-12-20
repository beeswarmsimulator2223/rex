-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.CaptureView
-- Decompile time: 14.44 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local RunService = game:GetService("RunService")
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local Icon = Foundation.Icon
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local MomentsCommon = require(Parent.MomentsCommon)
local getCropSize = MomentsCommon.Utils.getCropSize
local getFitSize = MomentsCommon.Utils.getFitSize
local Constants = require(MomentsCreation.Constants)
local getCaptureContent = require(MomentsCreation.Capture.getCaptureContent)
local getCaptureVideoContent = require(MomentsCreation.Capture.getCaptureVideoContent)
local useCreationMusicSync = require(MomentsCreation.Hooks.useCreationMusicSync)
local GetFFlagMomentsTTSAudioOverlay = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local getTtsDuckScalar = require(MomentsCreation.Audio.getTtsDuckScalar)
local fadeVolume = require(MomentsCreation.Audio.fadeVolume)

require(MomentsCreation.Types.CreationFlowTypes)

local function VideoPreviewSurface(a1)
    -- Line: 86
    -- upvalues: React (val), Signals (val), useCreationMusicSync (val), GetFFlagMomentsTTSAudioOverlay (val)
    -- upvalues: fadeVolume (val), getTtsDuckScalar (val), getCaptureVideoContent (val), RunService (val), View (val)
    -- upvalues: getFitSize (val), getCropSize (val)
    -- types: a1: table
    local preview = a1.preview
    local capture = a1.capture
    local timeLength = a1.timeLength
    local u7 = React.useRef(nil)
    local v1, u15 = React.useState(Vector2.new(0, 0))
    local v2, u23 = React.useState(Vector2.new(0, 0))
    local v3, u31 = React.useState(preview.playback.getRegion(false))
    local v4 = {preview}

    React.useEffect(
        function() -- Line: 98; upvalues: Signals (upval), u31 (val), preview (val)
            return Signals.createEffect(function(a1) -- Line: 99; upvalues: u31 (upval), preview (upval)
                u31(preview.playback.getRegion(a1))
            end)
        end,
        v4
    )

    local v5 = useCreationMusicSync(preview, if v3 == nil then timeLength else math.max(0, v3.endTime - v3.startTime), a1.ttsAudio)
    local audio = v5.audio
    local music = v5.music
    local userMuted = v5.userMuted
    local isDucking = v5.isDucking
    local u60 = React.useRef(nil)
    local useEffect_2 = React.useEffect
    local v6 = {audio.timeline.seek, music}

    useEffect_2(
        function() -- Line: 118; upvalues: u60 (val), music (val), audio (val)
            function u60.current() -- Line: 119; upvalues: music (upval), audio (upval)
                if music ~= nil then
                    audio.timeline.seek(0)
                end
            end
        end,
        v6
    )

    v6 = {music, userMuted, isDucking}
    React.useEffect(
        function()
            -- Line: 129
            -- upvalues: u7 (val), GetFFlagMomentsTTSAudioOverlay (upval), music (val), userMuted (val)
            -- upvalues: fadeVolume (upval), isDucking (val), getTtsDuckScalar (upval)
            local current = u7.current

            if current == nil then
                return
            end

            if not GetFFlagMomentsTTSAudioOverlay then
                current.Volume = if music ~= nil then 0 else if not userMuted then 1 else 0
                return
            end

            if music == nil and not userMuted then
                fadeVolume(current, if not isDucking then 1 else 1 * getTtsDuckScalar())
                return
            end

            fadeVolume(current, 0, true)
        end,
        v6
    )

    v6 = {preview, capture, timeLength}
    React.useEffect(
        function()
            -- Line: 148
            -- upvalues: u7 (val), capture (val), getCaptureVideoContent (upval), preview (val), timeLength (val)
            -- upvalues: RunService (upval), u60 (val)
            local current = u7.current

            if current == nil then
                return
            end

            if typeof(capture) ~= "table" then
                local success, err = pcall(Content.fromObject, capture)

                if success and err then
                    current.VideoContent = err
                end
            else
                local v1 = getCaptureVideoContent(capture)

                if v1 ~= nil then
                    current.Video = v1.Uri
                end
            end

            current.Looped = true
            preview.setDuration(timeLength)
            preview.setTimeLength(timeLength)
            preview.setReadiness("Ready")

            local u28 = false
            preview.bindEngine({
                play = function() -- Line: 176; upvalues: current (val)
                    current.Playing = true
                end,
                pause = function() -- Line: 179; upvalues: current (val)
                    current.Playing = false
                end,
                seek = function(a1) -- Line: 182; upvalues: current (val); types: a1: number
                    current.TimePosition = a1
                end,
            })

            local u36 = {}
            local v2 = current.Loaded:Connect(function()
                -- Line: 188
                -- upvalues: u28 (ref), current (val), preview (upval)
                u28 = true

                if 0 < current.TimeLength then
                    preview.setDuration(current.TimeLength)
                    preview.setTimeLength(current.TimeLength)
                end

                current.Playing = true
                preview.setIsPlaying(true)
            end)
            local v3 = current.Played:Connect(function() -- Line: 197; upvalues: u28 (ref), preview (upval)
                u28 = true
                preview.setIsPlaying(true)
            end)
            local v4 = current.Paused:Connect(function() -- Line: 201; upvalues: u28 (ref), preview (upval)
                if u28 then
                    preview.setIsPlaying(false)
                end
            end)
            local RenderStepped = RunService.RenderStepped
            u36[1] = v2
            u36[2] = v3
            u36[3] = v4
            u36[4] = RenderStepped:Connect(function()
                -- Line: 209
                -- upvalues: preview (upval), current (val), u60 (upval)
                preview.setPosition(current.TimePosition)

                local v1 = preview.playback.getRegion(false)

                if v1 == nil then
                    return
                end

                local TimePosition = current.TimePosition

                if v1.endTime - 0.05 <= TimePosition or TimePosition < v1.startTime - 0.05 then
                    current.TimePosition = v1.startTime

                    if u60.current ~= nil then
                        u60.current()
                    end
                end
            end)

            return function() -- Line: 229; upvalues: u36 (val), preview (upval)
                for i, j in u36 do
                    j:Disconnect()
                end

                preview.bindEngine(nil)
            end
        end,
        v6
    )

    local createElement = React.createElement
    v6 = {
        tag = "size-full",
        ClipsDescendants = true,
        onAbsoluteSizeChanged = function(a1) -- Line: 240; upvalues: u15 (val); types: a1: userdata
            u15(a1.AbsoluteSize)
        end,
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        InternalVideoUsage = Enum.InternalVideoUsage.WatchPage,
        Looped = true,
        Position = UDim2.fromScale(0.5, 0.5),
    }
    local v9 = if a1.scaleType ~= Enum.ScaleType.Fit then
        getCropSize(v1, v2)
    else
        getFitSize(v1, v2)
    v8.Size = v9
    v9 = false

    if 0 < v2.X then
        v9 = 0 < v2.Y
    end

    v8.Visible = v9
    v8.ref = u7

    v8[React.Change.Resolution] = function(a1_2) -- Line: 255; upvalues: u23 (val), a1 (val); types: a1_2: userdata
        u23(a1_2.Resolution)

        if a1.onResolutionChanged ~= nil then
            a1.onResolutionChanged(a1_2.Resolution)
        end
    end

    v7.Media = createElement_2("VideoFrame", v8)
    v7.Overlay = React.createElement(
        View,
        {tag = "size-full", ZIndex = 2},
        a1.children
    )

    return createElement(View, v6, v7)
end

local function ScreenshotPreviewSurface(a1)
    -- Line: 282
    -- upvalues: useCreationMusicSync (val), Constants (val), React (val), View (val), getCaptureContent (val)
    -- types: a1: table
    local preview = a1.preview
    local capture = a1.capture
    local v1 = useCreationMusicSync(preview, Constants.ScreenshotMusicDuration, a1.ttsAudio)
    local music = v1.music
    local elapsed = v1.audio.timeline.elapsed
    local v2 = {preview, capture}

    React.useEffect(
        function() -- Line: 295; upvalues: preview (val), Constants (upval)
            preview.bindEngine(nil)
            preview.setDuration(Constants.ScreenshotMusicDuration)
            preview.setTimeLength(Constants.ScreenshotMusicDuration)
            preview.setPosition(0)
            preview.setReadiness("Ready")
        end,
        v2
    )

    v2 = {preview, music, elapsed}
    React.useEffect(
        function() -- Line: 307; upvalues: preview (val), music (val), elapsed (val), Constants (upval)
            preview.setPosition(if music == nil then 0 else math.clamp(elapsed, 0, Constants.ScreenshotMusicDuration))
        end,
        v2
    )

    return React.createElement(
        View,
        {tag = "size-full", onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged},
        {
            Overlay = React.createElement(
                React.Fragment,
                {},
                a1.children
            ),
            Media = React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    ImageContent = getCaptureContent(a1.capture),
                    ScaleType = a1.scaleType,
                    Size = UDim2.fromScale(1, 1),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 326
    -- upvalues: useTokens (val), React (val), Signals (val), View (val), Icon (val), BuilderIcons (val)
    -- upvalues: VideoPreviewSurface (val), ScreenshotPreviewSurface (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u10 = React.useState(a1.preview.getCapture(false))
    local useEffect = React.useEffect
    local v3 = {a1.preview}

    useEffect(
        function() -- Line: 332; upvalues: a1 (val), u10 (val), Signals (upval)
            local onWindowElapsed
            local preview = a1.preview
            local u2 = nil
            local u3 = nil
            local u4 = false

            function onWindowElapsed()
                -- Line: 344
                -- upvalues: u4 (ref), u3 (ref), u10 (upval), u2 (ref), onWindowElapsed (val)
                if not u4 then
                    u2 = nil
                    return
                end

                u4 = false
                local v1 = u3
                u3 = nil

                u10(v1)

                u2 = task.delay(0.2, onWindowElapsed)
            end

            local u9 = Signals.createEffect(function(a1)
                -- Line: 356
                -- upvalues: preview (val), u2 (ref), u10 (upval), onWindowElapsed (val), u3 (ref), u4 (ref)
                local v1 = preview.getCapture(a1)

                if u2 == nil then
                    u10(v1)

                    u2 = task.delay(0.2, onWindowElapsed)

                    return
                end

                u3 = v1
                u4 = true
            end)

            return function() -- Line: 367; upvalues: u2 (ref), u9 (val)
                if u2 ~= nil then
                    task.cancel(u2)

                    u2 = nil
                end

                u9()
            end
        end,
        v3
    )

    if v2 == nil then
        return React.createElement(
            View,
            {
                tag = "size-full radius-large bg-shift-200",
                onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
            },
            {
                EmptyState = React.createElement(
                    Icon,
                    {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        name = BuilderIcons.Icon.Image,
                        Position = UDim2.fromScale(0.5, 0.5),
                        size = v1.Size.Size_1200,
                        style = v1.Color.Shift.Shift_400,
                    }
                ),
            }
        )
    end

    if v2.CaptureType == Enum.CaptureType.Video then
        return React.createElement(
            View,
            {tag = "size-full", onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged},
            {
                Preview = React.createElement(
                    VideoPreviewSurface,
                    {
                        preview = a1.preview,
                        capture = v2,
                        scaleType = a1.scaleType,
                        timeLength = v2.TimeLength or 0,
                        onResolutionChanged = a1.onResolutionChanged,
                        ttsAudio = a1.ttsAudio,
                    },
                    a1.children
                ),
            }
        )
    end

    return React.createElement(
        ScreenshotPreviewSurface,
        {
            preview = a1.preview,
            capture = v2,
            scaleType = a1.scaleType,
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
            ttsAudio = a1.ttsAudio,
        },
        a1.children
    )
end