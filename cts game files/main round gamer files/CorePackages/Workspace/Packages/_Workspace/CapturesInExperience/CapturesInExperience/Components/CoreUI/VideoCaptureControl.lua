-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.VideoCaptureControl
-- Decompile time: 19.47 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local RoactUtils = require(Parent.RoactUtils)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local Tooltip = Foundation.Tooltip
local View = Foundation.View
local RadialProgressBar = require(Parent_2.Components.CoreUI.RadialProgressBar)
local canCreateMoments = require(Parent_2.Utils.canCreateMoments)
local captureGenerations = require(Parent_2.Utils.captureGenerations)
local CheckMomentsEligibility = require(Parent_2.Thunks.CheckMomentsEligibility)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local StartVideoCapture = require(Parent_2.Thunks.StartVideoCapture)
local StopVideoCapture = require(Parent_2.Thunks.StopVideoCapture)
local isEligibleForMoments = require(Parent_2.Utils.isEligibleForMoments)
local logCaptureEndLayerExposure = require(Parent_2.Utils.logCaptureEndLayerExposure)
local LogCaptureEndExposureWhenEligible = require(Parent_2.Thunks.LogCaptureEndExposureWhenEligible)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useCallback = React.useCallback
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useLocalization = Localization.Hooks.useLocalization
local useRef = React.useRef
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useTokens = Foundation.Hooks.useTokens
local CaptureTriggerType = require(Parent_2.Enums.CaptureTriggerType)
local u99 = game:DefineFastInt("MaxVideoCaptureDurationSeconds", 30)
local FFlagCapturesControlsGalleryButton = require(Parent_2.Flags.FFlagCapturesControlsGalleryButton)
local FFlagCapturesControlsUseBuilderIcons = require(Parent_2.Flags.FFlagCapturesControlsUseBuilderIcons)
local FFlagMomentsCaptureEndIxpEnabled = require(Parent_2.Flags.FFlagMomentsCaptureEndIxpEnabled)
local FFlagCapturesInExpLazyMomentsEligibility = require(Parent_2.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local FIntMomentsInExperienceMinCaptureSeconds = require(Parent_2.Flags.FIntMomentsInExperienceMinCaptureSeconds)
local u121 = if not FFlagCapturesControlsGalleryButton then "size-1200-1200" else "size-1000-1000"
local FrameVideoCamera = if not FFlagCapturesControlsUseBuilderIcons then
    "icons/controls/screenRecord_alt"
else
    IconName.FrameVideoCamera
local Large = if not FFlagCapturesControlsUseBuilderIcons then nil else IconSize.Large

return function(a1)
    -- Line: 68
    -- upvalues: useAnalytics (val), useDispatch (val), useLocalization (val), useTokens (val), useSelector (val)
    -- upvalues: Constants (val), FFlagMomentsCaptureEndIxpEnabled (val), useRef (val), useEffect (val)
    -- upvalues: isEligibleForMoments (val), FIntMomentsInExperienceMinCaptureSeconds (val), useCallback (val)
    -- upvalues: EventNames (val), FFlagCapturesInExpLazyMomentsEligibility (val), captureGenerations (val)
    -- upvalues: StopVideoCapture (val), CaptureTriggerType (val), LogCaptureEndExposureWhenEligible (val)
    -- upvalues: logCaptureEndLayerExposure (val), ReactOtter (val), u99 (val), canCreateMoments (val)
    -- upvalues: CheckMomentsEligibility (val), StartVideoCapture (val), React (val), View (val), u121 (val)
    -- upvalues: Tooltip (val), PopoverAlign (val), Icon (val), FrameVideoCamera (val), Large (val), Foundation (val)
    -- upvalues: RadialProgressBar (val)
    -- types: a1: table
    local v1, v2
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v3 = useLocalization({
        captureVideo = "Feature.Captures.Title.CaptureVideoTooltip",
        videoCaptureInProgressTitle = "Feature.Captures.Title.VideoCaptureInProgressTooltip",
    })
    local v4 = useTokens()
    local u12 = useSelector(function(a1) -- Line: 77; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsVideoCaptureActive.status
    end)
    local u15 = useSelector(function(a1) -- Line: 81; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsVideoCaptureActive.triggerType
    end)
    local u20 = if not FFlagMomentsCaptureEndIxpEnabled then
        nil
    else
        useSelector(function(a1) -- Line: 87; upvalues: Constants (upval)
            return a1[Constants.RoduxKey].MomentsEligibility
        end)
    local u25 = if not FFlagMomentsCaptureEndIxpEnabled then nil else useRef(nil)

    if FFlagMomentsCaptureEndIxpEnabled then
        v1 = {u12}
        useEffect(
            function() -- Line: 96; upvalues: u25 (val), u12 (val)
                u25.current = if not u12 then nil else os.clock()
            end,
            v1
        )
    end

    local function shouldLogCaptureEndExposure()
        -- Line: 101
        -- upvalues: u25 (val), isEligibleForMoments (upval), u20 (val)
        -- upvalues: FIntMomentsInExperienceMinCaptureSeconds (upval)
        local current = u25.current
        local v1 = isEligibleForMoments(u20)

        if v1 then
            v1 = false

            if current ~= nil then
                local v2 = os.clock() - current
                v1 = FIntMomentsInExperienceMinCaptureSeconds <= v2
            end
        end

        return v1
    end

    local function isLongEnoughForMoment()
        -- Line: 109
        -- upvalues: u25 (val), FIntMomentsInExperienceMinCaptureSeconds (upval)
        local current = u25.current
        local v1 = false

        if current ~= nil then
            local v2 = os.clock() - current
            v1 = FIntMomentsInExperienceMinCaptureSeconds <= v2
        end

        return v1
    end

    v1 = if not FFlagMomentsCaptureEndIxpEnabled then {u12} else {u12, u15, u20}
    local v5 = useCallback(
        function()
            -- Line: 118
            -- upvalues: u12 (val), u2 (val), EventNames (upval), FFlagCapturesInExpLazyMomentsEligibility (upval)
            -- upvalues: captureGenerations (upval), u4 (val), StopVideoCapture (upval)
            -- upvalues: FFlagMomentsCaptureEndIxpEnabled (upval), u15 (val), CaptureTriggerType (upval), u25 (val)
            -- upvalues: FIntMomentsInExperienceMinCaptureSeconds (upval), LogCaptureEndExposureWhenEligible (upval)
            -- upvalues: isEligibleForMoments (upval), u20 (val), logCaptureEndLayerExposure (upval)
            local v1, v2

            if not u12 then
                return
            end

            u2.fireEvent(EventNames.CapturesEntrypointVideoDeactivatedAutomatically)

            local v3 = nil

            if FFlagCapturesInExpLazyMomentsEligibility then
                v3 = captureGenerations.endRecording()
            end

            u4(StopVideoCapture())

            if FFlagCapturesInExpLazyMomentsEligibility then
                if FFlagMomentsCaptureEndIxpEnabled and u15 == CaptureTriggerType.UserCapture then
                    local current = u25.current
                    v1 = false

                    if current ~= nil then
                        v2 = os.clock() - current
                        v1 = FIntMomentsInExperienceMinCaptureSeconds <= v2
                    end

                    if v1 then
                        u4(LogCaptureEndExposureWhenEligible(v3))
                        return
                    end
                end

                return
            end

            if FFlagMomentsCaptureEndIxpEnabled and u15 == CaptureTriggerType.UserCapture then
                local current_2 = u25.current
                v1 = isEligibleForMoments(u20)

                if v1 then
                    v1 = false

                    if current_2 ~= nil then
                        v2 = os.clock() - current_2
                        v1 = FIntMomentsInExperienceMinCaptureSeconds <= v2
                    end
                end

                if v1 then
                    logCaptureEndLayerExposure()
                end
            end
        end,
        v1
    )
    local v6, u74 = ReactOtter.useAnimatedBinding(0, v5)
    local v7 = {u74, u12}

    useEffect(
        function() -- Line: 152; upvalues: u12 (val), u74 (val), ReactOtter (upval), u99 (upval)
            if u12 then
                u74(
                    ReactOtter.ease(
                        1,
                        {duration = u99, easingStyle = Enum.EasingStyle.Linear}
                    )
                )
                return
            end

            u74(ReactOtter.instant(0))
        end,
        v7
    )

    v7 = {u12}
    local v8 = useCallback(
        function()
            -- Line: 163
            -- upvalues: u12 (val), u2 (val), EventNames (upval), FFlagCapturesInExpLazyMomentsEligibility (upval)
            -- upvalues: captureGenerations (upval), canCreateMoments (upval), u4 (val), CheckMomentsEligibility (upval)
            -- upvalues: StartVideoCapture (upval)
            if u12 then
                return
            end

            u2.fireEvent(EventNames.CapturesEntrypointVideoActivated)

            if FFlagCapturesInExpLazyMomentsEligibility then
                captureGenerations.startRecording()

                if canCreateMoments() then
                    u4(CheckMomentsEligibility(game.GameId))
                end
            end

            u4(StartVideoCapture())
        end,
        v7
    )
    local v9 = if not FFlagMomentsCaptureEndIxpEnabled then {u12} else {u12, u20}
    v7 = useCallback(
        function()
            -- Line: 186
            -- upvalues: u12 (val), u2 (val), EventNames (upval), FFlagCapturesInExpLazyMomentsEligibility (upval)
            -- upvalues: captureGenerations (upval), u4 (val), StopVideoCapture (upval)
            -- upvalues: FFlagMomentsCaptureEndIxpEnabled (upval), u25 (val)
            -- upvalues: FIntMomentsInExperienceMinCaptureSeconds (upval), LogCaptureEndExposureWhenEligible (upval)
            -- upvalues: isEligibleForMoments (upval), u20 (val), logCaptureEndLayerExposure (upval)
            local v1, v2

            if not u12 then
                return
            end

            u2.fireEvent(EventNames.CapturesEntrypointVideoDeactivated)

            local v3 = nil

            if FFlagCapturesInExpLazyMomentsEligibility then
                v3 = captureGenerations.endRecording()
            end

            u4(StopVideoCapture())

            if FFlagCapturesInExpLazyMomentsEligibility then
                if FFlagMomentsCaptureEndIxpEnabled then
                    local current = u25.current
                    v1 = false

                    if current ~= nil then
                        v2 = os.clock() - current
                        v1 = FIntMomentsInExperienceMinCaptureSeconds <= v2
                    end

                    if v1 then
                        u4(LogCaptureEndExposureWhenEligible(v3))
                        return
                    end
                end

                return
            end

            if FFlagMomentsCaptureEndIxpEnabled then
                local current_2 = u25.current
                v1 = isEligibleForMoments(u20)

                if v1 then
                    v1 = false

                    if current_2 ~= nil then
                        v2 = os.clock() - current_2
                        v1 = FIntMomentsInExperienceMinCaptureSeconds <= v2
                    end
                end

                if v1 then
                    logCaptureEndLayerExposure()
                end
            end
        end,
        v9
    )
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v10 = {
        VideoCaptureStartCTA = if u12 then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = a1.layoutOrder,
                    onActivated = v8,
                    tag = {
                        [u121] = true,
                        ["anchor-center-center auto-xy clip position-center-center radius-circle"] = true,
                    },
                },
                {
                    StartIconWithTooltip = React.createElement(
                        Tooltip,
                        {
                            align = PopoverAlign.Center,
                            side = a1.popoverSide,
                            title = v3.captureVideo,
                        },
                        React.createElement(
                            View,
                            {tag = u121},
                            {
                                Icon = React.createElement(
                                    Icon,
                                    {
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.fromScale(0.5, 0.5),
                                        name = FrameVideoCamera,
                                        size = Large,
                                        style = v4.Color.Content.Emphasis,
                                    }
                                ),
                            }
                        )
                    ),
                }
            ),
    }
    v10.VideoCaptureDisabledStartCTA = if not u12 or u15 ~= CaptureTriggerType.LegacyCapture then
        nil
    else
        React.createElement(
            View,
            {
                tag = "anchor-center-center auto-xy clip position-center-center radius-circle",
                LayoutOrder = a1.layoutOrder,
            },
            {
                StartIconWithTooltip = React.createElement(
                    Tooltip,
                    {
                        align = PopoverAlign.Center,
                        side = a1.popoverSide,
                        title = v3.videoCaptureInProgressTitle,
                    },
                    React.createElement(
                        Icon,
                        {
                            name = FrameVideoCamera,
                            size = Large,
                            style = v4.Color.Content.Muted,
                        }
                    )
                ),
            }
        )

    if not u12 then
        v2 = nil
    elseif u15 == CaptureTriggerType.UserCapture then
        v2 = React.createElement(
            View,
            {
                tag = "anchor-center-center clip position-center-center radius-circle size-900-900 padding-xxsmall",
                LayoutOrder = a1.layoutOrder,
            },
            {
                VideoCaptureStopCTA = if u15 ~= CaptureTriggerType.UserCapture then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = "anchor-center-center bg-over-media-300 col flex-evenly position-center-center size-700-700 radius-circle",
                            onActivated = v7,
                        },
                        {
                            VideoCaptureStopIcon = React.createElement(
                                Icon,
                                {
                                    name = "icons/controls/mediaStop_small",
                                    size = Foundation.Enums.IconSize.Small,
                                    style = v4.Color.System.Alert,
                                }
                            ),
                        }
                    ),
                VideoCaptureActiveIndicator = if u15 ~= CaptureTriggerType.DeveloperCapture then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = "anchor-center-center col flex-evenly position-center-center size-700-700 radius-circle",
                        },
                        {
                            VideoCaptureIndicatorIcon = React.createElement(
                                View,
                                {
                                    tag = "anchor-center-center bg-alert position-center-center size-300-300 radius-circle",
                                }
                            ),
                        }
                    ),
                ProgressBar = React.createElement(
                    RadialProgressBar,
                    {progress = v6}
                ),
            }
        )
    elseif u15 ~= CaptureTriggerType.DeveloperCapture then
        v2 = nil
    else
        v2 = React.createElement(
            View,
            {
                tag = "anchor-center-center clip position-center-center radius-circle size-900-900 padding-xxsmall",
                LayoutOrder = a1.layoutOrder,
            },
            {
                VideoCaptureStopCTA = if u15 ~= CaptureTriggerType.UserCapture then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = "anchor-center-center bg-over-media-300 col flex-evenly position-center-center size-700-700 radius-circle",
                            onActivated = v7,
                        },
                        {
                            VideoCaptureStopIcon = React.createElement(
                                Icon,
                                {
                                    name = "icons/controls/mediaStop_small",
                                    size = Foundation.Enums.IconSize.Small,
                                    style = v4.Color.System.Alert,
                                }
                            ),
                        }
                    ),
                VideoCaptureActiveIndicator = if u15 ~= CaptureTriggerType.DeveloperCapture then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = "anchor-center-center col flex-evenly position-center-center size-700-700 radius-circle",
                        },
                        {
                            VideoCaptureIndicatorIcon = React.createElement(
                                View,
                                {
                                    tag = "anchor-center-center bg-alert position-center-center size-300-300 radius-circle",
                                }
                            ),
                        }
                    ),
                ProgressBar = React.createElement(
                    RadialProgressBar,
                    {progress = v6}
                ),
            }
        )
    end

    v10.VideoCaptureActiveView = v2

    return createElement(Fragment, nil, v10)
end