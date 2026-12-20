-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.PlaybackControls
-- Decompile time: 8.16 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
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
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState
local getFormatTime = require(MomentsCreation.Utils.getFormatTime)

return function(a1)
    -- Line: 53
    -- upvalues: useDeviceInsets (val), useTokens (val), React (val), Signals (val), useSignalBinding (val)
    -- upvalues: getFormatTime (val), useSignalState (val), View (val), GradientBackdrop (val), Slider (val)
    -- upvalues: Foundation (val), IconButton (val), PauseLarge (val), PlayLarge (val), SpeakerSlash (val)
    -- upvalues: Speaker (val), Text (val), TwoArrowsFromCenter (val), TwoArrowsToCenter (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local playback = a1.preview.playback
    local v3, u14 = React.useBinding(UDim2.fromScale(1, 0))
    local u18 = React.useRef(false)
    local v4 = {playback}
    local v5 = useSignalBinding(
        (React.useMemo(
            function() -- Line: 62; upvalues: Signals (upval), playback (val)
                return Signals.createComputed(function(a1) -- Line: 63; upvalues: playback (upval)
                    local v1 = playback.getDuration(a1)

                    if v1 <= 0 then
                        return 0
                    end

                    return (math.clamp(playback.getPosition(a1) / v1, 0, 1))
                end)
            end,
            v4
        ))
    )
    local v6 = {playback}
    local v7 = useSignalBinding(
        (React.useMemo(
            function() -- Line: 73; upvalues: Signals (upval), getFormatTime (upval), playback (val)
                return Signals.createComputed(function(a1)
                    -- Line: 74
                    -- upvalues: getFormatTime (upval), playback (upval)
                    return (("%* / %*"):format(getFormatTime(playback.getPosition(a1)), (getFormatTime((playback.getDuration(a1))))))
                end)
            end,
            v6
        ))
    )
    v6 = useSignalState(playback.getIsPlaying)
    local v8 = useSignalState(playback.getIsMuted)
    local v9 = {playback}
    local v10 = React.useCallback(
        function() -- Line: 84; upvalues: playback (val), u18 (val)
            if playback.getIsPlaying(false) then
                u18.current = true
                playback.toggle()
            end
        end,
        v9
    )
    local v11 = {playback}
    local v12 = React.useCallback(
        function() -- Line: 91; upvalues: u18 (val), playback (val)
            if u18.current and not playback.getIsPlaying(false) then
                playback.toggle()
            end

            u18.current = false
        end,
        v11
    )
    local onSeek = a1.onSeek

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        {
            GradientBackdrop = React.createElement(
                GradientBackdrop,
                {
                    rotation = 270,
                    color3 = v2.Color.Common.Scrim.Color3,
                    size = v3,
                }
            ),
            Controls = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "col gap-xxsmall size-full-0 auto-y",
                    onAbsoluteSizeChanged = React.useCallback(
                        function(a1) -- Line: 107; upvalues: u14 (val); types: a1: userdata
                            u14(UDim2.new(0, a1.AbsoluteSize.X, 1, 0))
                        end,
                        {}
                    ),
                    padding = {
                        bottom = UDim.new(0, v2.Padding.Medium),
                        left = UDim.new(0, (math.max(v1.left, v2.Padding.Large))),
                        right = UDim.new(0, (math.max(v1.right, v2.Padding.Large))),
                    },
                },
                {
                    Slider = React.createElement(
                        Slider,
                        {
                            LayoutOrder = 1,
                            value = v5,
                            size = Foundation.Enums.InputSize.XSmall,
                            knobVisibility = Foundation.Enums.Visibility.None,
                            variant = Foundation.Enums.SliderVariant.Standard,
                            onValueChanged = React.useCallback(
                                function(a1) -- Line: 99; upvalues: playback (val), onSeek (val); types: a1: number
                                    local v1 = a1 * playback.getDuration(false)
                                    playback.seek(v1)

                                    if onSeek then
                                        onSeek(v1)
                                    end
                                end,
                                {playback, onSeek}
                            ),
                            onDragStarted = v10,
                            onDragEnded = v12,
                        }
                    ),
                    ControlBar = React.createElement(
                        View,
                        {tag = "size-full-0 auto-y", LayoutOrder = 2},
                        {
                            LeftControlButtons = React.createElement(
                                View,
                                {
                                    tag = "row gap-xsmall position-top-left anchor-top-left auto-xy",
                                    LayoutOrder = 1,
                                },
                                {
                                    PlaybackToggle = React.createElement(
                                        IconButton,
                                        {
                                            LayoutOrder = 1,
                                            icon = if not v6 then PlayLarge else PauseLarge,
                                            onActivated = React.useCallback(
                                                function() -- Line: 111; upvalues: playback (val)
                                                    playback.toggle()
                                                end,
                                                {playback}
                                            ),
                                            size = Foundation.Enums.InputSize.Small,
                                        }
                                    ),
                                    MuteToggle = React.createElement(
                                        IconButton,
                                        {
                                            LayoutOrder = 2,
                                            icon = if not v8 then Speaker else SpeakerSlash,
                                            onActivated = React.useCallback(
                                                function() -- Line: 115; upvalues: playback (val)
                                                    playback.toggleMute()
                                                end,
                                                {playback}
                                            ),
                                            size = Foundation.Enums.InputSize.Small,
                                        }
                                    ),
                                }
                            ),
                            DurationDisplay = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "position-center-center anchor-center-center auto-xy text-body-medium content-emphasis",
                                    Text = v7,
                                }
                            ),
                            RightControlButtons = React.createElement(
                                View,
                                {
                                    tag = "row gap-xsmall position-top-right anchor-top-right auto-xy",
                                    LayoutOrder = 3,
                                },
                                {
                                    FitModeToggle = React.createElement(
                                        IconButton,
                                        {
                                            LayoutOrder = 1,
                                            icon = if not a1.isFitMode then
                                                TwoArrowsToCenter
                                            else
                                                TwoArrowsFromCenter,
                                            onActivated = a1.toggleFitMode,
                                            size = Foundation.Enums.InputSize.Small,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end