-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Components.OverMediaControls
-- Decompile time: 16.92 ms

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local FFlagLuaAppInterstitialAdShopLearnCtas = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdShopLearnCtas)
local FFlagLuaAppInterstitialAdPlayerR1 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local Icon = Foundation.Icon
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local v1 = {}
local u46 = if not FFlagLuaAppInterstitialAdPlayerR1 then nil else 0.25
local u47 = {
    [2] = "Feature.Catalog.Action.Buy",
    [3] = "Feature.Catalog.Label.Get",
    [4] = "Feature.Subscription.Action.Subscribe",
    [5] = "CoreScripts.Ads.Action.Watch",
}

if FFlagLuaAppInterstitialAdShopLearnCtas then
    u47[6] = "Feature.Avatar.Action.Shop"
    u47[7] = "CommonUI.Features.Action.LearnMore"
end

function v1.ctaLabelKey(a1) -- Line: 51; upvalues: u47 (val); types: a1: number?
    if a1 ~= nil and u47[a1] ~= nil then
        return u47[a1]
    end

    return "CommonUI.Messages.Action.View"
end

function v1.ClickOutButton(a1)
    -- Line: 60
    -- upvalues: useTokens (val), useLocalization (val), u47 (val), FFlagLuaAppInterstitialAdPlayerR1 (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR5 (val), React (val), View (val), u46 (val), Image (val), Text (val)
    -- upvalues: Icon (val), IconSize (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local ctaButtonType = a1.ctaButtonType
    local v3 = useLocalization({
        Label = if ctaButtonType == nil then
            "CommonUI.Messages.Action.View"
        else
            if u47[ctaButtonType] == nil then "CommonUI.Messages.Action.View" else u47[ctaButtonType],
    })
    local v4 = nil
    local u28 = nil
    local logo = nil

    if not FFlagLuaAppInterstitialAdPlayerR1 or FFlagLuaAppInterstitialAdPlayerR5 then
        local v5
        v1, v5 = React.useState(false)
        v4 = v1
        u28 = v5
        logo = a1.logo
    end

    if not FFlagLuaAppInterstitialAdPlayerR5 then
        v1 = nil
    else
        v1 = false

        if logo ~= nil then
            v1 = false

            if logo ~= "" then
                v1 = not v4
            end
        end
    end

    local createElement = React.createElement
    local v6 = {
        LayoutOrder = 1,
        testId = "interstitial-ad-player--click-out",
        tag = if not FFlagLuaAppInterstitialAdPlayerR1 then
            "row align-y-center gap-small size-0-800 auto-x padding-x-small radius-medium bg-over-media-0"
        else
            if not v1 then
                "row align-y-center gap-small size-0-1000 auto-x padding-x-large radius-medium"
            else
                "row align-y-center gap-small size-0-1000 auto-x padding-left-medium padding-right-large radius-medium",
    }
    v6.backgroundStyle = if not FFlagLuaAppInterstitialAdPlayerR1 then
        nil
    else
        {Color3 = v2.Color.OverMedia.OverMedia_0.Color3, Transparency = u46}
    v6.onActivated = a1.onActivated
    local v7 = {
        Logo = if not FFlagLuaAppInterstitialAdPlayerR1 then
            if logo == nil or logo == "" or v4 then
                nil
            else
                React.createElement(
                    Image,
                    {
                        LayoutOrder = 0,
                        tag = if not FFlagLuaAppInterstitialAdPlayerR5 then
                            "size-400 radius-small clip"
                        else
                            "size-500 radius-small clip",
                        Image = logo,
                        onLoaded = function(a1) -- Line: 101; upvalues: u28 (ref)
                            if a1 ~= Enum.AssetFetchStatus.Success then
                                u28(true)
                            end
                        end,
                    }
                )
        else
            if not FFlagLuaAppInterstitialAdPlayerR5 or logo == nil or logo == "" or v4 then
                nil
            else
                React.createElement(
                    Image,
                    {
                        LayoutOrder = 0,
                        tag = if not FFlagLuaAppInterstitialAdPlayerR5 then
                            "size-400 radius-small clip"
                        else
                            "size-500 radius-small clip",
                        Image = logo,
                        onLoaded = function(a1) -- Line: 101; upvalues: u28 (ref)
                            if a1 ~= Enum.AssetFetchStatus.Success then
                                u28(true)
                            end
                        end,
                    }
                ),
        Label = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = if not FFlagLuaAppInterstitialAdPlayerR5 then
                    "auto-xy text-label-small content-emphasis"
                else
                    "auto-xy text-label-medium content-emphasis",
                Text = v3.Label,
            }
        ),
    }
    v7.Chevron = if not FFlagLuaAppInterstitialAdPlayerR1 then
        React.createElement(
            Icon,
            {
                LayoutOrder = 2,
                name = "chevron-large-right",
                size = IconSize.Small,
                style = v2.Color.Content.Emphasis,
            }
        )
    else
        nil

    return (createElement(View, v6, v7))
