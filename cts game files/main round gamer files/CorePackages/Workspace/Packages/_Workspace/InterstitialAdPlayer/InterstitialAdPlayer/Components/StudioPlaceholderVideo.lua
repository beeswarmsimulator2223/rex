-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Components.StudioPlaceholderVideo
-- Decompile time: 9.01 ms

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local VideoPlayer = require(Parent.VideoPlayer)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local FFlagLuaAppLocalizeStudioPrerollAd = require(InterstitialAdPlayer.Flags.FFlagLuaAppLocalizeStudioPrerollAd)

return {
    create = function(a1, a2)
        -- Line: 29
        -- upvalues: useTokens (val), FFlagLuaAppLocalizeStudioPrerollAd (val), useLocalization (val), React (val)
        -- upvalues: VideoPlayer (val), View (val), Text (val)
        -- types: a1: userdata, a2: number
        local u4 = math.round(a2 * 1000)
        return function(a1_2)
            -- Line: 35
            -- upvalues: useTokens (upval), FFlagLuaAppLocalizeStudioPrerollAd (upval), useLocalization (upval)
            -- upvalues: React (upval), VideoPlayer (upval), u4 (val), a1 (val), a2 (val), View (upval), Text (upval)
            local v1 = useTokens()
            local v2 = if not FFlagLuaAppLocalizeStudioPrerollAd then
                nil
            else
                useLocalization({
                    Top = "CoreScripts.Ads.Label.StudioInterstitialAdPlaceholder",
                    Middle = "CoreScripts.Ads.Label.StudioInterstitialAdPlaceholderHint",
                    Bottom = "CoreScripts.Ads.Label.StudioInterstitialAdPlaceholderToggle",
                })
            local u12 = React.useRef(a1_2)
            u12.current = a1_2
            local u16 = React.useRef(0)
            local u20 = React.useRef(0)

            React.useEffect(
                function() -- Line: 50; upvalues: u12 (val), VideoPlayer (upval)
                    local current = u12.current

                    if current.onAspectRatioChanged then
                        current.onAspectRatioChanged(1.7777777777777777)
                    end

                    if current.onLoadingStateChanged then
                        current.onLoadingStateChanged(VideoPlayer.VideoLoadingState.Loaded)
                    end
                end,
                {}
            )

            local useEffect_2 = React.useEffect
            local v3 = {a1_2.videoPlaybackStateRef}

            useEffect_2(
                function() -- Line: 60; upvalues: a1_2 (val), u12 (val), u20 (val), u16 (val), u4 (upval)
                    local videoPlaybackStateRef = a1_2.videoPlaybackStateRef

                    if videoPlaybackStateRef == nil then
                        return
                    end

                    local function u2() -- Line: 65; upvalues: u12 (upval), u20 (upval), u16 (upval), u4 (upval)
                        local v1 = {loopCount = 0, audioLevel = 0}
                        local shouldStartPlayback = u12.current.shouldStartPlayback
                            and u20.current == 0
                        v1.isPlaying = shouldStartPlayback
                        v1.playbackPositionMs = math.round(u16.current * 1000)
                        v1.videoLengthMs = u4
                        v1.endedCount = u20.current

                        return v1
                    end

                    videoPlaybackStateRef.current = u2

                    return function() -- Line: 76; upvalues: videoPlaybackStateRef (val), u2 (val)
                        if videoPlaybackStateRef.current == u2 then
                            videoPlaybackStateRef.current = nil
                        end
                    end
                end,
                v3
            )

            React.useEffect(
                function() -- Line: 83; upvalues: a1 (upval), u12 (val), u20 (val), u16 (val), a2 (upval)
                    local u4 = a1:Connect(function(a1)
                        -- Line: 84
                        -- upvalues: u12 (upval), u20 (upval), u16 (upval), a2 (upval)
                        -- types: a1: number
                        local current = u12.current

                        if current.shouldStartPlayback and not (0 < u20.current) then
                            u16.current = math.min(a2, u16.current + a1)
                            local current_3 = u16.current

                            if a2 <= current_3 then
                                local v1 = u20
                                v1.current = v1.current + 1

                                if current.onVideoEnded then
                                    current.onVideoEnded()
                                end
                            end
                        end
                    end)
                    return function() -- Line: 97; upvalues: u4 (val)
                        u4:Disconnect()
                    end
                end,
                {}
            )

            local createElement = React.createElement
            local v4 = View
            v3 = {
                testId = "interstitial-ad-player--studio-placeholder-video",
                Size = a1_2.Size,
                ZIndex = a1_2.ZIndex,
                backgroundStyle = v1.Color.Extended.Black.Black_100,
            }
            local v5 = {}
            local createElement_2 = React.createElement
            local v6 = {}
            local createElement_3 = React.createElement
            local v7 = {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-center content-emphasis",
                Text = if not FFlagLuaAppLocalizeStudioPrerollAd then "A video ad would play here" else v2.Top,
            }
            v6.TopLabel = createElement_3(Text, v7)
            local createElement_4 = React.createElement
            v7 = {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default",
                Text = if not FFlagLuaAppLocalizeStudioPrerollAd then
                    "Your game loads behind this ad. Make sure join-time moments start after the ad ends"
                else
                    v2.Middle,
            }
            v6.MiddleLabel = createElement_4(Text, v7)
            local createElement_5 = React.createElement
            v7 = {
                LayoutOrder = 3,
                tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default",
                Text = if not FFlagLuaAppLocalizeStudioPrerollAd then
                    "Turn this on or off in Player Emulator."
                else
                    v2.Bottom,
            }
            v6.BottomLabel = createElement_5(Text, v7)
            v5.Labels = createElement_2(
                View,
                {
                    tag = "col align-x-center gap-small position-center-center anchor-center-center size-full-0 auto-y padding-x-xlarge",
                },
                v6
            )

            return createElement(v4, v3, v5)
        end
    end,
}