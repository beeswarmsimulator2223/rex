-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.MusicEditor
-- Decompile time: 12.00 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Button = Foundation.Button
local Loading = Foundation.Loading
local View = Foundation.View
local EditorTopNav = require(MomentsCreation.Components.EditorTopNav)
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local MusicPreviewItem = require(MomentsCreation.Components.MusicPreviewItem)
local Waveform = require(MomentsCreation.Components.Waveform)
local useCallback = React.useCallback
local useContext = React.useContext
local useEffect = React.useEffect
local useMemo = React.useMemo
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useToggleState = MomentsCommon.Hooks.useToggleState
local useTokens = Foundation.Hooks.useTokens
local useSignalBinding = SignalsReact.useSignalBinding
local useMusicEditorController = require(MomentsCreation.Hooks.useMusicEditorController)
local useMusicInfo = require(MomentsCreation.Hooks.useMusicInfo)
local Constants = require(MomentsCreation.Constants)
local DockedEditorContext = require(MomentsCreation.Contexts.DockedEditorContext)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)
local FFlagMomentsCreationMusicEditorRedesign = require(MomentsCreation.Flags.FFlagMomentsCreationMusicEditorRedesign)

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

local SegmentSelectorWidth = Constants.AudioWaveform.SegmentSelectorWidth
local u86 = UDim2.new(0, 48, 1, 0)

