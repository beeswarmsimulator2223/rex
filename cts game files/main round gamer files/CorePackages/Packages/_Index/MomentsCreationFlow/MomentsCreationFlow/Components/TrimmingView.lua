-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.TrimmingView
-- Decompile time: 16.19 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local VideoService = game:GetService("VideoService")
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local PlayLarge = BuilderIcons.Icon.PlayLarge
local PauseLarge = BuilderIcons.Icon.PauseLarge
local Speaker = BuilderIcons.Icon.Speaker
local SpeakerSlash = BuilderIcons.Icon.SpeakerSlash
local DragHandle = require(MomentsCreationFlow.Components.DragHandle)
local TrimTooltip = require(MomentsCreationFlow.Components.TrimTooltip)
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local useTrimDragController = require(MomentsCreationFlow.Hooks.useTrimDragController)
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local getContentFromCapture = require(MomentsCreationFlow.Utils.getContentFromCapture)
local DragHandle_2 = require(MomentsCreationFlow.Enums.DragHandle)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)

return function(a1)
    -- Line: 50
    -- upvalues: useDeviceInsets (val), useTokens (val), React (val), CreationFlowContext (val)
    -- upvalues: getContentFromCapture (val), VideoService (val), useCallback (val), useTrimDragController (val)
    -- upvalues: View (val), Button (val), Foundation (val), CreationFlowLocalization (val), TrimTooltip (val)
    -- upvalues: DragHandle (val), DragHandle_2 (val), IconButton (val), PauseLarge (val), PlayLarge (val), Text (val)
    -- upvalues: SpeakerSlash (val), Speaker (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = React.useContext(CreationFlowContext)
    local u12 = React.useRef(false)
    local u16 = React.useRef(false)
    local v4, u21 = React.useState(nil)
    local u25 = React.useRef(nil)
    local u28 = getContentFromCapture(a1.selectedCapture)
    local u32, u33 = React.useState({})
    local useEffect = React.useEffect
    local v5 = {a1.selectedCapture}

    useEffect(
        function() -- Line: 63; upvalues: u25 (val), VideoService (upval), u28 (val), a1 (val), u33 (val)
            task.spawn(function()
                -- Line: 64
                -- upvalues: u25 (upval), VideoService (upval), u28 (upval), a1 (upval), u33 (upval)
                local success, err = pcall(function()
                    -- Line: 65
                    -- upvalues: u25 (upval), VideoService (upval), u28 (upval)
                    u25.current = VideoService:CreateVideoSamplerAsync(u28)
                end)

                if not success then
                    warn("Failed to create VideoSampler:", err)
                    return
                end

                local v1 = {}
                local v2 = math.floor(a1.playbackController.timeline.timeLength) - 1

                for i = 0, v2 do
                    table.insert(v1, i)
                end

                u33(u25.current:GetSamplesAtTimesAsync(v1))
            end)
        end,
        v5
    )

    v5 = {
        a1.playbackController.playback.isPlaying,
        a1.playbackController.volume.isMuted,
    }
    local v6 = useCallback(
        function(a1_2) -- Line: 82; upvalues: u12 (val), a1 (val), u16 (val), u21 (val)
            u12.current = a1.playbackController.playback.isPlaying
            u16.current = a1.playbackController.volume.isMuted

            a1.playbackController.volume.mute()
            a1.playbackController.playback.pause()
            u21(a1_2)
        end,
        v5
    )
    local v7 = useCallback(
        function() -- Line: 90; upvalues: u12 (val), a1 (val), u16 (val), u21 (val)
            if u12.current then
                a1.playbackController.playback.play()
            end

            if not u16.current then
                a1.playbackController.volume.unmute()
            end

            u12.current = false
            u16.current = false

            u21(nil)
        end,
        {}
    )
    local v8 = {
        a1.onTrimUpdate,
        a1.trimEdit,
        a1.playbackController.timeline.timeLength,
    }
    v5 = useCallback(
        function(a1_2, a2) -- Line: 102; upvalues: a1 (val); types: a1_2: number?, a2: number?
            local startTime = if not a1_2 then
                a1.trimEdit and a1.trimEdit.startTime or 0
            else
                a1_2
            local endTime = if not a2 then
                a1.trimEdit and a1.trimEdit.endTime
                    or a1.playbackController.timeline.timeLength
            else
                a2

            a1.onTrimUpdate({
                startTime = math.clamp(startTime, 0, a1.playbackController.timeline.timeLength),
                endTime = math.clamp(endTime, 0, a1.playbackController.timeline.timeLength),
            })

            a1.playbackController.timeline.seek(0)
        end,
        v8
    )
    local v9 = {
        a1.playbackController.timeline.seek,
        a1.playbackController.timeline.duration,
    }
    v8 = useTrimDragController(
        true,
        v7,
        v6,
        v5,
        useCallback(
            function(a1_2) -- Line: 123; upvalues: a1 (val); types: a1_2: number
                a1.playbackController.timeline.seek(a1_2 * a1.playbackController.timeline.duration)
            end,
            v9
        ),
        a1.trimEdit,
        a1.playbackController.timeline.timeLength
    )
    local dragContainerRef = v8.dragContainerRef
    local leftHandleRef = v8.leftHandleRef
    local rightHandleRef = v8.rightHandleRef
    local scrubberDisplayRef = v8.scrubberDisplayRef
    local scrubberRef = v8.scrubberRef
    local segmentRef = v8.segmentRef
    local leftHandlePosition = v8.leftHandlePosition
    local rightHandlePosition = v8.rightHandlePosition
    local v10 = {a1.onTrimDiscard}
    local v11 = useCallback(
        function() -- Line: 146; upvalues: a1 (val)
            if a1.onTrimDiscard then
                a1.onTrimDiscard()
            end
        end,
        v10
    )
    local v12 = {a1.onTrimSave}
    local v13 = useCallback(
        function() -- Line: 152; upvalues: a1 (val)
            if a1.onTrimSave then
                a1.onTrimSave()
            end
        end,
        v12
    )
    local v14 = {a1.playbackController}
    v10 = useCallback(
        function() -- Line: 158; upvalues: a1 (val)
            a1.playbackController.playback.toggle()
        end,
        v14
    )
    local v15 = {a1.playbackController}
    v12 = useCallback(
        function() -- Line: 162; upvalues: a1 (val)
            a1.playbackController.volume.toggle()
        end,
        v15
    )
    local useMemo = React.useMemo
    local v16 = {a1.playbackController.timeline.timeLength, u32}
    v14 = useMemo(
        function() -- Line: 166; upvalues: a1 (val), React (upval), View (upval), u32 (val)
            local Image, createElement, createElement_2, v1, v2
            local v3 = {}

            for i = 1, (math.floor(a1.playbackController.timeline.timeLength)) do
                createElement = React.createElement
                v2 = {}
                createElement_2 = React.createElement
                v1 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
                Image = u32[i] and u32[i].Image
                v1.ImageContent = Image
                v1.ScaleType = Enum.ScaleType.Crop
                v2.content = createElement_2("ImageLabel", v1)
                v3[i] = (createElement(
                    View,
                    {tag = "size-full-full bg-system-neutral shrink"},
                    v2
                ))
            end

            return v3
        end,
        v16
    )
    local createElement = React.createElement
    v16 = View
    local v17 = {
        tag = "align-x-center auto-y align-y-bottom anchor-bottom-center col gap-large position-bottom-center size-full-0",
        LayoutOrder = a1.layoutOrder,
    }
    local v18 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, v2.Padding.Small),
                PaddingBottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Small))),
                PaddingLeft = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                PaddingRight = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
            }
        ),
    }
    v18.Nav = React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = "align-x-center align-y-center auto-y gap-small row size-full-0 flex-x-between",
        },
        {
            BackButton = React.createElement(
                Button,
                {
                    LayoutOrder = 1,
                    fillBehavior = Foundation.Enums.FillBehavior.Fit,
                    text = v3.getLocalization(CreationFlowLocalization.GeneralCtaBack),
                    variant = Foundation.Enums.ButtonVariant.Text,
                    onActivated = v11,
                    size = Foundation.Enums.InputSize.Medium,
                }
            ),
            DoneButton = React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    fillBehavior = Foundation.Enums.FillBehavior.Fit,
                    text = v3.getLocalization(CreationFlowLocalization.GeneralCtaDone),
                    variant = Foundation.Enums.ButtonVariant.Text,
                    onActivated = v13,
                    size = Foundation.Enums.InputSize.Medium,
                }
            ),
        }
    )
    local createElement_6 = React.createElement
    local v19 = {}
    local createElement_7 = React.createElement
    local v20 = {}
    local createElement_8 = React.createElement
    local v21 = {
        TrimTooltip = React.createElement(
            TrimTooltip,
            {
                activeHandle = v4,
                leftHandlePosition = leftHandlePosition,
                rightHandlePosition = rightHandlePosition,
                timeLength = a1.playbackController.timeline.timeLength,
            }
        ),
    }
    v21.LeftHandle = React.createElement(
        DragHandle,
        {
            anchorPoint = Vector2.new(1, 0.5),
            position = leftHandlePosition:map(function(a1) -- Line: 239
                return UDim2.fromScale(a1, 0.5)
            end),
            dragDetectorRef = leftHandleRef,
        }
    )
    v21.RightHandle = React.createElement(
        DragHandle,
        {
            isFlipped = true,
            anchorPoint = Vector2.new(0, 0.5),
            position = rightHandlePosition:map(function(a1) -- Line: 248
                return UDim2.fromScale(a1, 0.5)
            end),
            dragDetectorRef = rightHandleRef,
        }
    )
    local createElement_12 = React.createElement
    local v22 = {
        tag = "anchor-center-left",
        ZIndex = 2,
        Position = leftHandlePosition:map(function(a1) -- Line: 255
            return UDim2.fromScale(a1, 0.5)
        end),
    }
    v22.Size = React.joinBindings({leftHandlePosition = leftHandlePosition, rightHandlePosition = rightHandlePosition}):map(function(a1)
        -- Line: 261
        return UDim2.fromScale(a1.rightHandlePosition - a1.leftHandlePosition, 1)
    end)
    local v23 = {
        OutlineStroke = React.createElement(
            "UIStroke",
            {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = v2.Color.System.Contrast.Color3,
                Transparency = v2.Color.System.Contrast.Transparency,
                Thickness = v2.Stroke.Thicker,
            }
        ),
    }
    v23.Scrubber = if not v4 then
        React.createElement(
            View,
            {
                tag = "anchor-center-center bg-system-contrast size-100-1400 radius-circle",
                ref = scrubberDisplayRef,
                Position = UDim2.fromScale(a1.playbackController.timeline.elapsed / a1.playbackController.timeline.duration, 0.5),
            },
            {
                DragDetector = React.createElement(
                    "UIDragDetector",
                    {
                        DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
                        ref = scrubberRef,
                        ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
                    }
                ),
            }
        )
    else
        if v4 ~= DragHandle_2.Scrubber then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "anchor-center-center bg-system-contrast size-100-1400 radius-circle",
                    ref = scrubberDisplayRef,
                    Position = UDim2.fromScale(a1.playbackController.timeline.elapsed / a1.playbackController.timeline.duration, 0.5),
                },
                {
                    DragDetector = React.createElement(
                        "UIDragDetector",
                        {
                            DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
                            ref = scrubberRef,
                            ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
                        }
                    ),
                }
            )
    v23.DragDetector = React.createElement(
        "UIDragDetector",
        {
            DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
            ref = segmentRef,
            ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
        }
    )
    v21.Outline = createElement_12(View, v22, v23)
    v21.ShadowBlockLeft = React.createElement(
        View,
        {
            tag = "anchor-center-left position-center-left",
            ZIndex = 0,
            backgroundStyle = v2.Color.Extended.Black.Black_50,
            Size = leftHandlePosition:map(function(a1) -- Line: 303
                return UDim2.fromScale(a1, 1)
            end),
        }
    )
    v21.ShadowBlockRight = React.createElement(
        View,
        {
            tag = "anchor-center-right position-center-right",
            ZIndex = 0,
            backgroundStyle = v2.Color.Extended.Black.Black_50,
            Size = rightHandlePosition:map(function(a1) -- Line: 312
                return UDim2.fromScale(1 - a1, 1)
            end),
        }
    )
    v20.TrimmerBar = createElement_8(
        View,
        {tag = "size-full"},
        v21
    )
    v19.PaddedContainer = createElement_7(
        View,
        {tag = "padding-x-medium size-full-full", ZIndex = 2, ref = dragContainerRef},
        v20
    )
    v19.Timeline = React.createElement(
        View,
        {tag = "bg-surface-100 radius-medium size-full-full", ZIndex = 1},
        {
            OutlineStroke = React.createElement(
                "UIStroke",
                {
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = v2.Color.Surface.Surface_100.Color3,
                    Transparency = v2.Color.Surface.Surface_100.Transparency,
                    Thickness = v2.Stroke.Thicker,
                }
            ),
            TimelineBar = React.createElement(
                View,
                {
                    tag = "padding-x-medium size-full-full row",
                    layout = {Padding = UDim.new(0, v2.Size.Size_50)},
                },
                v14
            ),
        }
    )
    v18.Trimmer = createElement_6(
        View,
        {LayoutOrder = 2, tag = "padding-x-small size-full-1000", ZIndex = 2},
        v19
    )
    local createElement_22 = React.createElement
    v19 = {
        PlaybackToggle = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                icon = a1.playbackController.playback.isPlaying and PauseLarge or PlayLarge,
                onActivated = v10,
                size = Foundation.Enums.InputSize.Medium,
            }
        ),
    }
    v19.DurationDisplay = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "auto-xy text-label-medium content-default",
            Text = ("%* / %*"):format(string.format("%.1f", (math.max(0, a1.playbackController.timeline.elapsed))), (string.format("%.1f", a1.playbackController.timeline.duration))),
        }
    )
    v19.MuteToggle = React.createElement(
        IconButton,
        {
            LayoutOrder = 3,
            icon = a1.playbackController.volume.isMuted and SpeakerSlash or Speaker,
            onActivated = v12,
            size = Foundation.Enums.InputSize.Medium,
        }
    )
    v18.VideoControls = createElement_22(
        View,
        {
            LayoutOrder = 3,
            tag = "align-x-center align-y-center auto-y gap-small row size-full-0 flex-x-between",
        },
        v19
    )

    return createElement(v16, v17, v18)
end