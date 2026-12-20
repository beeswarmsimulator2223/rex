-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.PlaybackToggleIndicator
-- Decompile time: 11.58 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local MomentContext = require(script.Parent.MomentContext)
local PlayButtonMuteToggle = require(script.Parent.PlayButtonMuteToggle)
local PlaybackToggleIndicatorLayout = require(script.Parent.PlaybackToggleIndicatorLayout)
local getFeedMuteVariant = require(Moments.Components.FeedMuteToggle.getFeedMuteVariant)
local playbackToggleIndicatorMachine = require(script.Parent.playbackToggleIndicatorMachine)
local useIsPlaying = require(Moments.Hooks.useIsPlaying)
local useSignalState = SignalsReact.useSignalState
local Icon = Foundation.Icon
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences
local CIRCLE_SIZE = PlaybackToggleIndicatorLayout.CIRCLE_SIZE
local u62 = {frequency = 4, dampingRatio = 1}
local u63 = {duration = 0.15, easingStyle = Enum.EasingStyle.Quad}
local ZINDEX = PlaybackToggleIndicatorLayout.ZINDEX

local function defaultSchedule(a1, a2) -- Line: 52; types: a1: number, a2: function
    local u5 = task.delay(a1 / 1000, a2)
    return function() -- Line: 54; upvalues: u5 (val)
        task.cancel(u5)
    end
end

return function(a1)
    -- Line: 65
    -- upvalues: MomentContext (val), useTokens (val), usePreferences (val), React (val), ReactOtter (val)
    -- upvalues: useIsPlaying (val), Signals (val), useSignalState (val), u62 (val), u63 (val), defaultSchedule (val)
    -- upvalues: playbackToggleIndicatorMachine (val), View (val), CIRCLE_SIZE (val), ZINDEX (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val), getFeedMuteVariant (val), PlayButtonMuteToggle (val)
    -- types: a1: table
    local controller = MomentContext.useMoment().controller
    local v1 = useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local v2, u14 = React.useState(false)
    local v3, u19 = ReactOtter.useAnimatedBinding(0)
    local v4 = useIsPlaying()
    local v5 = {controller}
    local v6 = useSignalState(
        (React.useMemo(
            function() -- Line: 75; upvalues: Signals (upval), controller (val)
                return Signals.createComputed(function(a1) -- Line: 76; upvalues: controller (upval)
                    if controller == nil then
                        return "Idle"
                    end

                    return controller.getState(a1).readiness
                end)
            end,
            v5
        ))
    )
    local u34 = React.useRef(nil)

    function u34.current(a1)
        -- Line: 87
        -- upvalues: reducedMotion (val), ReactOtter (upval), u62 (upval), u63 (upval), u19 (val)
        u19(if not reducedMotion then if a1 ~= "enter" then ReactOtter.ease(0, u63) else ReactOtter.spring(1, u62) else ReactOtter.instant(if a1 ~= "enter" then 0 else 1))
    end

    local u39 = React.useRef(nil)
    local scheduleOverride = a1.scheduleOverride or defaultSchedule
    u39.current = scheduleOverride
    local u50 = React.useMemo(
        function() -- Line: 105; upvalues: playbackToggleIndicatorMachine (upval), u39 (val), u14 (val), u34 (val)
            return playbackToggleIndicatorMachine(
                {dwellMs = 800, exitDurationMs = 150},
                {
                    schedule = function(a1, a2) -- Line: 110; upvalues: u39 (upval); types: a1: number, a2: function
                        return u39.current(a1, a2)
                    end,
                    setMounted = u14,
                    animate = function(a1) -- Line: 114; upvalues: u34 (upval)
                        u34.current(a1)
                    end,
                }
            )
        end,
        {}
    )
    local v7 = {u50}

    React.useEffect(
        function() -- Line: 122; upvalues: u50 (val)
            return function() -- Line: 123; upvalues: u50 (upval)
                u50.dispose()
            end
        end,
        v7
    )

    v7 = {controller, u50}
    React.useEffect(
        function() -- Line: 131; upvalues: controller (val), Signals (upval), u50 (val)
            if controller == nil then
                return
            end

            local u1 = nil

            return (Signals.createEffect(function(a1) -- Line: 136; upvalues: controller (upval), u1 (ref), u50 (upval)
                local v1 = controller.getUserToggleNonce(a1)

                if u1 == nil then
                    u1 = v1
                    return
                end

                if v1 == u1 then
                    return
                end

                u1 = v1
                u50.notifyUserToggle()
            end))
        end,
        v7
    )

    local u68 = false

    if v6 == "Ready" then
        u68 = not v4
    end

    if not v2 and not u68 then
        return nil
    end

    local v8 = v3:map(function(a1) -- Line: 156; upvalues: u68 (val); types: a1: number
        if u68 then
            return 1
        end

        return a1 * 0.25 + 0.75
    end)
    v7 = v3:map(function(a1) -- Line: 163; upvalues: u68 (val); types: a1: number
        if u68 then
            return 0
        end

        return 1 - a1
    end)
    local createElement = React.createElement
    local v9 = {
        tag = "position-center-center anchor-center-center",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(CIRCLE_SIZE, CIRCLE_SIZE),
        scale = v8,
        ZIndex = ZINDEX,
    }
    local v10 = {}
    local createElement_2 = React.createElement
    local v11 = {}
    local createElement_3 = React.createElement
    local v12 = {}
    local PauseLarge = if not v4 then IconName.PlayLarge else IconName.PauseLarge
    v12.name = PauseLarge
    v12.size = IconSize.Large
    v12.style = v1.Color.Content.Emphasis
    v11.Glyph = createElement_3(Icon, v12)
    v10.Circle = createElement_2(
        View,
        {
            tag = "row align-x-center align-y-center size-full radius-circle clip bg-over-media-0",
            GroupTransparency = v7,
        },
        v11
    )
    v10.MuteToggle = if getFeedMuteVariant() ~= "PlayButton" then
        nil
    else
        if not u68 then nil else React.createElement(PlayButtonMuteToggle)

    return createElement(View, v9, v10)
end