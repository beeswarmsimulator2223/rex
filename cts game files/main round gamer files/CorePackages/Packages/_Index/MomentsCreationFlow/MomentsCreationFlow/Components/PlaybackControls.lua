-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.PlaybackControls
-- Decompile time: 7.80 ms

local Parent = script:FindFirstAncestor("MomentsCreationFlow").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local Slider = Foundation.Slider
local Text = Foundation.Text
local View = Foundation.View
local PlayLarge = BuilderIcons.Icon.PlayLarge
local PauseLarge = BuilderIcons.Icon.PauseLarge
local Speaker = BuilderIcons.Icon.Speaker
local SpeakerSlash = BuilderIcons.Icon.SpeakerSlash
local TwoArrowsFromCenter = BuilderIcons.Icon.TwoArrowsFromCenter
local TwoArrowsToCenter = BuilderIcons.Icon.TwoArrowsToCenter
local GradientBackdrop = MomentsCommon.GradientBackdrop
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local getFormatTime = MomentsCommon.Utils.getFormatTime

return function(a1)
    -- Line: 40
    -- upvalues: useDeviceInsets (val), useTokens (val), React (val), useCallback (val), View (val)
    -- upvalues: GradientBackdrop (val), Slider (val), Foundation (val), IconButton (val), PauseLarge (val)
    -- upvalues: PlayLarge (val), SpeakerSlash (val), Speaker (val), Text (val), getFormatTime (val)
    -- upvalues: TwoArrowsFromCenter (val), TwoArrowsToCenter (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3, u12 = React.useBinding(UDim2.fromScale(1, 0))
    local u16 = React.useRef(false)
    local useCallback_2 = React.useCallback
    local v4 = {a1.playbackController.playback.isPlaying}
    local v5 = useCallback_2(
        function() -- Line: 47; upvalues: a1 (val), u16 (val)
            if a1.playbackController.playback.isPlaying then
                u16.current = true
            end

            a1.playbackController.playback.pause()
        end,
        v4
    )
    local v6 = React.useCallback(
        function() -- Line: 54; upvalues: u16 (val), a1 (val)
            if u16.current then
                a1.playbackController.playback.play()
            end

            u16.current = false
        end,
        {}
    )
    local useCallback_4 = React.useCallback
    local v7 = {
        a1.playbackController.timeline.duration,
        a1.playbackController.timeline.seek,
    }
    v4 = useCallback_4(
        function(a1_2) -- Line: 61; upvalues: a1 (val); types: a1_2: number
            a1.playbackController.timeline.seek(a1_2 * a1.playbackController.timeline.duration)
        end,
        v7
    )
    local v8 = React.useCallback(
        function(a1) -- Line: 65; upvalues: u12 (val); types: a1: userdata
            u12(UDim2.new(0, a1.AbsoluteSize.X, 1, 0))
        end,
        {}
    )
    local v9 = {a1.playbackController}
    v7 = useCallback(
        function() -- Line: 69; upvalues: a1 (val)
            a1.playbackController.playback.toggle()
        end,
        v9
    )
    local v10 = {a1.playbackController}
    local v11 = useCallback(
        function() -- Line: 73; upvalues: a1 (val)
            a1.playbackController.volume.toggle()
        end,
        v10
    )
    local createElement = React.createElement
    local v12 = {tag = "auto-y size-full-0", LayoutOrder = a1.layoutOrder}
    local v13 = {
        GradientBackdrop = React.createElement(
            GradientBackdrop,
            {rotation = 270, color3 = v2.Color.Common.Scrim.Color3, size = v3}
        ),
    }
    local createElement_3 = React.createElement
    local v14 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingBottom = UDim.new(0, v2.Padding.Medium),
                PaddingLeft = UDim.new(0, (math.max(v1.left, v2.Padding.Large))),
                PaddingRight = UDim.new(0, (math.max(v1.right, v2.Padding.Large))),
            }
        ),
    }
    v14.Slider = React.createElement(
        Slider,
        {
            LayoutOrder = 1,
            value = a1.playbackController.timeline.elapsed
                / a1.playbackController.timeline.duration,
            size = Foundation.Enums.InputSize.XSmall,
            knobVisibility = Foundation.Enums.Visibility.None,
            variant = Foundation.Enums.SliderVariant.Standard,
            onValueChanged = v4,
            onDragStarted = v5,
            onDragEnded = v6,
        }
    )
    local createElement_6 = React.createElement
    local v15 = {}
    local createElement_7 = React.createElement
    local v16 = {
        PlaybackToggle = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                icon = a1.playbackController.playback.isPlaying and PauseLarge or PlayLarge,
                onActivated = v7,
                size = Foundation.Enums.InputSize.Small,
            }
        ),
    }
    v16.MuteToggle = React.createElement(
        IconButton,
        {
            LayoutOrder = 2,
            icon = a1.playbackController.volume.isMuted and SpeakerSlash or Speaker,
            onActivated = v11,
            size = Foundation.Enums.InputSize.Small,
        }
    )
    v15.LeftControlButtons = createElement_7(
        View,
        {tag = "auto-xy row gap-xsmall anchor-top-left position-top-left", LayoutOrder = 1},
        v16
    )
    v15.DurationDisplay = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "auto-xy anchor-center-center position-center-center text-body-medium content-emphasis",
            Text = ("%* / %*"):format(getFormatTime(a1.playbackController.timeline.elapsed), (getFormatTime(a1.playbackController.timeline.duration))),
        }
    )
    v15.RightControlButtons = React.createElement(
        View,
        {tag = "auto-xy row gap-xsmall anchor-top-right position-top-right", LayoutOrder = 3},
        {
            FitModeToggle = React.createElement(
                IconButton,
                {
                    LayoutOrder = 1,
                    icon = if not a1.isFitMode then TwoArrowsToCenter else TwoArrowsFromCenter,
                    onActivated = a1.toggleFitMode,
                    size = Foundation.Enums.InputSize.Small,
                }
            ),
        }
    )
    v14.ControlBar = createElement_6(
        View,
        {tag = "auto-y size-full-0", LayoutOrder = 2},
        v15
    )
    v13.Controls = createElement_3(
        View,
        {LayoutOrder = 1, tag = "auto-y col gap-xxsmall size-full-0", onAbsoluteSizeChanged = v8},
        v14
    )

    return createElement(View, v12, v13)
end