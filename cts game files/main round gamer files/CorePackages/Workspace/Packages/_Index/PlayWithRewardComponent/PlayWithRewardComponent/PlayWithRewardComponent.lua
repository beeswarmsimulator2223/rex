-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardComponent.PlayWithRewardComponent.PlayWithRewardComponent
-- Decompile time: 18.59 ms

local AdService = game:GetService("AdService")
local Players = game:GetService("Players")
local PlayWithRewardComponent_2 = script:FindFirstAncestor("PlayWithRewardComponent")
local PlayWithRewardBlackoutCurtain = require(PlayWithRewardComponent_2.PlayWithRewardBlackoutCurtain)
local PlayWithRewardCoachmark = require(PlayWithRewardComponent_2.PlayWithRewardCoachmark)
local PlayWithRewardTelemetry = require(PlayWithRewardComponent_2.PlayWithRewardTelemetry)
local shouldRenderPlayWithRewardBanner = require(PlayWithRewardComponent_2.shouldRenderPlayWithRewardBanner)
local Parent = PlayWithRewardComponent_2.Parent
local PlayWithRewardState = require(Parent.PlayWithRewardState)
local Foundation = require(Parent.Foundation)
local GamePlayButton = require(Parent.GamePlayButton)
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppUpdate = require(Parent.RobloxAppUpdate)
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)
local SetPlayWithRewardState = PlayWithRewardState.SetPlayWithRewardState
local Button = Foundation.Button
local Enums = Foundation.Enums
local Icon = Foundation.Icon
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local PlayButtonReferralSource = GamePlayButton.PlayButtonReferralSource
local usePlayButtonLaunchGame = GamePlayButton.usePlayButtonLaunchGame
local RoactAnalytics = RoactServiceTags.RoactAnalytics
local AppUpdateService = RoactServiceTags.AppUpdateService
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRoactService = RobloxAppHooks.useRoactService
local HandleUpdate = RobloxAppUpdate.HandleUpdate
local EngineFeature = game:GetEngineFeature("CanPerformBinaryUpdateEnabled")
local FIntPlayWithRewardFallbackBannerProductImageAssetId = SharedFlags.FIntPlayWithRewardFallbackBannerProductImageAssetId
local u85 = game:DefineFastInt("LuaAppPlayWithRewardMobileEdpLayoutOrder", 120)
local FFlagEnablePlayWithRewardNonPeekviewEdp = SharedFlags.FFlagEnablePlayWithRewardNonPeekviewEdp
local FFlagSduiPlayWithReward = SharedFlags.FFlagSduiPlayWithReward
local FFlagLuaAppEnableContainedRewardUi = PlayWithRewardState.FFlagLuaAppEnableContainedRewardUi

