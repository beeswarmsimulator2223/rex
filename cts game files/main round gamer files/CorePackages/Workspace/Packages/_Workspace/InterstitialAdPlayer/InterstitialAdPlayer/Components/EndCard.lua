-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Components.EndCard
-- Decompile time: 29.54 ms

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local TweenService = game:GetService("TweenService")
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local AdMenu = require(InterstitialAdPlayer.Components.AdMenu)
local OverMediaControls = require(InterstitialAdPlayer.Components.OverMediaControls)

require(InterstitialAdPlayer.types)

local FFlagLuaAppInterstitialAdCreativeFields = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdCreativeFields)
local FFlagLuaAppInterstitialAdEndCardImage = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCardImage)
local FFlagLuaAppInterstitialAdPlayerR1 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppInterstitialAdPlusUpsell = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local Badge = Foundation.Badge
local Button = Foundation.Button
local Icon = Foundation.Icon
local Image = Foundation.Image
local Text = Foundation.Text
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeVariant = Foundation.Enums.BadgeVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconSize = Foundation.Enums.IconSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local InputSize = Foundation.Enums.InputSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization

local function fadeIn(a1, a2, a3) -- Line: 105; upvalues: TweenService (val); types: a2: boolean, a3: number
    local v1 = a1:map(function(a1)
        -- Line: 106
        -- upvalues: a2 (val), a3 (val), TweenService (upval)
        -- types: a1: number
        if a2 then
            return 1
        end

        local v1 = math.clamp((a1 - a3) / 0.4, 0, 1)

        return TweenService:GetValue(v1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    end)
    return {
        GroupTransparency = v1:map(function(a1) -- Line: 114; types: a1: number
            return 1 - a1
        end),
        Visible = v1:map(function(a1) -- Line: 117; types: a1: number
            return a1 > 0
        end),
    }
end

local function BackgroundImage(a1)
    -- Line: 128
    -- upvalues: useTokens (val), React (val), Image (val), View (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u7 = React.useState(false)
    local u11 = React.useRef(false)
    local useEffect = React.useEffect
    local v3 = {a1.onEvent}

    useEffect(
        function() -- Line: 136; upvalues: u11 (val), a1 (val)
            if not u11.current and a1.onEvent then
                u11.current = true
                a1.onEvent("shown")
            end
        end,
        v3
    )

    local u21 = React.useRef(false)

    if v2 then
        return nil
    end

    return React.createElement(
        Image,
        {
            testId = "interstitial-ad-player--end-card-image",
            tag = "size-full",
            ZIndex = 0,
            Image = a1.image,
            ScaleType = Enum.ScaleType.Fit,
            onLoaded = function(a1_2) -- Line: 153; upvalues: u21 (val), a1 (val), u7 (val)
                local v1 = a1_2 == Enum.AssetFetchStatus.Success

                if not u21.current and a1.onEvent then
                    u21.current = true
                    a1.onEvent(if not v1 then "failed" else "loaded")
                end

                if not v1 then
                    u7(true)
                end
            end,
        },
        {
            Tint = React.createElement(
                View,
                {
                    tag = "size-full",
                    backgroundStyle = {
                        Transparency = 0.25,
                        Color3 = v1.Color.Common.Backdrop.Color3,
                    },
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 171
    -- upvalues: useTokens (val), useLocalization (val), FFlagLuaAppInterstitialAdPlayerR1 (val)
    -- upvalues: OverMediaControls (val), FFlagLuaAppInterstitialAdPlusUpsell (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), usePreferences (val), fadeIn (val), React (val)
    -- upvalues: FFlagLuaAppInterstitialAdCreativeFields (val), View (val), Text (val)
    -- upvalues: FFlagLuaAppInterstitialAdEndCardImage (val), BackgroundImage (val), Image (val), Button (val)
    -- upvalues: ButtonVariant (val), InputSize (val), AdMenu (val), PopoverSide (val), PopoverAlign (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR5 (val), Icon (val), IconSize (val), Badge (val), BadgeVariant (val)
    -- upvalues: BadgeShape (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local v4 = {
        Ad = "Feature.NativeAds.Label.Ad",
        Play = if not FFlagLuaAppInterstitialAdPlayerR1 then "Feature.ExperienceDetails.PlayButtonText.Play" else nil,
        Cta = OverMediaControls.ctaLabelKey(a1.ctaButtonType),
    }
    v4.SkipAd = if not FFlagLuaAppInterstitialAdPlayerR1 then nil else "CoreScripts.Ads.Label.SkipAd"
    v4.GoAdFree = if not FFlagLuaAppInterstitialAdPlayerR1 then
        nil
    else
        if not FFlagLuaAppInterstitialAdPlusUpsell then nil else "CoreScripts.Ads.Action.GoAdFree"
    v4.AutoJoin = if FFlagLuaAppInterstitialAdPlayerR1 or not a1.secondsLeft then
        nil
    else
        {"CoreScripts.Ads.Label.InterstitialEndCardAutoJoin", RBX_NUMBER = a1.secondsLeft}
    local v5 = useLocalization(v4)
    v4 = useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        isFocusable = if not FFlagLuaAppInterstitialAdPlayerR1 then nil else a1.isCovered ~= true,
    })
    local reducedMotion = usePreferences().reducedMotion
    local v6 = fadeIn(a1.time, reducedMotion, 0)
    local v7 = if not FFlagLuaAppInterstitialAdPlayerR1 then
        fadeIn(a1.time, reducedMotion, 0.4)
    else
        nil
    local v8, u85 = React.useState(false)
    local v9 = false

    if a1.advertiserLogo ~= nil then
        v9 = false

        if a1.advertiserLogo ~= "" then
            v9 = not v8
        end
    end

    local AutoJoin = if FFlagLuaAppInterstitialAdPlayerR1 then
        nil
    else
        if not a1.secondsLeft then nil else v5.AutoJoin
    local onGoAdFree = if not FFlagLuaAppInterstitialAdPlusUpsell then nil else a1.onGoAdFree

    if not FFlagLuaAppInterstitialAdCreativeFields then
        v1 = nil
    elseif a1.title ~= nil then
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 2,
                testId = "interstitial-ad-player--end-card-heading",
                tag = "col align-x-center size-full-0 auto-y",
            },
            {
                Title = if not a1.title then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-heading-small text-truncate-end text-align-x-center content-emphasis",
                            Text = a1.title,
                        }
                    ),
                DisplayUrl = if not a1.displayUrl then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-truncate-end text-align-x-center content-default",
                            Text = a1.displayUrl,
                        }
                    ),
            }
        )
    elseif a1.displayUrl == nil then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 2,
                testId = "interstitial-ad-player--end-card-heading",
                tag = "col align-x-center size-full-0 auto-y",
            },
            {
                Title = if not a1.title then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-heading-small text-truncate-end text-align-x-center content-emphasis",
                            Text = a1.title,
                        }
                    ),
                DisplayUrl = if not a1.displayUrl then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-truncate-end text-align-x-center content-default",
                            Text = a1.displayUrl,
                        }
                    ),
            }
        )
    end

    local createElement_4 = React.createElement
    local v10 = {
        testId = "interstitial-ad-player--end-card",
        tag = "size-full",
        ZIndex = 3,
        backgroundStyle = {Transparency = 0.25, Color3 = v3.Color.Common.Backdrop.Color3},
        ref = v4,
    }
    local v11 = {
        Image = if not FFlagLuaAppInterstitialAdEndCardImage or a1.image == nil or a1.image == "" then
            nil
        else
            React.createElement(
                BackgroundImage,
                {image = a1.image, onEvent = a1.onImage}
            ),
        Back = React.createElement(
            View,
            {tag = "position-top-left anchor-top-left auto-xy padding-xlarge", ZIndex = 2},
            {
                Back = React.createElement(
                    OverMediaControls.BackButton,
                    {onActivated = a1.onBack}
                ),
            }
        ),
    }
    local createElement_8 = React.createElement
    local v12 = {
        tag = "position-center-center anchor-center-center auto-xy",
        GroupTransparency = v6.GroupTransparency,
        Visible = v6.Visible,
    }
    local v13 = {}
    local createElement_9 = React.createElement
    local v14 = {
        testId = "interstitial-ad-player--end-card-ad",
        tag = "col align-x-center gap-xlarge auto-y",
        Size = UDim2.fromOffset(288, 0),
    }
    local v15 = {
        Logo = if not v9 then
            nil
        else
            React.createElement(
                Image,
                {
                    LayoutOrder = 1,
                    tag = "radius-medium",
                    Size = UDim2.fromOffset(56, 56),
                    Image = a1.advertiserLogo,
                    ScaleType = Enum.ScaleType.Fit,
                    onLoaded = function(a1) -- Line: 263; upvalues: u85 (val)
                        if a1 ~= Enum.AssetFetchStatus.Success then
                            u85(true)
                        end
                    end,
                }
            ),
        Name = if not FFlagLuaAppInterstitialAdCreativeFields then
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-heading-small text-truncate-end text-align-x-center content-emphasis",
                    Text = a1.advertiserName,
                }
            )
        else
            v1,
        Cta = if not a1.hasClickThrough then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 3,
                    text = v5.Cta,
                    variant = ButtonVariant.Standard,
                    size = InputSize.Medium,
                    onActivated = a1.onBuy,
                }
            ),
    }
    v13.Column = createElement_9(View, v14, v15)
    v11.Center = createElement_8(View, v12, v13)

    if not FFlagLuaAppInterstitialAdPlayerR1 then
        local createElement_19 = React.createElement
        v12 = {
            tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y",
            GroupTransparency = v7.GroupTransparency,
            Visible = v7.Visible,
        }
        v13 = {}
        local createElement_20 = React.createElement
        v14 = {
            testId = "interstitial-ad-player--end-card-game",
            tag = "size-full-0 auto-y",
            backgroundStyle = v3.Color.Surface.Surface_0,
        }
        v14.padding = {
            top = UDim.new(0, 48),
            bottom = UDim.new(0, v3.Padding.XLarge),
            left = UDim.new(0, v3.Padding.XLarge),
            right = UDim.new(0, v3.Padding.XLarge),
        }
        v14.layout = {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, v3.Gap.XLarge),
        }
        v15 = {
            Scrim = React.createElement(
                "UIGradient",
                {Rotation = 90, Transparency = NumberSequence.new(1, 0.2)}
            ),
        }
        v15.Ad = React.createElement(
            View,
            {LayoutOrder = 1, tag = "row size-full-0 auto-y"},
            {
                Badge = React.createElement(
                    Badge,
                    {
                        text = v5.Ad,
                        variant = BadgeVariant.Standard,
                        shape = BadgeShape.Box,
                    }
                ),
            }
        )
        local createElement_24 = React.createElement
        local v16 = {
            Icon = React.createElement(
                Image,
                {
                    LayoutOrder = 1,
                    tag = "radius-medium bg-surface-200",
                    Size = UDim2.fromOffset(48, 48),
                    Image = string.format("rbxthumb://type=GameIcon&id=%d&w=150&h=150", a1.universeId),
                }
            ),
        }
        local createElement_26 = React.createElement
        local v17 = {
            Name = if not a1.gameName or a1.gameName == "" then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-title-medium text-truncate-end text-align-x-left content-emphasis",
                        Text = a1.gameName,
                    }
                ),
        }
        v17.AutoJoin = if not AutoJoin then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    testId = "interstitial-ad-player--end-card-auto-join",
                    tag = "size-full-0 auto-y text-body-medium text-truncate-end text-align-x-left content-default",
                    Text = AutoJoin,
                }
            )
        v16.Info = createElement_26(
            View,
            {LayoutOrder = 2, tag = "col grow gap-xxsmall auto-y"},
            v17
        )
        v16.Play = React.createElement(
            Button,
            {
                LayoutOrder = 3,
                text = v5.Play,
                variant = ButtonVariant.Emphasis,
                size = InputSize.Medium,
                onActivated = a1.onPlay,
            }
        )
        v15.Game = createElement_24(
            View,
            {LayoutOrder = 2, tag = "row align-y-center gap-medium size-full-0 auto-y"},
            v16
        )
        v13.Panel = createElement_20(View, v14, v15)
        v2 = createElement_19(View, v12, v13)
    else
        local createElement_13 = React.createElement
        v12 = {
            testId = "interstitial-ad-player--end-card-bottom",
            tag = "position-bottom-left anchor-bottom-left row flex-x-between align-y-center size-full-0 auto-y",
            padding = {
                bottom = UDim.new(0, v3.Padding.XLarge),
                left = UDim.new(0, v3.Padding.XLarge),
                right = UDim.new(0, v3.Padding.XLarge),
            },
        }
        v13 = {}
        local createElement_14 = React.createElement
        local Menu = AdMenu.Menu
        v14 = {
            LayoutOrder = 1,
            isOpen = a1.isMenuOpen == true,
            side = PopoverSide.Top,
            align = PopoverAlign.Start,
            onOpenOverlay = a1.onOpenOverlay,
            onClose = a1.onCloseOverlay,
        }
        v14.leadingItems = if not FFlagLuaAppInterstitialAdPlusUpsell or not onGoAdFree then
            nil
        else
            {{id = "GoAdFree", icon = "roblox-plus", text = v5.GoAdFree}}
        v14.onLeadingItemActivated = if not FFlagLuaAppInterstitialAdPlusUpsell then
            nil
        else
            if not onGoAdFree then
                nil
            else
                function(a1) -- Line: 314; upvalues: onGoAdFree (val); types: a1: string
                    if a1 == "GoAdFree" then
                        onGoAdFree()
                    end
                end
        v13.Ad = createElement_14(
            Menu,
            v14,
            {
                Badge = React.createElement(
                    View,
                    {
                        testId = "interstitial-ad-player--end-card-ad-badge",
                        tag = if not FFlagLuaAppInterstitialAdPlayerR5 then
                            "row align-y-center gap-xsmall auto-xy padding-x-small padding-y-xxsmall radius-small bg-over-media-0"
                        else
                            "row align-y-center gap-xsmall auto-xy padding-x-small padding-y-xxsmall radius-small bg-shift-200",
                        onActivated = a1.onToggleMenu,
                    },
                    {
                        Label = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "auto-xy text-label-small content-emphasis",
                                Text = v5.Ad,
                            }
                        ),
                        Info = React.createElement(
                            Icon,
                            {
                                LayoutOrder = 2,
                                name = "circle-i",
                                size = IconSize.XSmall,
                                style = v3.Color.Content.Emphasis,
                            }
                        ),
                    }
                ),
            }
        )
        v13.Skip = React.createElement(
            Button,
            {
                LayoutOrder = 2,
                testId = "interstitial-ad-player--end-card-skip",
                text = v5.SkipAd,
                variant = ButtonVariant.Emphasis,
                size = InputSize.Medium,
                onActivated = a1.onPlay,
            }
        )
        v2 = createElement_13(View, v12, v13)
    end

    v11.Bottom = v2
    v11.MenuBackdrop = if not FFlagLuaAppInterstitialAdPlayerR1 or not a1.isMenuOpen then
        nil
    else
        React.createElement(
            AdMenu.Backdrop,
            {
                testId = "interstitial-ad-player--end-card-menu-backdrop",
                onClose = a1.onCloseOverlay,
            }
        )

    return createElement_4(View, v10, v11)
end