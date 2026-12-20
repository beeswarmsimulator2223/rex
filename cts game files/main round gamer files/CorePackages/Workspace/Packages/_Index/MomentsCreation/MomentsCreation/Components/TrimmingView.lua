-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TrimmingView
-- Decompile time: 14.56 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local PlayLarge = BuilderIcons.Icon.PlayLarge
local PauseLarge = BuilderIcons.Icon.PauseLarge
local Speaker = BuilderIcons.Icon.Speaker
local SpeakerSlash = BuilderIcons.Icon.SpeakerSlash
local useCallback = React.useCallback
local useEffect = React.useEffect
local useMemo = React.useMemo
local useRef = React.useRef
local useState = React.useState
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local useSignalBinding = SignalsReact.useSignalBinding
local DragHandle = require(MomentsCreation.Components.DragHandle)
local TrimTooltip = require(MomentsCreation.Components.TrimTooltip)
local useTrimDragController = require(MomentsCreation.Hooks.useTrimDragController)
local getCaptureVideoContent = require(MomentsCreation.Capture.getCaptureVideoContent)
local sampleVideoFrames = require(MomentsCreation.Capture.sampleVideoFrames)
local DragHandle_2 = require(MomentsCreation.Enums.DragHandle)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)

require(MomentsCreation.Types.CreationFlowTypes)

