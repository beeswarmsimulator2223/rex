-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Components.PlaybackToggleIndicator
-- Decompile time: 7.44 ms

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local FFlagLuaAppInterstitialAdPlayerR5 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local Icon = Foundation.Icon
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences
local u28 = if not FFlagLuaAppInterstitialAdPlayerR5 then 64 else 48
local u31 = if not FFlagLuaAppInterstitialAdPlayerR5 then nil else 0.25
local u32 = {frequency = 4, dampingRatio = 1}
local u33 = {duration = 0.15, easingStyle = Enum.EasingStyle.Quad}

return function(a1)
    -- Line: 38
    -- upvalues: useTokens (val), usePreferences (val), React (val), ReactOtter (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR5 (val), u32 (val), u33 (val), View (val), u28 (val), u31 (val)
    -- upvalues: Icon (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local v2, u10 = React.useState(false)
    local v3, u15 = ReactOtter.useAnimatedBinding(0)
    local u21 = if not FFlagLuaAppInterstitialAdPlayerR5 then
        nil
    else
        React.useRef(a1.startPauseButtonShows)

    if u21 then
        u21.current = a1.startPauseButtonShows
    end

    local useEffect = React.useEffect
    local v4 = {a1.toggleCount, reducedMotion}

    useEffect(
        function()
            -- Line: 52
            -- upvalues: a1 (val), u21 (val), u10 (val), reducedMotion (val), ReactOtter (upval), u32 (upval), u15 (val)
            -- upvalues: u33 (upval)
            if a1.toggleCount == 0 then
                return
            end

            if u21 and u21.current then
                u10(false)
                return
            end

            u10(true)

            local v1 = if not reducedMotion then
                ReactOtter.spring(1, u32)
            else
                ReactOtter.instant(1)
            u15(v1)

            local u28 = task.delay(
                0.8,
                function() -- Line: 65; upvalues: reducedMotion (upval), ReactOtter (upval), u33 (upval), u15 (upval)
                    local v1 = if not reducedMotion then
                        ReactOtter.ease(0, u33)
                    else
                        ReactOtter.instant(0)
                    u15(v1)
                end
            )
            local u32_2 = task.delay(
                0.9500000000000001,
                function() -- Line: 71; upvalues: u10 (upval)
                    u10(false)
                end
            )

            return function() -- Line: 74; upvalues: u28 (val), u32_2 (val)
                task.cancel(u28)
                task.cancel(u32_2)
            end
        end,
        v4
    )

    if not v2 then
        return nil
    end

    local createElement = React.createElement
    v4 = {
        tag = "position-center-center anchor-center-center",
        ZIndex = 3,
        testId = if not FFlagLuaAppInterstitialAdPlayerR5 then nil else "interstitial-ad-player--playback-toggle",
        Size = UDim2.fromOffset(u28, u28),
        scale = v3:map(function(a1) -- Line: 88; types: a1: number
            return a1 * 0.25 + 0.75
        end),
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        tag = if not FFlagLuaAppInterstitialAdPlayerR5 then
            "row align-x-center align-y-center size-full radius-circle clip bg-over-media-0"
        else
            "row align-x-center align-y-center size-full radius-circle clip",
        backgroundStyle = if not FFlagLuaAppInterstitialAdPlayerR5 then
            nil
        else
            {Color3 = v1.Color.OverMedia.OverMedia_0.Color3, Transparency = u31},
        GroupTransparency = v3:map(function(a1) -- Line: 100; types: a1: number
            return 1 - a1
        end),
    }
    local v7 = {}
    local createElement_3 = React.createElement
    local v8 = {name = if not a1.isPlaying then "play-large" else "pause-large"}
    local XLarge = if not FFlagLuaAppInterstitialAdPlayerR5 then IconSize.Large else IconSize.XLarge
    v8.size = XLarge
    v8.style = v1.Color.Content.Emphasis
    v7.Glyph = createElement_3(Icon, v8)
    v5.Circle = createElement_2(View, v6, v7)

    return createElement(View, v4, v5)
end