function PlayWithRewardComponent(a1)
    -- Line: 65
    -- upvalues: useTokens (val), useRoactService (val), RoactAnalytics (val), AppUpdateService (val), useDispatch (val)
    -- upvalues: Players (val), React (val), FFlagEnablePlayWithRewardNonPeekviewEdp (val)
    -- upvalues: shouldRenderPlayWithRewardBanner (val), usePlayButtonLaunchGame (val), PlayButtonReferralSource (val)
    -- upvalues: PlayWithRewardTelemetry (val), PlayWithRewardBlackoutCurtain (val), SetPlayWithRewardState (val)
    -- upvalues: AdService (val), FIntPlayWithRewardFallbackBannerProductImageAssetId (val), HandleUpdate (val)
    -- upvalues: EngineFeature (val), FFlagLuaAppEnableContainedRewardUi (val), FFlagSduiPlayWithReward (val), u85 (val)
    -- upvalues: Skeleton (val), Icon (val), Enums (val), Image (val), View (val), Text (val), Button (val)
    -- upvalues: PlayWithRewardCoachmark (val)
    -- types: a1: table
    local productId, u86, v1, variantId
    local v2 = useTokens()
    local u5 = useRoactService(RoactAnalytics)
    local u8 = useRoactService(AppUpdateService)
    local u10 = useDispatch()
    local LocalPlayer = Players.LocalPlayer
    local v3 = React.useRef(nil)
    local u20 = React.useRef(false)
    local playWithRewardAdData = a1.playWithRewardAdData

    if not playWithRewardAdData then
        productId = ""
    else
        productId = playWithRewardAdData.productId

        if not productId then
            productId = ""
        end
    end

    if not playWithRewardAdData or not playWithRewardAdData.experimentVariantData then
        variantId = ""
    else
        variantId = playWithRewardAdData.experimentVariantData.variantId

        if not variantId then
            variantId = ""
        end
    end

    local isAdDataExpected = false

    if a1.flowId ~= "" then
        isAdDataExpected = a1.isAdDataExpected
    end

    if not FFlagEnablePlayWithRewardNonPeekviewEdp then
        local v4 = false

        if LocalPlayer ~= nil then
            v4 = false

            if a1.flowId ~= "" then
                v4 = false

                if a1.fetchedUniverseId ~= nil then
                    v4 = false

                    if a1.fetchedUniverseId == a1.universeId then
                        v4 = false

                        if playWithRewardAdData ~= nil then
                            v4 = false

                            if playWithRewardAdData.adAvailabilityResult
                                == Enum.AdAvailabilityResult.IsAvailable then
                                v4 = false

                                if playWithRewardAdData.experimentVariantData ~= nil then
                                    if playWithRewardAdData.experimentVariantData.titleText ~= "" then
                                        v4 = (tonumber(productId) or 0) ~= 0
                                    else
                                        v4 = false

                                        if playWithRewardAdData.experimentVariantData.subtitleText ~= "" then
                                            v4 = (tonumber(productId) or 0) ~= 0
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        u86 = v4
    else
        u86 = shouldRenderPlayWithRewardBanner(a1.universeId, a1.flowId, a1.fetchedUniverseId, a1.playWithRewardAdData)
    end

    local u103 = usePlayButtonLaunchGame(a1.universeId, a1.placeIdOverride or a1.placeId, a1.placeId, PlayButtonReferralSource.PlayWithReward, "PlayWithRewardGameDetails", "PlayWithRewardButton", a1.experienceJoinData)
    local useEffect = React.useEffect
    local v5 = {u86, a1.flowId, a1.universeId, productId, variantId}

    useEffect(
        function()
            -- Line: 115
            -- upvalues: u86 (ref), u20 (val), PlayWithRewardTelemetry (upval), a1 (val), productId (val)
            -- upvalues: variantId (val)
            if u86 then
                u20.current = true
                PlayWithRewardTelemetry.logPlayWithRewardBannerShown(a1.flowId, a1.universeId, "startShow", productId, variantId)
            end

            return function()
                -- Line: 127
                -- upvalues: u20 (upval), PlayWithRewardTelemetry (upval), a1 (upval), productId (upval)
                -- upvalues: variantId (upval)
                if u20.current then
                    u20.current = false
                    PlayWithRewardTelemetry.logPlayWithRewardBannerShown(a1.flowId, a1.universeId, "endShow", productId, variantId)
                end
            end
        end,
        v5
    )

    local productName = if not playWithRewardAdData then "" else playWithRewardAdData.productName
    local productImageAssetId = if not playWithRewardAdData then
        ""
    else
        playWithRewardAdData.productImageAssetId
    local u145 = productImageAssetId == ""
    local useCallback = React.useCallback
    local v6 = {
        a1.flowId,
        a1.universeId,
        u10,
        u8,
        u5,
        u103,
        productImageAssetId,
        productName,
        u145,
        productId,
    }
    local v7 = useCallback(
        function()
            -- Line: 146
            -- upvalues: PlayWithRewardTelemetry (upval), a1 (val), productId (val)
            -- upvalues: PlayWithRewardBlackoutCurtain (upval), u10 (val), SetPlayWithRewardState (upval)
            -- upvalues: AdService (upval), productName (val), u145 (val)
            -- upvalues: FIntPlayWithRewardFallbackBannerProductImageAssetId (upval), productImageAssetId (val)
            -- upvalues: u103 (val), HandleUpdate (upval), u8 (val), EngineFeature (upval), u5 (val)
            HandleUpdate(
                u10,
                u8,
                EngineFeature,
                u5,
                "PlayWithRewardGameDetails",
                function()
                    -- Line: 147
                    -- upvalues: PlayWithRewardTelemetry (upval), a1 (upval), productId (upval)
                    -- upvalues: PlayWithRewardBlackoutCurtain (upval), u10 (upval), SetPlayWithRewardState (upval)
                    -- upvalues: AdService (upval), productName (upval), u145 (upval)
                    -- upvalues: FIntPlayWithRewardFallbackBannerProductImageAssetId (upval)
                    -- upvalues: productImageAssetId (upval), u103 (upval)
                    PlayWithRewardTelemetry.logPlayWithRewardBlackoutCurtainAction(a1.flowId, a1.universeId, "shown", productId)
                    PlayWithRewardBlackoutCurtain.show()
                    PlayWithRewardTelemetry.logPlayWithRewardButtonClicked(a1.flowId, a1.universeId, productId)

                    local success, err = pcall(function()
                        -- Line: 158
                        -- upvalues: u10 (upval), SetPlayWithRewardState (upval), a1 (upval)
                        -- upvalues: PlayWithRewardTelemetry (upval), productId (upval), AdService (upval)
                        u10(SetPlayWithRewardState(a1.flowId, a1.universeId, false, nil))
                        PlayWithRewardTelemetry.logPlayWithRewardAdPlaybackAttempted(a1.flowId, a1.universeId, productId)

                        return AdService:ShowRewardedVideoAdAtClientAsync(a1.universeId)
                    end)
                    pcall(function()
                        -- Line: 168
                        -- upvalues: PlayWithRewardTelemetry (upval), a1 (upval), err (val), productId (upval)
                        -- upvalues: AdService (upval), success (val), productName (upval), u145 (upval)
                        -- upvalues: FIntPlayWithRewardFallbackBannerProductImageAssetId (upval)
                        -- upvalues: productImageAssetId (upval)
                        PlayWithRewardTelemetry.logPlayWithRewardAdPlaybackStopped(a1.flowId, a1.universeId, tostring(err), productId)

                        local v1 = AdService
                        local v2 = success and err ~= nil
                        local v3 = err == Enum.ShowAdResult.ShowCompleted
                        local v4 = not u145 and tonumber(productImageAssetId)
                            or FIntPlayWithRewardFallbackBannerProductImageAssetId

                        v1:SubmitAdNotification(tonumber(a1.universeId) or 0, v2, v3, productName, v4)
                    end)

                    PlayWithRewardTelemetry.logPlayWithRewardBlackoutCurtainAction(a1.flowId, a1.universeId, "hidden", productId)
                    PlayWithRewardBlackoutCurtain.hide()

                    if u103 then
                        PlayWithRewardTelemetry.logPlayWithRewardGameJoinInitiated(a1.flowId, a1.universeId, productId)
                        u103(nil)
                    end
                end
            )
        end,
        v6
    )
    local v8 = nil
    local XLarge = nil
    local XLarge_2 = nil
    local XLarge_3 = nil
    local v9 = nil
    local v10 = nil
    local v11 = nil
    local v12 = nil
    local v13 = nil
    local v14 = nil
    local Size_1200 = nil
    local v15 = nil
    local v16 = if not FFlagLuaAppEnableContainedRewardUi then
        nil
    else
        if not a1.useLargerStyles then 76 else 108

    if not FFlagLuaAppEnableContainedRewardUi then
        local XLarge_4

        if not a1.useLargerStyles then
            v8 = 66
            XLarge = v2.Padding.Medium
            XLarge_2 = v2.Padding.Small
            XLarge_3 = v2.Padding.Medium
            XLarge_4 = v2.Gap.Medium
            v9 = "padding-top-medium"
            v10 = "text-title-medium"
            v11 = "text-body-small"
            v12 = ""
            v13 = false
            v14 = "size-800-1000"
            Size_1200 = v2.Size.Size_1000
        else
            v8 = 98
            XLarge = v2.Padding.XLarge
            XLarge_2 = v2.Padding.XLarge
            XLarge_3 = v2.Padding.XLarge
            XLarge_4 = v2.Gap.XLarge
            v9 = "padding-top-large"
            v10 = "text-heading-small"
            v11 = "text-body-medium"
            v12 = "gap-xxsmall"
            v13 = true
            v14 = "size-1000-1200"
            Size_1200 = v2.Size.Size_1200
        end

        v15 = XLarge_2 + v8 + XLarge_4
    end

    local layoutOrder = FFlagSduiPlayWithReward and a1.layoutOrder or u85

    if isAdDataExpected then
        return (React.createElement(
            Skeleton,
            {
                tag = if not FFlagLuaAppEnableContainedRewardUi then v9 else nil,
                Size = UDim2.new(1, 0, 0, if not FFlagLuaAppEnableContainedRewardUi then Size_1200 + XLarge * 2 + XLarge_3 else v16),
                LayoutOrder = layoutOrder,
            }
        ))
    end

    if not u86 then
        return nil
    end

    local titleText = playWithRewardAdData.experimentVariantData.titleText
    local subtitleText = playWithRewardAdData.experimentVariantData.subtitleText
    local buttonText = playWithRewardAdData.experimentVariantData.buttonText
    local coachmarkTitleText = playWithRewardAdData.experimentVariantData.coachmarkTitleText
    local coachmarkSubtitleText = playWithRewardAdData.experimentVariantData.coachmarkSubtitleText
    local showButton = playWithRewardAdData.experimentVariantData.showButton
    local keepRewardContained = FFlagLuaAppEnableContainedRewardUi
        and playWithRewardAdData.experimentVariantData.keepRewardContained
    local UserId = if not LocalPlayer then 0 else LocalPlayer.UserId
    local v17 = false

    if coachmarkTitleText ~= "" then
        v17 = coachmarkSubtitleText ~= ""
    end

    if FFlagLuaAppEnableContainedRewardUi then
        local XLarge_5

        if not a1.useLargerStyles then
            v8 = if not keepRewardContained then 66 else 60
            XLarge = if not keepRewardContained then
                v2.Padding.Medium
            else
                v2.Padding.Small
            XLarge_2 = v2.Padding.Small
            XLarge_3 = v2.Padding.Medium
            XLarge_5 = v2.Gap.Medium
            v9 = "padding-top-medium"
            v10 = "text-title-medium"
            v11 = "text-body-small"
            v12 = ""
            v13 = false
            v14 = "size-800-1000"
        else
            v8 = if not keepRewardContained then 98 else 76
            XLarge = if not keepRewardContained then
                v2.Padding.XLarge
            else
                v2.Padding.Large
            XLarge_2 = v2.Padding.XLarge
            XLarge_3 = v2.Padding.XLarge
            XLarge_5 = v2.Gap.XLarge
            v9 = "padding-top-large"
            v10 = if not keepRewardContained then "text-heading-small" else "text-title-large"
            v11 = "text-body-medium"
            v12 = "gap-xxsmall"
            v13 = true
            v14 = "size-1000-1200"
        end

        v15 = XLarge_2 + v8 + XLarge_5
    end

    local v18 = if not u145 then
        React.createElement(
            Image,
            {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Size = UDim2.fromOffset(v8, v8),
                Position = if not keepRewardContained then UDim2.fromOffset(XLarge_2, -XLarge_3) else nil,
                Image = "rbxassetid://" .. productImageAssetId,
            }
        )
    else
        React.createElement(
            Icon,
            {
                ZIndex = 2,
                name = Enums.IconName.GiftBox,
                size = v8,
                Position = if not keepRewardContained then UDim2.fromOffset(XLarge_2, -XLarge_3) else nil,
            }
        )
    local createElement_4 = React.createElement
    local v19 = {
        tag = if not keepRewardContained then ("size-full-0 auto-y %*"):format(v9) else "size-full-0 auto-y",
        LayoutOrder = layoutOrder,
    }
    local v20 = {}
    local createElement_5 = React.createElement
    local v21 = {ProductImage = if not keepRewardContained then v18 else nil}
    local createElement_6 = React.createElement
    local v22 = {
        tag = "row align-y-center gap-medium size-full-0 auto-y",
        padding = if not keepRewardContained then
            {
                left = UDim.new(0, v15),
                top = UDim.new(0, XLarge),
                right = UDim.new(0, XLarge),
                bottom = UDim.new(0, XLarge),
            }
        else
            XLarge,
    }
    local v23 = {ContainedProductImage = if not keepRewardContained then nil else v18}
    local createElement_7 = React.createElement
    local v24 = {LayoutOrder = 1, tag = ("col fill auto-y %*"):format(v12)}
    local v25 = {
        RewardTitle = if titleText == "" then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = ("auto-xy text-wrap text-align-x-left content-emphasis %*"):format(v10),
                    Text = titleText,
                }
            ),
        RewardDescription = if subtitleText == "" then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = ("auto-xy text-wrap text-align-x-left content-emphasis %*"):format(v11),
                    Text = subtitleText,
                }
            ),
    }
    v23.TextContainer = createElement_7(View, v24, v25)

    if not showButton then
        local createElement_11 = React.createElement
        v24 = {LayoutOrder = 2, tag = ("align-x-center align-y-center %*"):format(v14)}
        v25 = {}
        local createElement_12 = React.createElement
        local v26 = {
            name = Enums.IconName.ChevronLargeRight,
            style = v2.Color.Content.Emphasis,
        }
        local Large_2 = if not v13 then Enums.IconSize.Medium else Enums.IconSize.Large
        v26.size = Large_2
        v25.Icon = createElement_12(Icon, v26)
        v1 = createElement_11(View, v24, v25)
    else
        local createElement_10 = React.createElement
        v24 = {
            LayoutOrder = 2,
            text = buttonText,
            onActivated = v7,
            variant = Enums.ButtonVariant.SoftEmphasis,
        }
        local Large = if not v13 then Enums.InputSize.Medium else Enums.InputSize.Large
        v24.size = Large
        v1 = createElement_10(Button, v24)
    end

    v23.ClickableIndicator = v1
    v21.ContentView = createElement_6(View, v22, v23)
    v20.Banner = createElement_5(
        View,
        {
            tag = "size-full-0 auto-y radius-medium no-clip bg-shift-300",
            onActivated = if not showButton then v7 else nil,
            ref = v3,
        },
        v21
    )
    v20.PlayWithRewardCoachmark = if not v17 then
        nil
    else
        React.createElement(
            PlayWithRewardCoachmark,
            {
                anchorRef = v3,
                flowId = a1.flowId,
                localUserId = UserId,
                productId = productId,
                title = coachmarkTitleText,
                text = coachmarkSubtitleText,
                universeId = a1.universeId,
            }
        )

    return (createElement_4(View, v19, v20))
end

return PlayWithRewardComponent