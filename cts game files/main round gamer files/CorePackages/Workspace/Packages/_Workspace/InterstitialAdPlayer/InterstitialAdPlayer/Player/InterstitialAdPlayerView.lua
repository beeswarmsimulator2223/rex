-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Player.InterstitialAdPlayerView
-- Decompile time: 43.70 ms

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local VideoPlayer = require(Parent.VideoPlayer)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)

require(InterstitialAdPlayer.AdSession)

local EndCard = require(InterstitialAdPlayer.Components.EndCard)
local AdMenu = require(InterstitialAdPlayer.Components.AdMenu)
local OverMediaControls = require(InterstitialAdPlayer.Components.OverMediaControls)
local PlaybackToggleIndicator = require(InterstitialAdPlayer.Components.PlaybackToggleIndicator)

require(InterstitialAdPlayer.PlusUpsell)

local ReportAdDialog = require(InterstitialAdPlayer.Components.ReportAdDialog)
local ReportAdErrorBoundary = require(InterstitialAdPlayer.Components.ReportAdErrorBoundary)
local WhyThisAdDialog = require(InterstitialAdPlayer.Components.WhyThisAdDialog)

require(InterstitialAdPlayer.types)

local FFlagLuaAppInterstitialAdPlusUpsell = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local Badge = Foundation.Badge
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local Progress = Foundation.Progress
local View = Foundation.View
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeVariant = Foundation.Enums.BadgeVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization
local useMostRecentOrDefaultFocusBehavior = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior
local FFlagLuaAppInterstitialAdBadgeAfterFonts = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdBadgeAfterFonts)
local FFlagLuaAppInterstitialAdEndCard = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdPlayerR1 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppInterstitialAdVideoUsage = VideoPlayer.FFlagLuaAppInterstitialAdVideoUsage
local FFlagLuaAppStudioPrerollAdSimulation = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)
local u120 = Vector2.new(320, 320)
local u121 = {Transparency = 0}
u121.Color3 = Color3.new(0, 0, 0)
local u132 = if not FFlagLuaAppInterstitialAdVideoUsage then
    nil
else
    Enum.InternalVideoUsage:FromName("InterstitialAd")
local u133 = {duration = 0.4, easingStyle = Enum.EasingStyle.Sine}
local u135 = {duration = 0.18, easingStyle = Enum.EasingStyle.Sine}
local u137 = {
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
}

local function usePlusUpsellReachable() -- Line: 82; upvalues: Responsive (val)
    return Responsive.usePreferredInput() ~= Responsive.Input.Directional
end