end

function v1.PlusUpsellChip(a1)
    -- Line: 128
    -- upvalues: useTokens (val), React (val), View (val), FFlagLuaAppInterstitialAdPlayerR1 (val), u46 (val)
    -- upvalues: Icon (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {
        testId = "interstitial-ad-player--plus-upsell-chip",
        tag = if not FFlagLuaAppInterstitialAdPlayerR1 then
            "row align-y-center gap-small size-0-800 auto-x padding-x-medium radius-circle bg-over-media-0"
        else
            "row align-y-center gap-small size-0-1000 auto-x padding-left-medium padding-right-large radius-circle",
        backgroundStyle = if not FFlagLuaAppInterstitialAdPlayerR1 then
            nil
        else
            {Color3 = v1.Color.OverMedia.OverMedia_0.Color3, Transparency = u46},
        onActivated = a1.onActivated,
    }
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {LayoutOrder = 1, name = "roblox-plus"}
    local Medium = if not FFlagLuaAppInterstitialAdPlayerR1 then IconSize.Small else IconSize.Medium
    v4.size = Medium
    v4.style = v1.Color.Content.Emphasis
    v3.Mark = createElement_2(Icon, v4)
    v3.Label = React.createElement(
        Text,
        {LayoutOrder = 2, tag = "auto-xy text-label-medium content-emphasis", Text = a1.text}
    )

    return createElement(View, v2, v3)
end

local function ignoreTap() -- Line: 154
end

function v1.SkipButton(a1)
    -- Line: 157
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR1 (val), useTokens (val), React (val), View (val)
    -- upvalues: FFlagLuaAppInterstitialAdPlayerR5 (val), u46 (val), Text (val), ignoreTap (val)
    -- upvalues: StateLayerAffordance (val)
    -- types: a1: table
    local v1 = if not FFlagLuaAppInterstitialAdPlayerR1 then nil else useTokens()
    local createElement = React.createElement
    local v2 = {LayoutOrder = if not FFlagLuaAppInterstitialAdPlayerR5 then 2 else nil}
    v2.testId = if not FFlagLuaAppInterstitialAdPlayerR1 then
        nil
    else
        if FFlagLuaAppInterstitialAdPlayerR5 then nil else "interstitial-ad-player--skip"
    v2.tag = if not FFlagLuaAppInterstitialAdPlayerR1 then
        "row align-y-center size-0-800 auto-x padding-x-medium radius-medium bg-over-media-0"
    else
        "row align-y-center size-0-1000 auto-x padding-x-large radius-medium"
    v2.backgroundStyle = if not FFlagLuaAppInterstitialAdPlayerR1 or not v1 then
        nil
    else
        {Color3 = v1.Color.OverMedia.OverMedia_0.Color3, Transparency = u46}
    v2.GroupTransparency = if not FFlagLuaAppInterstitialAdPlayerR1 then
        if not a1.isDisabled then 0 else 0.5
    else
        if FFlagLuaAppInterstitialAdPlayerR5 then if not a1.isDisabled then 0 else 0.5 else 0
    v2.onActivated = if FFlagLuaAppInterstitialAdPlayerR5 then
        nil
    else
        if not a1.isDisabled then a1.onActivated else nil
    local v3 = createElement(
        View,
        v2,
        {
            Label = React.createElement(
                Text,
                {
                    tag = if not FFlagLuaAppInterstitialAdPlayerR5 then
                        "auto-xy text-label-small content-emphasis"
                    else
                        "auto-xy text-label-medium content-emphasis",
                    Text = a1.text,
                }
            ),
        }
    )

    if not FFlagLuaAppInterstitialAdPlayerR5 then
        return v3
    end

    return React.createElement(
        View,
        {
            LayoutOrder = 2,
            testId = "interstitial-ad-player--skip",
            tag = "auto-xy radius-medium",
            onActivated = if not a1.isDisabled then a1.onActivated else ignoreTap,
            stateLayer = if not a1.isDisabled then nil else {affordance = StateLayerAffordance.None},
            selection = {Selectable = not a1.isDisabled},
        },
        {Pill = v3}
    )
end

function v1.PauseButton(a1)
    -- Line: 205
    -- upvalues: useTokens (val), usePreferences (val), React (val), View (val), u46 (val), Icon (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local reducedMotion = (usePreferences()).reducedMotion
    local createElement = React.createElement
    local v2 = {
        testId = "interstitial-ad-player--pause",
        tag = "row align-x-center align-y-center size-1200 radius-circle",
        GroupTransparency = if not a1.fade then nil else if reducedMotion then nil else a1.fade,
    }
    v2.backgroundStyle = {Color3 = v1.Color.OverMedia.OverMedia_0.Color3, Transparency = u46}

    return createElement(
        View,
        v2,
        {
            Glyph = React.createElement(
                Icon,
                {
                    name = "pause-large",
                    size = IconSize.XLarge,
                    style = v1.Color.Content.Emphasis,
                }
            ),
        }
    )
end

function v1.JoiningServer()
    -- Line: 227
    -- upvalues: useTokens (val), useLocalization (val), React (val), View (val), Text (val)
    return React.createElement(
        View,
        {
            tag = "row align-x-center padding-top-xlarge",
            Size = UDim2.new(1, 0, 0, 80),
            backgroundStyle = (useTokens()).Color.Surface.Surface_0,
        },
        {
            Scrim = React.createElement(
                "UIGradient",
                {Rotation = 90, Transparency = NumberSequence.new(0.2, 1)}
            ),
            Label = React.createElement(
                Text,
                {
                    tag = "auto-xy text-label-small content-emphasis",
                    Text = (useLocalization({JoiningServer = "InGame.ConnectionError.Joining"})).JoiningServer,
                }
            ),
        }
    )
end

function v1.BackButton(a1)
    -- Line: 248
    -- upvalues: useTokens (val), React (val), View (val), FFlagLuaAppInterstitialAdPlayerR1 (val), u46 (val)
    -- upvalues: Icon (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = if not FFlagLuaAppInterstitialAdPlayerR1 then
                "row align-x-center align-y-center size-1000 radius-circle bg-over-media-0"
            else
                "row align-x-center align-y-center size-1000 radius-circle",
            backgroundStyle = if not FFlagLuaAppInterstitialAdPlayerR1 then
                nil
            else
                {
                    Color3 = v1.Color.OverMedia.OverMedia_0.Color3,
                    Transparency = u46,
                },
            onActivated = a1.onActivated,
        },
        {
            Chevron = React.createElement(
                Icon,
                {
                    name = "chevron-large-left",
                    size = IconSize.Large,
                    style = v1.Color.Content.Emphasis,
                }
            ),
        }
    )
end

function v1.Fade(a1)
    -- Line: 268
    -- upvalues: usePreferences (val), ReactOtter (val), React (val), View (val)
    -- types: a1: table
    local reducedMotion = usePreferences().reducedMotion
    local v1, u12 = ReactOtter.useAnimatedBinding(if not a1.visible then 0 else 1)
    local useEffect = React.useEffect
    local v2 = {a1.visible, a1.ease, reducedMotion}

    useEffect(
        function() -- Line: 276; upvalues: a1 (val), reducedMotion (val), ReactOtter (upval), u12 (val)
            local v1 = if not a1.visible then 0 else 1
            u12(if not reducedMotion then ReactOtter.ease(v1, a1.ease) else ReactOtter.instant(v1))
        end,
        v2
    )

    return React.createElement(
        View,
        {
            ZIndex = 2,
            tag = a1.tag,
            GroupTransparency = v1:map(function(a1) -- Line: 286; types: a1: number
                return 1 - a1
            end),
            Visible = v1:map(function(a1) -- Line: 289; types: a1: number
                return a1 > 0
            end),
        },
        a1.children
    )
end

return v1