return function(a1)
    -- Line: 63
    -- upvalues: useTokens (val), useDeviceInsets (val), useCreationFlowStrings (val), useToggleState (val), React (val)
    -- upvalues: useMusicInfo (val), useEffect (val), Signals (val), useCallback (val), useMusicEditorController (val)
    -- upvalues: FFlagMomentsCreationMusicEditorRedesign (val), useContext (val), DockedEditorContext (val)
    -- upvalues: useMemo (val), useSignalBinding (val), View (val), GradientBackdrop (val), u86 (val)
    -- upvalues: SegmentSelectorWidth (val), Waveform (val), Loading (val), Foundation (val), MusicPreviewItem (val)
    -- upvalues: EditorTopNav (val), Button (val)
    -- types: a1: table
    local playback = a1.controller.preview.playback
    local v1 = useTokens()
    local v2 = useDeviceInsets()
    local v3 = useCreationFlowStrings()
    local u12 = useToggleState(false)
    local u15 = useToggleState(false)
    local u19 = React.useRef(nil)
    local v4 = useMusicInfo(a1.musicEdit.assetId)
    local Duration = if v4 == nil then 0 else if v4.Duration == nil then 0 else v4.Duration
    local v5, u35 = React.useState(playback.getDuration(false))
    local v6 = {playback}

    useEffect(
        function() -- Line: 78; upvalues: Signals (upval), u35 (val), playback (val)
            return Signals.createEffect(function(a1) -- Line: 79; upvalues: u35 (upval), playback (upval)
                u35(playback.getDuration(a1))
            end)
        end,
        v6
    )

    v6 = {playback, u15.enable}
    local v7 = useCallback(
        function() -- Line: 84; upvalues: playback (val), u15 (val)
            playback.setMuted(true)
            playback.seek(0)
            playback.pause()
            u15.enable()
        end,
        v6
    )
    local v8 = {playback, u15.disable}
    local v9 = useCallback(
        function() -- Line: 91; upvalues: playback (val), u15 (val)
            playback.setMuted(false)
            playback.play()
            u15.disable()
        end,
        v8
    )
    local v10 = {playback, a1.musicEdit.assetId, u12.enable}
    v6 = useCallback(
        function() -- Line: 97; upvalues: u19 (val), a1 (val), playback (val), u12 (val)
            if u19.current ~= a1.musicEdit.assetId then
                u19.current = a1.musicEdit.assetId
                playback.seek(0)
            end

            playback.setMuted(false)
            playback.play()
            u12.enable()
        end,
        v10
    )
    local v11 = {a1.musicEdit.assetId, u12.disable}

    useEffect(
        function() -- Line: 107; upvalues: u12 (val)
            u12.disable()
        end,
        v11
    )

    v8 = useMusicEditorController(u12.enabled, v9, v7, a1.onStartTimeChanged, a1.musicEdit, Duration)
    v10 = nil

    if FFlagMomentsCreationMusicEditorRedesign then
        local u89 = useContext(DockedEditorContext)
        local v12 = {u89}
        v10 = useCallback(
            function(a1) -- Line: 125; upvalues: u89 (val); types: a1: userdata
                u89.setDockedEditorHeight(a1.AbsoluteSize.Y)
            end,
            v12
        )
        v12 = {u89}

        useEffect(
            function() -- Line: 129; upvalues: u89 (val)
                return function() -- Line: 130; upvalues: u89 (upval)
                    u89.setDockedEditorHeight(0)
                end
            end,
            v12
        )
    end

    local waveformRef = v8.waveformRef
    local waveformPosition = v8.waveformPosition
    local waveformDisplayRef = v8.waveformDisplayRef
    local v13 = {playback}
    local v14 = useSignalBinding(
        (useMemo(
            function() -- Line: 141; upvalues: Signals (upval), playback (val)
                return Signals.createComputed(function(a1) -- Line: 142; upvalues: playback (upval)
                    local v1 = playback.getDuration(a1)

                    if v1 <= 0 then
                        return 0
                    end

                    return (math.clamp(playback.getPosition(a1) / v1, 0, 1))
                end)
            end,
            v13
        ))
    )
    local Color3 = if not FFlagMomentsCreationMusicEditorRedesign then
        v1.Color.Surface.Surface_100.Color3
    else
        v1.Color.Surface.Surface_0.Color3
    local createElement = React.createElement
    local v15 = {
        Timeline = React.createElement(
            View,
            {tag = "size-full-full clip", ZIndex = 1},
            {
                DragDetector = React.createElement(
                    "UIDragDetector",
                    {
                        CursorIcon = "",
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
                        color3 = Color3,
                        size = u86,
                    }
                ),
                RightGradientBackdrop = React.createElement(
                    GradientBackdrop,
                    {
                        rotation = 180,
                        startingTransparency = 0,
                        zIndex = 2,
                        anchorPoint = Vector2.new(1, 0),
                        color3 = Color3,
                        position = UDim2.fromScale(1, 0),
                        size = u86,
                    }
                ),
                WaveformContainer = React.createElement(
                    View,
                    {
                        tag = "position-center-center anchor-center-center radius-medium",
                        Size = UDim2.new(0, SegmentSelectorWidth, 1, 0),
                    },
                    {
                        WaveformDisplay = React.createElement(
                            Waveform,
                            {
                                zIndex = 1,
                                audioAssetId = a1.musicEdit.assetId,
                                position = waveformPosition:map(function(a1) -- Line: 198
                                    return UDim2.fromScale(a1, 0.5)
                                end),
                                onWaveformReady = v6,
                                ref = waveformDisplayRef,
                                videoDuration = v5,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_8 = React.createElement
    local v16 = {
        tag = "position-center-center anchor-center-center radius-medium",
        ZIndex = 2,
        Size = UDim2.new(0, SegmentSelectorWidth, 1, -v1.Size.Size_100),
    }
    v16.stroke = {
        Color = v1.Color.System.Contrast.Color3,
        Transparency = v1.Color.System.Contrast.Transparency,
        Thickness = v1.Stroke.Thick,
    }
    local v17 = {
        Scrubber = if not u12.enabled or u15.enabled then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "anchor-center-center size-100-1900 radius-circle bg-system-contrast",
                    Position = v14:map(function(a1) -- Line: 222
                        return UDim2.fromScale(a1, 0.5)
                    end),
                }
            ),
    }
    v17.LoadingIndicator = if u12.enabled then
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
    v15.SegmentOutline = createElement_8(View, v16, v17)
    local v18 = createElement(
        View,
        {LayoutOrder = 2, tag = "size-full-1600"},
        v15
    )
    local v19 = React.createElement(
        View,
        {
            tag = "size-full-0 auto-y",
            LayoutOrder = 3,
            padding = if not FFlagMomentsCreationMusicEditorRedesign then
                nil
            else
                {
                    left = UDim.new(0, v1.Padding.Large),
                    right = UDim.new(0, v1.Padding.Large),
                },
        },
        {
            MusicPreviewItem = React.createElement(
                MusicPreviewItem,
                {layoutOrder = 1, isPreviewing = false, musicAssetId = a1.musicEdit.assetId}
            ),
        }
    )

    if FFlagMomentsCreationMusicEditorRedesign then
        return React.createElement(
            View,
            {tag = "size-full", ZIndex = 5},
            {
                TopNav = React.createElement(
                    EditorTopNav,
                    {
                        backTestId = "--moments-creation-view-musiceditor-back",
                        saveTestId = "--moments-creation-button-musiceditor-save",
                        onBack = a1.onBack,
                        onSave = a1.onDone,
                    }
                ),
                DockedPanel = React.createElement(
                    View,
                    {
                        tag = "col align-x-center align-y-top gap-large position-bottom-center anchor-bottom-center size-full-0 auto-y radius-large bg-surface-0",
                        onAbsoluteSizeChanged = v10,
                        padding = {
                            top = UDim.new(0, v1.Padding.XLarge),
                            bottom = UDim.new(0, (math.max(v2.bottom, v1.Padding.Small))),
                            left = UDim.new(0, v2.left),
                            right = UDim.new(0, v2.right),
                        },
                    },
                    {SegmentSelector = v18, MusicPreviewItemWrapper = v19}
                ),
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-top gap-large position-bottom-center anchor-bottom-center size-full-0 auto-y radius-medium bg-surface-100",
            ZIndex = 5,
            padding = {
                top = UDim.new(0, v1.Padding.Small),
                bottom = UDim.new(0, (math.max(v2.bottom, v1.Padding.Small))),
                left = UDim.new(0, (math.max(v2.left, v1.Padding.Large))),
                right = UDim.new(0, (math.max(v2.right, v1.Padding.Large))),
            },
        },
        {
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
                            ZIndex = 6,
                            LayoutOrder = 1,
                            fillBehavior = Foundation.Enums.FillBehavior.Fit,
                            text = v3.GeneralCtaBack,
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
                            text = v3.GeneralCtaDone,
                            variant = Foundation.Enums.ButtonVariant.Text,
                            onActivated = a1.onDone,
                            size = Foundation.Enums.InputSize.Medium,
                        }
                    ),
                }
            ),
            SegmentSelector = v18,
            MusicPreviewItemWrapper = v19,
        }
    )
end