return function(a1)
    -- Line: 70
    -- upvalues: useDeviceInsets (val), useTokens (val), useCreationFlowStrings (val), useSignalState (val)
    -- upvalues: useMemo (val), Signals (val), useRef (val), useState (val), useEffect (val)
    -- upvalues: getCaptureVideoContent (val), sampleVideoFrames (val), useCallback (val), useTrimDragController (val)
    -- upvalues: useSignalBinding (val), React (val), View (val), Button (val), Foundation (val), TrimTooltip (val)
    -- upvalues: DragHandle (val), DragHandle_2 (val), IconButton (val), PauseLarge (val), PlayLarge (val), Text (val)
    -- upvalues: SpeakerSlash (val), Speaker (val)
    -- types: a1: table
    local controller = a1.controller
    local playback = controller.preview.playback
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = useCreationFlowStrings()
    local u12 = useSignalState(controller.getSelectedCapture)
    local u15 = useSignalState(playback.getTimeLength)
    local v4 = useSignalState(playback.getIsPlaying)
    local v5 = useSignalState(playback.getIsMuted)
    local v6 = {controller}
    local v7 = useSignalState(
        (useMemo(
            function() -- Line: 85; upvalues: Signals (upval), controller (val)
                return Signals.createComputed(function(a1) -- Line: 86; upvalues: controller (upval)
                    local v1 = controller.getActiveSession(a1)

                    if v1 ~= nil then
                        return (v1.getDraft(a1))
                    end

                    return nil
                end)
            end,
            v6
        ))
    )
    local u32 = useRef(false)
    local u35 = useRef(false)
    local v8, u39 = useState(nil)
    local u42, u43 = useState({})
    local v9 = {u12, u15}

    useEffect(
        function()
            -- Line: 98
            -- upvalues: u12 (val), u15 (val), getCaptureVideoContent (upval), sampleVideoFrames (upval), u43 (val)
            if u12 ~= nil and not (u15 <= 0) then
                local v1 = getCaptureVideoContent(u12)

                if v1 == nil and typeof(u12) ~= "table" then
                    local success, err = pcall(Content.fromObject, u12)

                    if success then
                        v1 = err
                    end
                end

                if v1 ~= nil then
                    sampleVideoFrames(v1, u15, u43)
                end
            end
        end,
        v9
    )

    v9 = {playback}
    local v10 = useCallback(
        function(a1) -- Line: 116; upvalues: u32 (val), playback (val), u35 (val), u39 (val)
            u32.current = playback.getIsPlaying(false)
            u35.current = playback.getIsMuted(false)

            playback.setMuted(true)
            playback.pause()
            u39(a1)
        end,
        v9
    )
    local v11 = {playback}
    local v12 = useCallback(
        function() -- Line: 124; upvalues: u32 (val), playback (val), u35 (val), u39 (val)
            if u32.current then
                playback.play()
            end

            if not u35.current then
                playback.setMuted(false)
            end

            u32.current = false
            u35.current = false

            u39(nil)
        end,
        v11
    )
    local v13 = {controller, playback}
    local v14 = {playback}
    v13 = useTrimDragController(
        true,
        v12,
        v10,
        useCallback(
            function(a1, a2)
                -- Line: 136
                -- upvalues: controller (val), playback (val)
                -- types: a1: number?, a2: number?
                local v1 = controller.getActiveSession(false)

                if v1 == nil then
                    return
                end

                local v2 = v1.getDraft(false)
                local v3 = playback.getTimeLength(false)
                local startTime = a1 or v2 and v2.startTime or 0
                local endTime = a2 or v2 and v2.endTime or v3

                v1.update({
                    startTime = math.clamp(startTime, 0, v3),
                    endTime = math.clamp(endTime, 0, v3),
                })

                playback.seek(0)
            end,
            v13
        ),
        useCallback(
            function(a1) -- Line: 153; upvalues: playback (val); types: a1: number
                playback.seek(a1 * playback.getDuration(false))
            end,
            v14
        ),
        v7,
        u15
    )
    local dragContainerRef = v13.dragContainerRef
    local leftHandleRef = v13.leftHandleRef
    local rightHandleRef = v13.rightHandleRef
    local scrubberDisplayRef = v13.scrubberDisplayRef
    local scrubberRef = v13.scrubberRef
    local segmentRef = v13.segmentRef
    local leftHandlePosition = v13.leftHandlePosition
    local rightHandlePosition = v13.rightHandlePosition
    local v15 = {controller}
    local v16 = useCallback(
        function() -- Line: 169; upvalues: controller (val)
            controller.discardActiveTool()
        end,
        v15
    )
    local v17 = {controller}
    local v18 = useCallback(
        function() -- Line: 173; upvalues: controller (val)
            controller.commitActiveTool()
        end,
        v17
    )
    local v19 = {playback}
    v15 = useCallback(
        function() -- Line: 177; upvalues: playback (val)
            playback.toggle()
        end,
        v19
    )
    local v20 = {playback}
    v17 = useCallback(
        function() -- Line: 181; upvalues: playback (val)
            playback.toggleMute()
        end,
        v20
    )
    local v21 = {playback}
    v20 = useSignalBinding(
        (useMemo(
            function() -- Line: 187; upvalues: Signals (upval), playback (val)
                return Signals.createComputed(function(a1) -- Line: 188; upvalues: playback (upval)
                    local v1 = playback.getDuration(a1)

                    if v1 <= 0 then
                        return 0
                    end

                    return (math.clamp(playback.getPosition(a1) / v1, 0, 1))
                end)
            end,
            v21
        ))
    )
    local v22 = {playback}
    local v23 = useSignalBinding(
        (useMemo(
            function() -- Line: 198; upvalues: Signals (upval), playback (val)
                return Signals.createComputed(function(a1) -- Line: 199; upvalues: playback (upval)
                    return (("%* / %*"):format(string.format("%.1f", (math.max(0, (playback.getPosition(a1))))), (string.format("%.1f", (playback.getDuration(a1))))))
                end)
            end,
            v22
        ))
    )
    local v24 = {u15, u42}
    v22 = useMemo(
        function() -- Line: 208; upvalues: u15 (val), u42 (val), React (upval), View (upval)
            local createElement, v1, v2, v3
            local v4 = {}

            for i = 1, (math.floor(u15)) do
                v1 = u42[i]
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
                    {tag = "shrink size-full-full bg-system-neutral"},
                    v3
                ))
            end

            return v4
        end,
        v24
    )
    local createElement = React.createElement
    v24 = View
    local v25 = {
        tag = "col align-x-center align-y-bottom gap-large position-bottom-center anchor-bottom-center size-full-0 auto-y",
        LayoutOrder = a1.layoutOrder,
        padding = {
            top = UDim.new(0, v2.Padding.Small),
            bottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Small))),
            left = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
            right = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
        },
    }
    local v26 = {
        Nav = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "row flex-x-between align-x-center align-y-center gap-small size-full-0 auto-y",
            },
            {
                BackButton = React.createElement(
                    Button,
                    {
                        LayoutOrder = 1,
                        fillBehavior = Foundation.Enums.FillBehavior.Fit,
                        text = v3.GeneralCtaBack,
                        variant = Foundation.Enums.ButtonVariant.Text,
                        onActivated = v16,
                        size = Foundation.Enums.InputSize.Medium,
                    }
                ),
                DoneButton = React.createElement(
                    Button,
                    {
                        LayoutOrder = 2,
                        fillBehavior = Foundation.Enums.FillBehavior.Fit,
                        text = v3.GeneralCtaDone,
                        variant = Foundation.Enums.ButtonVariant.Text,
                        onActivated = v18,
                        size = Foundation.Enums.InputSize.Medium,
                    }
                ),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v27 = {}
    local createElement_6 = React.createElement
    local v28 = {}
    local createElement_7 = React.createElement
    local v29 = {
        TrimTooltip = React.createElement(
            TrimTooltip,
            {
                activeHandle = v8,
                leftHandlePosition = leftHandlePosition,
                rightHandlePosition = rightHandlePosition,
                timeLength = u15,
            }
        ),
        LeftHandle = React.createElement(
            DragHandle,
            {
                anchorPoint = Vector2.new(1, 0.5),
                position = leftHandlePosition:map(function(a1) -- Line: 281
                    return UDim2.fromScale(a1, 0.5)
                end),
                dragDetectorRef = leftHandleRef,
            }
        ),
        RightHandle = React.createElement(
            DragHandle,
            {
                isFlipped = true,
                anchorPoint = Vector2.new(0, 0.5),
                position = rightHandlePosition:map(function(a1) -- Line: 290
                    return UDim2.fromScale(a1, 0.5)
                end),
                dragDetectorRef = rightHandleRef,
            }
        ),
    }
    local createElement_11 = React.createElement
    local v30 = {
        tag = "anchor-center-left",
        ZIndex = 2,
        Position = leftHandlePosition:map(function(a1) -- Line: 297
            return UDim2.fromScale(a1, 0.5)
        end),
        Size = React.joinBindings({leftHandlePosition = leftHandlePosition, rightHandlePosition = rightHandlePosition}):map(function(a1)
            -- Line: 303
            -- types: a1: table
            return UDim2.fromScale(a1.rightHandlePosition - a1.leftHandlePosition, 1)
        end),
        stroke = {
            Color = v2.Color.System.Contrast.Color3,
            Transparency = v2.Color.System.Contrast.Transparency,
            Thickness = v2.Stroke.Thicker,
        },
    }
    local v31 = {}
    local createElement_12 = React.createElement
    local v32 = {
        tag = "anchor-center-center size-100-1400 radius-circle bg-system-contrast",
        ref = scrubberDisplayRef,
        Visible = not v8 or v8 == DragHandle_2.Scrubber,
        Position = v20:map(function(a1) -- Line: 321
            return UDim2.fromScale(a1, 0.5)
        end),
    }
    local v33 = {
        DragDetector = React.createElement(
            "UIDragDetector",
            {
                DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
                ref = scrubberRef,
                ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
            }
        ),
    }
    v31.Scrubber = createElement_12(View, v32, v33)
    v31.DragDetector = React.createElement(
        "UIDragDetector",
        {
            DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
            ref = segmentRef,
            ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
        }
    )
    v29.Outline = createElement_11(View, v30, v31)
    v29.ShadowBlockLeft = React.createElement(
        View,
        {
            tag = "position-center-left anchor-center-left",
            ZIndex = 0,
            backgroundStyle = v2.Color.Extended.Black.Black_50,
            Size = leftHandlePosition:map(function(a1) -- Line: 341
                return UDim2.fromScale(a1, 1)
            end),
        }
    )
    v29.ShadowBlockRight = React.createElement(
        View,
        {
            tag = "position-center-right anchor-center-right",
            ZIndex = 0,
            backgroundStyle = v2.Color.Extended.Black.Black_50,
            Size = rightHandlePosition:map(function(a1) -- Line: 350
                return UDim2.fromScale(1 - a1, 1)
            end),
        }
    )
    v28.TrimmerBar = createElement_7(
        View,
        {tag = "size-full"},
        v29
    )
    v27.PaddedContainer = createElement_6(
        View,
        {tag = "size-full-full padding-x-medium", ZIndex = 2, ref = dragContainerRef},
        v28
    )
    v27.Timeline = React.createElement(
        View,
        {
            tag = "size-full-full radius-medium bg-surface-100",
            ZIndex = 1,
            stroke = {
                Color = v2.Color.Surface.Surface_100.Color3,
                Transparency = v2.Color.Surface.Surface_100.Transparency,
                Thickness = v2.Stroke.Thicker,
            },
        },
        {
            TimelineBar = React.createElement(
                View,
                {
                    tag = "size-full-full padding-x-medium",
                    layout = {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, v2.Size.Size_50),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    },
                },
                v22
            ),
        }
    )
    v26.Trimmer = createElement_5(
        View,
        {LayoutOrder = 2, tag = "size-full-1000 padding-x-small", ZIndex = 2},
        v27
    )
    local createElement_19 = React.createElement
    v27 = {
        PlaybackToggle = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                icon = if not v4 then PlayLarge else PauseLarge,
                onActivated = v15,
                size = Foundation.Enums.InputSize.Medium,
            }
        ),
        DurationDisplay = React.createElement(
            Text,
            {LayoutOrder = 2, tag = "auto-xy text-label-medium content-default", Text = v23}
        ),
        MuteToggle = React.createElement(
            IconButton,
            {
                LayoutOrder = 3,
                icon = if not v5 then Speaker else SpeakerSlash,
                onActivated = v17,
                size = Foundation.Enums.InputSize.Medium,
            }
        ),
    }
    v26.VideoControls = createElement_19(
        View,
        {
            LayoutOrder = 3,
            tag = "row flex-x-between align-x-center align-y-center gap-small size-full-0 auto-y",
        },
        v27
    )

    return createElement(v24, v25, v26)
end