local function InfoPanel(a1)
    -- Line: 148
    -- upvalues: useTokens (val), useLocalization (val), FFlagLuaAppInterstitialAdPlayerR1 (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlusUpsell (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), Responsive (val), React (val), View (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR5 (val), FFlagLuaAppInterstitialAdBadgeAfterFonts (val), Badge (val)
    -- upvalues: BadgeVariant (val), BadgeShape (val), IconButton (val), InputSize (val), AdMenu (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val), Menu (val), u137 (val), Progress (val), ProgressShape (val)
    -- upvalues: ProgressSize (val), OverMediaControls (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local view = a1.view
    local v4 = {
        Ad = "Feature.NativeAds.Label.Ad",
        SkipAd = "CoreScripts.Ads.Label.SkipAd",
        WhyThisAd = if not FFlagLuaAppInterstitialAdPlayerR1 then "CoreScripts.Ads.Label.WhyThisAd" else nil,
        ReportAd = if not FFlagLuaAppInterstitialAdPlayerR1 then "CoreScripts.Ads.Label.ReportAd" else nil,
        GoAdFree = if not FFlagLuaAppInterstitialAdPlusUpsell then nil else "CoreScripts.Ads.Action.GoAdFree",
        SkipIn = {"CoreScripts.Ads.Label.SkipIn", RBX_NUMBER = view.secondsUntilSkip},
    }
    local v5 = if not FFlagLuaAppInterstitialAdPlayerR1 then
        nil
    else
        {"CoreScripts.Ads.Label.SkipToGameIn", RBX_NUMBER = view.secondsUntilSkip}
    v4.SkipToGameIn = v5
    local v6 = useLocalization(v4)
    v4 = if not FFlagLuaAppInterstitialAdPlayerR1 then
        useFocusRoot({
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
            isFocusable = view.overlay == "Menu",
        })
    else
        nil

    if not FFlagLuaAppInterstitialAdPlayerR1 then
        v5 = {
            {id = "WhyThisAd", icon = "circle-i", text = v6.WhyThisAd},
            {id = "ReportAd", icon = "flag", text = v6.ReportAd},
        }
    else
        v5 = nil
    end

    local v7 = if not FFlagLuaAppInterstitialAdPlusUpsell then
        nil
    else
        Responsive.usePreferredInput() ~= Responsive.Input.Directional
    local v8 = nil

    if not FFlagLuaAppInterstitialAdPlayerR1 then
        if v5 and FFlagLuaAppInterstitialAdPlusUpsell and view.offersPlusUpsell and v7 then
            table.insert(
                v5,
                1,
                {id = "GoAdFree", icon = "roblox-plus", text = v6.GoAdFree}
            )
        end
    else
        v8 = if not FFlagLuaAppInterstitialAdPlusUpsell or not view.offersPlusUpsell or not v7 then
            nil
        else
            {id = "GoAdFree", icon = "roblox-plus", text = v6.GoAdFree}
    end

    local createElement = React.createElement
    local v9 = {
        tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y",
        ZIndex = 2,
        backgroundStyle = v3.Color.Surface.Surface_0,
    }
    v9.padding = {
        top = UDim.new(0, 48),
        bottom = UDim.new(0, v3.Padding.XLarge),
        left = UDim.new(0, v3.Padding.XLarge),
        right = UDim.new(0, v3.Padding.XLarge),
    }
    v9.layout = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, v3.Gap.Small),
    }
    local v10 = {}
    local createElement_2 = React.createElement
    local v11 = {Rotation = 90}
    local v12 = if not FFlagLuaAppInterstitialAdPlayerR5 then
        NumberSequence.new(1, 0.1)
    else
        NumberSequence.new(1, 0.2)
    v11.Transparency = v12
    v10.Scrim = createElement_2("UIGradient", v11)
    local createElement_3 = React.createElement
    v12 = {
        Information = React.createElement(
            View,
            {LayoutOrder = 1, tag = "row align-y-center grow gap-small auto-y"},
            {
                Ad = if not FFlagLuaAppInterstitialAdBadgeAfterFonts or a1.controlsVisible then
                    React.createElement(
                        Badge,
                        {
                            text = v6.Ad,
                            variant = BadgeVariant.Standard,
                            shape = BadgeShape.Box,
                        }
                    )
                else
                    nil,
            }
        ),
    }
    local createElement_6 = React.createElement
    local v13 = {
        Mute = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                testId = "interstitial-ad-player--mute",
                icon = if not view.muted then "speaker" else "speaker-slash",
                size = InputSize.Large,
                onActivated = a1.onToggleMute,
            }
        ),
    }

    if not FFlagLuaAppInterstitialAdPlayerR1 then
        v2 = React.createElement(
            Menu,
            {
                LayoutOrder = 2,
                ref = v4,
                selectionGroup = u137,
                isOpen = view.overlay == "Menu",
                items = v5,
                size = InputSize.Large,
                side = PopoverSide.Left,
                align = PopoverAlign.End,
                onPressedOutside = a1.onCloseOverlay,
                onActivated = function(a1_2) -- Line: 287; upvalues: a1 (val), FFlagLuaAppInterstitialAdPlusUpsell (upval)
                    if a1_2 ~= "WhyThisAd" and a1_2 ~= "ReportAd" then
                        if FFlagLuaAppInterstitialAdPlusUpsell
                            and a1_2 == "GoAdFree"
                            and a1.onOpenPlusUpsell then
                            a1.onOpenPlusUpsell("menu")
                        end

                        return
                    end

                    a1.onOpenOverlay(a1_2)
                end,
            },
            {
                Button = React.createElement(
                    IconButton,
                    {
                        testId = "interstitial-ad-player--more",
                        icon = "three-dots-vertical",
                        size = InputSize.Large,
                        onActivated = a1.onToggleMenu,
                    }
                ),
            }
        )
    else
        v2 = React.createElement(
            AdMenu.Menu,
            {
                LayoutOrder = 2,
                isOpen = view.overlay == "Menu",
                side = PopoverSide.Left,
                align = PopoverAlign.End,
                onOpenOverlay = a1.onOpenOverlay,
                onClose = a1.onCloseOverlay,
                leadingItems = if not v8 then nil else {v8},
                onLeadingItemActivated = if not FFlagLuaAppInterstitialAdPlusUpsell then
                    nil
                else
                    function(a1_2) -- Line: 262; upvalues: a1 (val); types: a1_2: string
                        if a1_2 == "GoAdFree" and a1.onOpenPlusUpsell then
                            a1.onOpenPlusUpsell("menu")
                        end
                    end,
            },
            {
                Button = React.createElement(
                    IconButton,
                    {
                        testId = "interstitial-ad-player--more",
                        icon = "three-dots-vertical",
                        size = InputSize.Large,
                        onActivated = a1.onToggleMenu,
                    }
                ),
            }
        )
    end

    v13.More = v2
    v12.ActionRail = createElement_6(
        View,
        {LayoutOrder = 2, tag = "col auto-xy"},
        v13
    )
    v10.Top = createElement_3(
        View,
        {LayoutOrder = 1, tag = "row align-y-bottom gap-large size-full-0 auto-y"},
        v12
    )
    local createElement_12 = React.createElement
    v12 = {}
    local createElement_13 = React.createElement
    local v14 = {
        shape = ProgressShape.Bar,
        size = ProgressSize.Small,
        width = UDim.new(1, 0),
        value = a1.progress:map(function(a1) -- Line: 317; types: a1: number
            return a1 * 100
        end),
    }
    v12.Progress = createElement_13(Progress, v14)
    v10.ProgressRow = createElement_12(
        View,
        {LayoutOrder = 2, tag = "row align-y-center size-full-400"},
        v12
    )
    local createElement_14 = React.createElement
    v11 = {
        LayoutOrder = 3,
        tag = {
            ["row flex-x-between align-y-center size-full-0 auto-y"] = view.hasClickThrough,
            ["row align-x-right align-y-center size-full-0 auto-y"] = not view.hasClickThrough,
        },
    }
    v12 = {
        ClickOut = if not view.hasClickThrough then
            nil
        else
            React.createElement(
                OverMediaControls.ClickOutButton,
                {
                    logo = a1.advertiserLogo,
                    ctaButtonType = a1.ctaButtonType,
                    onActivated = a1.onClickOut,
                }
            ),
    }

    if not view.isSkippable then
        v1 = nil
    else
        local createElement_16 = React.createElement
        local SkipButton = OverMediaControls.SkipButton
        v14 = {}
        local SkipAd = if not FFlagLuaAppInterstitialAdPlayerR1 then
            if not view.canSkip then v6.SkipIn else v6.SkipAd
        else
            if not view.canSkip then v6.SkipToGameIn else v6.SkipAd
        v14.text = SkipAd
        v14.isDisabled = not view.canSkip
        v14.onActivated = a1.onSkip
        v1 = createElement_16(SkipButton, v14)
    end

    v12.Skip = v1
    v10.Actions = createElement_14(View, v11, v12)

    return createElement(View, v9, v10)
