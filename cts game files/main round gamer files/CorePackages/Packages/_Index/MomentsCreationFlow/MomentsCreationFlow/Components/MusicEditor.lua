-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.MusicEditor
-- Decompile time: 7.61 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local Loading = Foundation.Loading
local View = Foundation.View
local GradientBackdrop = MomentsCommon.GradientBackdrop
local MusicPreviewItem = require(MomentsCreationFlow.Components.MusicPreviewItem)
local Waveform = require(MomentsCreationFlow.Components.Waveform)
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useMusicEditorController = require(MomentsCreationFlow.Hooks.useMusicEditorController)
local useToggleState = MomentsCommon.Hooks.useToggleState
local useTokens = Foundation.Hooks.useTokens
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local Constants = require(MomentsCreationFlow.Constants)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)
local SegmentSelectorWidth = Constants.AudioWaveform.SegmentSelectorWidth
local u56 = UDim2.new(0, 48, 1, 0)

return function(a1)
    -- Line: 43
    -- upvalues: useTokens (val), useDeviceInsets (val), React (val), CreationFlowContext (val), useToggleState (val)
    -- upvalues: useCallback (val), useMusicEditorController (val), View (val), Button (val), Foundation (val)
    -- upvalues: CreationFlowLocalization (val), GradientBackdrop (val), u56 (val), SegmentSelectorWidth (val)
    -- upvalues: Waveform (val), Loading (val), MusicPreviewItem (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useDeviceInsets()
    local v3 = React.useContext(CreationFlowContext)
    local u11 = useToggleState(false)
    local u14 = useToggleState(false)
    local v4 = {a1.playbackController.timeline.seek}
    local v5 = useCallback(
        function() -- Line: 51; upvalues: a1 (val), u14 (val)
            a1.playbackController.volume.mute()
            a1.playbackController.timeline.seek(0)
            a1.playbackController.playback.pause()
            u14.enable()
        end,
        v4
    )
    local v6 = useCallback(
        function() -- Line: 58; upvalues: a1 (val), u14 (val)
            a1.playbackController.volume.unmute()
            a1.playbackController.playback.play()
            u14.disable()
        end,
        {}
    )
    v4 = useCallback(
        function() -- Line: 64; upvalues: a1 (val), u11 (val)
            a1.playbackController.volume.unmute()
            a1.playbackController.playback.play()
            u11.enable()
        end,
        {}
    )
    local useEffect = React.useEffect
    local v7 = {a1.musicEdit.assetId}

    useEffect(
        function() -- Line: 70; upvalues: u11 (val)
            u11.disable()
        end,
        v7
    )

    local v8 = useMusicEditorController(u11.enabled, v6, v5, a1.onStartTimeChanged, a1.musicEdit, a1.playbackController.audio.timeLength)
    local waveformRef = v8.waveformRef
    local waveformPosition = v8.waveformPosition
    local waveformDisplayRef = v8.waveformDisplayRef
    local createElement = React.createElement
    local v9 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, v1.Padding.Small),
                PaddingBottom = UDim.new(0, (math.max(v2.bottom, v1.Padding.Small))),
                PaddingLeft = UDim.new(0, (math.max(v2.left, v1.Padding.Large))),
                PaddingRight = UDim.new(0, (math.max(v2.right, v1.Padding.Large))),
            }
        ),
    }
    v9.Nav = React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = "align-x-center align-y-center auto-y gap-small row size-full-0 flex-x-between",
        },
        {
            BackButton = React.createElement(
                Button,
                {
                    ZIndex = 6,
                    LayoutOrder = 1,
                    fillBehavior = Foundation.Enums.FillBehavior.Fit,
                    text = v3.getLocalization(CreationFlowLocalization.GeneralCtaBack),
                    variant = Foundation.Enums.ButtonVariant.Text,
                    onActivated = a1.onBack,
                    size = Foundation.Enums.InputSize.Medium,
                }
            ),
            DoneButton = React.createElement(
                Button,
                {
                    ZIndex = 6,
                    LayoutOrder = 2,
                    fillBehavior = Foundation.Enums.FillBehavior.Fit,
                    text = v3.getLocalization(CreationFlowLocalization.GeneralCtaDone),
                    variant = Foundation.Enums.ButtonVariant.Text,
                    onActivated = a1.onDone,
                    size = Foundation.Enums.InputSize.Medium,
                }
            ),
        }
    )
    local createElement_6 = React.createElement
    local v10 = {
        Timeline = React.createElement(
            View,
            {tag = "clip size-full-full", ZIndex = 1},
            {
                DragDetector = React.createElement(
                    "UIDragDetector",
                    {
                        DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
                        ref = waveformRef,
                        ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset,
                    }
                ),
                LeftGradientBackdrop = React.createElement(
                    GradientBackdrop,
                    {
                        rotation = 0,
                        startingTransparency = 0,
                        zIndex = 2,
                        color3 = v1.Color.Surface.Surface_100.Color3,
                        size = u56,
                    }
                ),
                RightGradientBackdrop = React.createElement(
                    GradientBackdrop,
                    {
                        rotation = 180,
                        startingTransparency = 0,
                        zIndex = 2,
                        anchorPoint = Vector2.new(1, 0),
                        color3 = v1.Color.Surface.Surface_100.Color3,
                        position = UDim2.fromScale(1, 0),
                        size = u56,
                    }
                ),
                WaveformContainer = React.createElement(
                    View,
                    {
                        tag = "anchor-center-center position-center-center radius-medium",
                        Size = UDim2.new(0, SegmentSelectorWidth, 1, 0),
                    },
                    {
                        WaveformDisplay = React.createElement(
                            Waveform,
                            {
                                zIndex = 1,
                                audioAssetId = a1.musicEdit.assetId,
                                position = waveformPosition:map(function(a1) -- Line: 161
                                    return UDim2.fromScale(a1, 0.5)
                                end),
                                onWaveformReady = v4,
                                ref = waveformDisplayRef,
                                videoDuration = a1.playbackController.timeline.duration,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_13 = React.createElement
    local v11 = {
        tag = "anchor-center-center position-center-center radius-medium",
        ZIndex = 2,
        Size = UDim2.new(0, SegmentSelectorWidth, 1, -v1.Size.Size_100),
    }
    local v12 = {
        Scrubber = if not u11.enabled or u14.enabled then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "anchor-center-center bg-system-contrast size-100-1900 radius-circle",
                    Position = UDim2.fromScale(a1.playbackController.timeline.elapsed / a1.playbackController.timeline.duration, 0.5),
                }
            ),
    }
    v12.LoadingIndicator = if u11.enabled then
        nil
    else
        React.createElement(
            Loading,
            {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                size = Foundation.Enums.IconSize.Medium,
            }
        )
    v12.OutlineStroke = React.createElement(
        "UIStroke",
        {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = v1.Color.System.Contrast.Color3,
            Transparency = v1.Color.System.Contrast.Transparency,
            Thickness = v1.Stroke.Thick,
        }
    )
    v10.SegmentOutline = createElement_13(View, v11, v12)
    v9.SegmentSelector = createElement_6(
        View,
        {LayoutOrder = 2, tag = "size-full-1600"},
        v10
    )
    v9.MusicPreviewItemWrapper = React.createElement(
        View,
        {tag = "auto-y size-full-0", LayoutOrder = 3},
        {
            MusicPreviewItem = React.createElement(
                MusicPreviewItem,
                {musicAssetId = a1.musicEdit.assetId}
            ),
        }
    )

    return createElement(
        View,
        {
            tag = "auto-y align-x-center align-y-top anchor-bottom-center bg-surface-100 col gap-large position-bottom-center radius-medium size-full-0",
            ZIndex = 5,
        },
        v9
    )
end