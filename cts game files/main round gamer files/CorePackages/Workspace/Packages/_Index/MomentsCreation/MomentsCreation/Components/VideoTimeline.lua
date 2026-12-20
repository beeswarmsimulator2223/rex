-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.VideoTimeline
-- Decompile time: 6.21 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local useEffect = React.useEffect
local useMemo = React.useMemo
local useState = React.useState
local useTokens = Foundation.Hooks.useTokens
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState
local getCaptureVideoContent = require(MomentsCreation.Capture.getCaptureVideoContent)
local sampleVideoFrames = require(MomentsCreation.Capture.sampleVideoFrames)
local useTimelineSeekController = require(MomentsCreation.Hooks.useTimelineSeekController)
local FFlagMomentsTTSScrubberDragInOverlay = require(MomentsCreation.Flags.FFlagMomentsTTSScrubberDragInOverlay)
local FFlagMomentsScrubberSeekOnRelease = require(MomentsCreation.Flags.FFlagMomentsScrubberSeekOnRelease)

require(MomentsCreation.Types.CreationFlowTypes)

return function(a1)
    -- Line: 56
    -- upvalues: useTokens (val), useSignalState (val), useTimelineSeekController (val), useState (val), useEffect (val)
    -- upvalues: getCaptureVideoContent (val), sampleVideoFrames (val), useMemo (val), React (val), View (val)
    -- upvalues: Signals (val), FFlagMomentsScrubberSeekOnRelease (val), useSignalBinding (val)
    -- upvalues: FFlagMomentsTTSScrubberDragInOverlay (val)
    -- types: a1: table
    local playback = a1.playback
    local v1 = useTokens()
    local v2 = a1.height or 50
    local interactive = if a1.interactive == nil then false else a1.interactive
    local u12 = useSignalState(playback.getDuration)
    local u15 = useSignalState(playback.getRegion)
    local u30 = useTimelineSeekController(playback, a1.onSeek, interactive, a1.dragOnly == true)
    local containerRef = u30.containerRef
    local dragDetectorRef = u30.dragDetectorRef
    local playheadDragDetectorRef = u30.playheadDragDetectorRef
    local u36, u37 = useState({})
    local v3 = {a1.capture, u12, u15}

    useEffect(
        function()
            -- Line: 74
            -- upvalues: a1 (val), u12 (val), getCaptureVideoContent (upval), u15 (val), sampleVideoFrames (upval)
            -- upvalues: u37 (val)
            if a1.capture ~= nil and not (u12 <= 0) then
                local v1 = getCaptureVideoContent(a1.capture)

                if v1 == nil and typeof(a1.capture) ~= "table" then
                    local success, err = pcall(Content.fromObject, a1.capture)

                    if success then
                        v1 = err
                    end
                end

                if v1 ~= nil then
                    local startTime = if u15 == nil then 0 else u15.startTime
                    sampleVideoFrames(v1, u12, u37, startTime)
                end
            end
        end,
        v3
    )

    v3 = {u12, u36}
    local v4 = useMemo(
        function() -- Line: 91; upvalues: u12 (val), u36 (val), React (upval), View (upval)
            local createElement, v1, v2, v3
            local v4 = {}

            for i = 1, (math.max(1, (math.floor(u12)))) do
                v1 = u36[i]
                v2 = "frame_" .. i
                createElement = React.createElement
                v3 = {
                    content = React.createElement(
                        "ImageLabel",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(1, 1),
                            ImageContent = v1 and v1.Image,
                            ScaleType = Enum.ScaleType.Crop,
                        }
                    ),
                }
                v4[v2] = (createElement(
                    View,
                    {tag = "shrink size-full-full bg-system-neutral", LayoutOrder = i},
                    v3
                ))
            end

            return v4
        end,
        v3
    )
    local v5 = {playback, u30.getDragFraction}
    v3 = useSignalBinding(
        (useMemo(
            function()
                -- Line: 112
                -- upvalues: Signals (upval), FFlagMomentsScrubberSeekOnRelease (upval), u30 (val), playback (val)
                return Signals.createComputed(function(a1)
                    -- Line: 113
                    -- upvalues: FFlagMomentsScrubberSeekOnRelease (upval), u30 (upval), playback (upval)
                    local v1

                    if FFlagMomentsScrubberSeekOnRelease and u30.getDragFraction ~= nil then
                        v1 = u30.getDragFraction(a1)

                        if v1 ~= nil then
                            return (math.clamp(v1, 0, 1))
                        end
                    end

                    v1 = playback.getDuration(a1)

                    if v1 <= 0 then
                        return 0
                    end

                    return (math.clamp(playback.getPosition(a1) / v1, 0, 1))
                end)
            end,
            v5
        ))
    )

    if a1.playheadPosition == nil then
        v5 = v3:map(function(a1) -- Line: 130
            return UDim2.fromScale(a1, 0.5)
        end)
    else
        v5 = UDim2.fromScale(if not (u12 > 0) then 0 else math.clamp(a1.playheadPosition / u12, 0, 1), 0.5)
    end

    local createElement = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.new(1, 0, 0, v2),
        ref = containerRef,
    }
    local v7 = {
        DragDetector = if not interactive then
            nil
        else
            React.createElement(
                "UIDragDetector",
                {
                    DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
                    ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
                    ref = dragDetectorRef,
                }
            ),
        FilmStrip = React.createElement(
            "CanvasGroup",
            {BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1)},
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, v1.Radius.Medium)}
                ),
                FrameLayout = React.createElement(
                    View,
                    {
                        tag = "size-full-full",
                        layout = {
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, v1.Size.Size_50),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        },
                    },
                    v4
                ),
            }
        ),
        Overlays = if not a1.children then
            nil
        else
            React.createElement(React.Fragment, nil, a1.children),
        Playhead = React.createElement(
            View,
            {
                ZIndex = 3,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = v5,
                Size = UDim2.new(0, 4, 1, 20),
                cornerRadius = UDim.new(0, 2),
                backgroundStyle = v1.Color.System.Contrast,
            }
        ),
    }
    v7.PlayheadDragHandle = if not interactive or not FFlagMomentsTTSScrubberDragInOverlay then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ZIndex = 3,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = v5,
                Size = UDim2.new(0, 24, 1, 20),
            },
            {
                DragDetector = React.createElement(
                    "UIDragDetector",
                    {
                        DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
                        ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
                        ref = playheadDragDetectorRef,
                    }
                ),
            }
        )

    return createElement("Frame", v6, v7)
end