end

local function ReportAdFocusRoot(a1)
    -- Line: 352
    -- upvalues: useTokens (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), React (val), View (val)
    -- upvalues: StateLayerAffordance (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            testId = "interstitial-ad-player--report-ad",
            tag = "size-full",
            ZIndex = 5,
            backgroundStyle = (useTokens()).Color.Common.Backdrop,
            onActivated = function() -- Line: 363
            end,
            stateLayer = {affordance = StateLayerAffordance.None},
            selection = {Selectable = false},
            ref = useFocusRoot({
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            }),
        },
        a1.children
    )
end

return function(a1)
    -- Line: 370
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), FFlagLuaAppInterstitialAdEndCard (val)
    -- upvalues: useMostRecentOrDefaultFocusBehavior (val), FFlagLuaAppInterstitialAdPlusUpsell (val), Responsive (val)
    -- upvalues: useLocalization (val), React (val), View (val), u137 (val), StateLayerAffordance (val)
    -- upvalues: PlaybackToggleIndicator (val), FFlagLuaAppInterstitialAdPlayerR5 (val), OverMediaControls (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (val), u133 (val), u135 (val), InfoPanel (val), AdMenu (val)
    -- upvalues: u120 (val), u121 (val), u132 (val), EndCard (val), WhyThisAdDialog (val), ReportAdErrorBoundary (val)
    -- upvalues: ReportAdFocusRoot (val), ReportAdDialog (val), FFlagLuaAppStudioPrerollAdSimulation (val)
    -- types: a1: table
    local u56, v1, v2, v3, v4
    local view = a1.view
    local video = a1.video
    local v5 = {
        isAutoFocusRoot = true,
        shouldRestoreFocus = false,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
    }

    if not FFlagLuaAppInterstitialAdEndCard then
        v4 = true

        if view.overlay ~= nil then
            v4 = view.overlay == "Browser"
        end
    elseif view.overlay == nil then
        v4 = not view.showsEndCard
    else
        v4 = false

        if view.overlay == "Browser" then
            v4 = not view.showsEndCard
        end
    end

    v5.isFocusable = v4
    v5, v4 = useMostRecentOrDefaultFocusBehavior((useFocusRoot(v5)))
    local v6 = if not FFlagLuaAppInterstitialAdPlusUpsell then
        nil
    else
        Responsive.usePreferredInput() ~= Responsive.Input.Directional
    local GoAdFree = if not FFlagLuaAppInterstitialAdPlusUpsell then
        nil
    else
        useLocalization({GoAdFree = "CoreScripts.Ads.Action.GoAdFree"}).GoAdFree

    if not FFlagLuaAppInterstitialAdPlusUpsell then
        u56 = nil
    else
        u56 = false

        if view.showsPlusUpsellChip == true then
            u56 = v6 == true
        end
    end

    if FFlagLuaAppInterstitialAdPlusUpsell then
        local useEffect = React.useEffect
        v1 = {u56, a1.onPlusUpsellChipShown}

        useEffect(
            function() -- Line: 394; upvalues: u56 (val), a1 (val)
                if u56 and a1.onPlusUpsellChipShown then
                    a1.onPlusUpsellChipShown()
                end
            end,
            v1
        )
    end

    local createElement = React.createElement
    v1 = {tag = "size-full", ZIndex = 2}
    v1.Visible = a1.controlsVisible
    v1.ref = v4
    v1.selectionGroup = u137
    local v7 = {
        TapToPause = React.createElement(
            View,
            {
                testId = "interstitial-ad-player--tap",
                tag = "size-full",
                ZIndex = 1,
                ref = v5,
                onActivated = a1.onTogglePause,
                stateLayer = {affordance = StateLayerAffordance.None},
            }
        ),
    }
    local createElement_3 = React.createElement
    local v8 = {isPlaying = not view.userPaused, toggleCount = view.toggleCount}
    v8.startPauseButtonShows = if not FFlagLuaAppInterstitialAdPlayerR5 then
        nil
    else
        view.showsPauseButton == true
    v7.PlaybackToggle = createElement_3(PlaybackToggleIndicator, v8)
    v7.PauseButton = if not FFlagLuaAppInterstitialAdPlayerR5 then
        nil
    else
        React.createElement(
            View,
            {
                tag = "position-center-center anchor-center-center auto-xy",
                ZIndex = 2,
                Visible = view.showsPauseButton == true,
            },
            {
                Pause = React.createElement(
                    OverMediaControls.PauseButton,
                    {fade = a1.pauseButtonFade}
                ),
            }
        )
    v7.JoiningServer = if not FFlagLuaAppInterstitialAdPlayerR1 then
        React.createElement(
            OverMediaControls.Fade,
            {
                tag = "position-top-center anchor-top-center size-full-0 auto-y",
                visible = view.showsJoiningServer,
                ease = u133,
            },
            {JoiningServer = React.createElement(OverMediaControls.JoiningServer)}
        )
    else
        nil

    if not FFlagLuaAppInterstitialAdPlayerR1 then
        local createElement_9 = React.createElement
        local Fade_3 = OverMediaControls.Fade
        v8 = {tag = "position-top-left anchor-top-left auto-xy padding-xlarge"}
        local userPaused = view.userPaused and view.isActive
        v8.visible = userPaused
        v8.ease = u135
        v2 = createElement_9(
            Fade_3,
            v8,
            {
                Back = React.createElement(
                    OverMediaControls.BackButton,
                    {onActivated = a1.onBack}
                ),
            }
        )
    else
        v2 = React.createElement(
            OverMediaControls.Fade,
            {
                tag = "position-top-left anchor-top-left auto-xy padding-xlarge",
                visible = view.showsBackButton == true,
                ease = u135,
            },
            {
                Back = React.createElement(
                    OverMediaControls.BackButton,
                    {onActivated = a1.onBack}
                ),
            }
        )
    end

    v7.TopLeft = v2
    v7.TopRight = if not FFlagLuaAppInterstitialAdPlusUpsell or not a1.onOpenPlusUpsell then
        nil
    else
        React.createElement(
            OverMediaControls.Fade,
            {
                tag = "position-top-right anchor-top-right auto-xy padding-xlarge",
                visible = u56 == true,
                ease = u133,
            },
            {
                Chip = React.createElement(
                    OverMediaControls.PlusUpsellChip,
                    {
                        text = GoAdFree,
                        onActivated = function() -- Line: 467; upvalues: a1 (val)
                            a1.onOpenPlusUpsell("chip")
                        end,
                    }
                ),
            }
        )
    v7.Info = if not view.isActive then nil else React.createElement(InfoPanel, a1)
    v7.MenuBackdrop = if not FFlagLuaAppInterstitialAdPlayerR1 then
        if view.overlay ~= "Menu" then
            nil
        else
            React.createElement(
                View,
                {
                    testId = "interstitial-ad-player--menu-backdrop",
                    tag = "size-full",
                    ZIndex = 4,
                    onActivated = a1.onCloseOverlay,
                    stateLayer = {affordance = StateLayerAffordance.None},
                    selection = {Selectable = false},
                }
            )
    else
        if view.overlay ~= "Menu" then
            nil
        else
            React.createElement(
                AdMenu.Backdrop,
                {testId = "interstitial-ad-player--menu-backdrop", onClose = a1.onCloseOverlay}
            )
    local v9 = createElement(View, v1, v7)
    local videoSize = a1.videoSize
    v1 = false

    if videoSize ~= nil then
        v1 = false

        if u120.X <= videoSize.X then
            v1 = u120.Y <= videoSize.Y
        end
    end

    local createElement_15 = React.createElement
    local v10 = {tag = "size-full", onAbsoluteSizeChanged = a1.onScreenSize}
    v8 = {}
    local createElement_16 = React.createElement
    local v11 = {tag = "size-full", backgroundStyle = u121}
    local v12 = {
        VideoBounds = React.createElement(
            View,
            {
                tag = "position-center-center anchor-center-center size-full",
                aspectRatio = {
                    AspectRatio = a1.videoAspect,
                    AspectType = Enum.AspectType.FitWithinMaxSize,
                },
                onAbsoluteSizeChanged = a1.onVideoSize,
            },
            {
                Video = React.createElement(
                    video.Component,
                    {
                        loadImmediately = true,
                        preservePlaybackPosition = true,
                        showVideoWhenPaused = true,
                        looped = false,
                        video = video.content,
                        shouldStartPlayback = video.shouldPlay,
                        muted = video.muted,
                        internalVideoUsage = u132,
                        videoPlaybackStateRef = video.playbackStateRef,
                        Size = UDim2.fromScale(1, 1),
                        ScaleType = Enum.ScaleType.Fit,
                        onLoadingStateChanged = video.onLoadingStateChanged,
                        onVideoEnded = video.onVideoEnded,
                        onAspectRatioChanged = video.onAspectRatioChanged,
                    }
                ),
            }
        ),
    }
    local createElement_19 = React.createElement
    local v13 = {tag = "position-center-center anchor-center-center", ZIndex = 2}
    local v14 = if not v1 then
        UDim2.fromScale(1, 1)
    else
        if not videoSize then
            UDim2.fromScale(1, 1)
        else
            UDim2.fromOffset(videoSize.X, videoSize.Y)
    v13.Size = v14
    v14 = {Controls = v9}
    v12.Controls = createElement_19(View, v13, v14)
    v8.Screen = createElement_16(View, v11, v12)

    if not FFlagLuaAppInterstitialAdEndCard or not view.showsEndCard then
        v3 = nil
    else
        local createElement_20 = React.createElement
        v11 = {tag = "position-center-center anchor-center-center", ZIndex = 3}
        v12 = if not v1 then
            UDim2.fromScale(1, 1)
        else
            if not videoSize then
                UDim2.fromScale(1, 1)
            else
                UDim2.fromOffset(videoSize.X, videoSize.Y)
        v11.Size = v12
        v12 = {}
        local createElement_21 = React.createElement
        v13 = {
            advertiserName = a1.advertiserName,
            title = a1.endCardTitle,
            displayUrl = a1.displayUrl,
            advertiserLogo = a1.advertiserLogo,
            image = a1.endCardImage,
            onImage = a1.onEndCardImage,
            ctaButtonType = a1.ctaButtonType,
            hasClickThrough = view.hasClickThrough,
        }
        v13.universeId = if not FFlagLuaAppInterstitialAdPlayerR1 then a1.universeId else nil
        v13.gameName = if not FFlagLuaAppInterstitialAdPlayerR1 then a1.gameName else nil
        v13.secondsLeft = if not FFlagLuaAppInterstitialAdPlayerR1 then view.endCardSecondsLeft else nil
        v13.time = a1.endCardTime
        v13.onBuy = a1.onClickOut
        v13.onPlay = a1.onEndCardPlay
        v13.onBack = a1.onBack
        v13.isMenuOpen = if not FFlagLuaAppInterstitialAdPlayerR1 then nil else view.overlay == "Menu"

        if not FFlagLuaAppInterstitialAdPlayerR1 then
            v14 = nil
        else
            v14 = false

            if view.overlay ~= nil then
                v14 = view.overlay ~= "Browser"
            end
        end

        v13.isCovered = v14
        v13.onToggleMenu = if not FFlagLuaAppInterstitialAdPlayerR1 then nil else a1.onToggleMenu
        v13.onOpenOverlay = if not FFlagLuaAppInterstitialAdPlayerR1 then nil else a1.onOpenOverlay
        v13.onCloseOverlay = if not FFlagLuaAppInterstitialAdPlayerR1 then nil else a1.onCloseOverlay
        v13.onGoAdFree = if not FFlagLuaAppInterstitialAdPlayerR1 then
            nil
        else
            if not FFlagLuaAppInterstitialAdPlusUpsell then
                nil
            else
                if not view.offersPlusUpsell then
                    nil
                else
                    if not v6 then
                        nil
                    else
                        if not a1.onOpenPlusUpsell then
                            nil
                        else
                            function() -- Line: 585; upvalues: a1 (val)
                                a1.onOpenPlusUpsell("end_card")
                            end
        v12.Card = createElement_21(EndCard, v13)
        v3 = createElement_20(View, v11, v12)
    end

    v8.EndCard = v3
    v8.WhyThisAd = if view.overlay ~= "WhyThisAd" then
        nil
    else
        React.createElement(
            WhyThisAdDialog,
            {
                advertiserName = a1.advertiserName,
                payerName = a1.payerName,
                learnMoreUrl = a1.learnMoreUrl,
                onLearnMore = a1.onOpenExternally,
                onClose = a1.onCloseOverlay,
            }
        )
    v8.ReportAd = if view.overlay ~= "ReportAd" then
        nil
    else
        React.createElement(
            ReportAdErrorBoundary,
            {onError = a1.onCloseOverlay},
            {
                Root = React.createElement(
                    ReportAdFocusRoot,
                    nil,
                    {
                        Dialog = React.createElement(
                            ReportAdDialog,
                            {
                                illegalContentReportingUrl = a1.illegalContentReportingUrl,
                                reportAbuse = a1.reportAbuse,
                                reportAnalytics = if not FFlagLuaAppStudioPrerollAdSimulation then nil else a1.reportAnalytics,
                                onOpenExternally = a1.onOpenExternally,
                                onClose = a1.onCloseOverlay,
                            }
                        ),
                    }
                ),
            }
        )
    v8.EnterFade = React.createElement(
        View,
        {
            tag = "size-full",
            ZIndex = 10,
            backgroundStyle = a1.enterFade:map(function(a1) -- Line: 618; upvalues: u121 (upval); types: a1: number
                return {Color3 = u121.Color3, Transparency = 1 - a1}
            end),
        }
    )

    return createElement_15(View, v10, v8)
end