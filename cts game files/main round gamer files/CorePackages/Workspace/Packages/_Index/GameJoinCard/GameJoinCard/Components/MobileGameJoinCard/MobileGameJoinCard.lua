-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.MobileGameJoinCard.MobileGameJoinCard
-- Decompile time: 36.72 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UserTile_2 = require(Parent.UserTile)
local UserTile = UserTile_2.UserTile
local LayoutMode = UserTile_2.LayoutMode
local OverlayProvider = Foundation.OverlayProvider
local Sheet = Foundation.Sheet
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local GuiService = game:GetService("GuiService")
local AnalyticsConstants = require(script.Parent.Parent.Parent.Analytics.AnalyticsConstants)
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local CtaType = AnalyticsConstants.CtaType
local useJoinCardCtaLoadTime = require(script.Parent.Parent.Parent.Analytics.useJoinCardCtaLoadTime)

require(Parent.VideoUtils)

local SharedFlags = require(Parent.SharedFlags)
local FFlagMobileGameJoinCardGamepadSupport = SharedFlags.FFlagMobileGameJoinCardGamepadSupport
local FFlagGameJoinCardOptionalActions = SharedFlags.FFlagGameJoinCardOptionalActions
local FFlagGameJoinCardContent = SharedFlags.FFlagGameJoinCardContent
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local FFlagSocialPlayIarcRatingLogo = SharedFlags.FFlagSocialPlayIarcRatingLogo
local FFlagExperienceGuidelinesRatingDisplayStore_2 = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local useGetFullRatingIcon = if not FFlagSocialPlayIarcRatingLogo then
    nil
else
    if not FFlagExperienceGuidelinesRatingDisplayStore_2 then
        nil
    else
        require(Parent.SocialCommon).Hooks.useGetFullRatingIcon
local appendIarcRatingIcon = require(Parent.SocialCommon).Components.appendIarcRatingIcon

local function readMinimizedRatingIcon(a1) -- Line: 52; upvalues: useGetFullRatingIcon (val); types: a1: string?
    if useGetFullRatingIcon == nil then
        return nil, nil
    end

    return useGetFullRatingIcon(a1)
end

local useGameJoinCardGamepadNavigation = nil
local assignPrimaryFocusRef = nil

if FFlagMobileGameJoinCardGamepadSupport then
    local useGameJoinCardGamepadNavigation_2 = require(GameJoinCard.Hooks.useGameJoinCardGamepadNavigation)
    useGameJoinCardGamepadNavigation = useGameJoinCardGamepadNavigation_2.useGameJoinCardGamepadNavigation
    assignPrimaryFocusRef = useGameJoinCardGamepadNavigation_2.assignPrimaryFocusRef
end

local AgeCheckUpsellCTA = require(script.Parent.Parent.AgeCheckUpsellCTA)
local JoinCardBannerVideoContainer = require(script.Parent.JoinCardBannerVideo.JoinCardBannerVideoContainer)
local GameJoinCardTTI = require(script.Parent.Parent.Parent.Telemetry.GameJoinCardTTI)
local FFlagMobileGameJoinCardThumbnail = require(script.Parent.Parent.Parent.Flags.FFlagMobileGameJoinCardThumbnail)
local u136 = game:DefineFastFlag("MobileGameJoinCardHideUserAvatar", false)
local u142 = game:DefineFastFlag("MobileGameJoinCardShowExperienceNameOnly", false)
local FFlagMobileGameJoinCardEDPFromTitle = require(GameJoinCard.Flags.FFlagMobileGameJoinCardEDPFromTitle)
local FFlagMobileGameJoinCardTrapGamepadFocus = require(GameJoinCard.Flags.FFlagMobileGameJoinCardTrapGamepadFocus)
local u157 = if not FFlagMobileGameJoinCardTrapGamepadFocus then
    nil
else
    {
        SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
        SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
        SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
    }
local u160 = if not FFlagMobileGameJoinCardTrapGamepadFocus then nil else "mobile-game-join-card-selection"
local FFlagMobileGameJoinCardEDPFromThumbnail = require(GameJoinCard.Flags.FFlagMobileGameJoinCardEDPFromThumbnail)
local FFlagMobileGameJoinCardVideo = require(Parent.SharedFlags).FFlagMobileGameJoinCardVideo
local u179 = game:DefineFastFlag("MobileGameCardDontShowChatWith", false)
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local FFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard
local FFlagJoinabilityCTAContextCopy = require(Parent.SharedFlags).FFlagJoinabilityCTAContextCopy

require(GameJoinCard.Components.Actions.Types)

local buildJoinCardActionsComponent = require(GameJoinCard.Components.Actions.buildJoinCardActionsComponent)
local ContextCopyTextKeys = require(GameJoinCard.Components.Actions.ContextCopyTextKeys)
local UserCtaAction = (require(Parent.UserCtaCommon)).Enums.UserCtaAction

return function(a1)
    -- Line: 145
    -- upvalues: useTokens (val), FFlagSocialPlayIarcRatingLogo (val), useGetFullRatingIcon (val), React (val)
    -- upvalues: FFlagMobileGameJoinCardThumbnail (val), Foundation (val), GuiService (val)
    -- upvalues: FFlagGameJoinCardContent (val), FFlagMobileGameJoinCardGamepadSupport (val)
    -- upvalues: useGameJoinCardGamepadNavigation (ref), FFlagGameJoinCardOptionalActions (val), GameJoinCardTTI (val)
    -- upvalues: viewProfileSourceValues (val), FFlagMobileGameJoinCardEDPFromThumbnail (val), viewEDPsourceValues (val)
    -- upvalues: FFlagMobileGameJoinCardEDPFromTitle (val), FFlagJoinabilityCTARefactor (val), UserCtaAction (val)
    -- upvalues: useJoinCardCtaLoadTime (val), CtaType (val), useLocalization (val)
    -- upvalues: FFlagCoplayHistoryGameJoinCard (val), ContextCopyTextKeys (val), Skeleton (val)
    -- upvalues: assignPrimaryFocusRef (ref), buildJoinCardActionsComponent (val), Button (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), FFlagJoinabilityCTAContextCopy (val), OverlayProvider (val)
    -- upvalues: Sheet (val), View (val), u160 (val), u157 (val), u136 (val), appendIarcRatingIcon (val), Image (val)
    -- upvalues: StateLayerAffordance (val), FFlagMobileGameJoinCardVideo (val), JoinCardBannerVideoContainer (val)
    -- upvalues: u142 (val), Text (val), UserTile (val), LayoutMode (val), AgeCheckUpsellCTA (val), ButtonVariant (val)
    -- upvalues: InputSize (val), u179 (val)
    -- types: a1: table
    local u24, v1, v2, v3, v4, v5, v6
    local v7 = useTokens()
    local v8 = nil
    local v9 = nil

    if FFlagSocialPlayIarcRatingLogo then
        local v10
        local universeId = a1.universeId

        if useGetFullRatingIcon ~= nil then
            v5, v6 = useGetFullRatingIcon(universeId)
            v4 = v5
            v10 = v6
        else
            v4 = nil
            v10 = nil
        end

        v8 = v4
        v9 = v10
    end

    v4, u24 = React.useState(false)
    local v11 = nil
    local u34 = nil

    if FFlagMobileGameJoinCardThumbnail then
        v5, v6 = React.useState(false)
        v11 = v5
        u34 = v6
    end

    v5, v6 = React.useState(nil)
    local v12 = Foundation.Hooks.useOverlay()
    local v13 = if not v12 then true else v12.AbsoluteSize.Y < v12.AbsoluteSize.X
    local v14 = false

    if GuiService.ViewportDisplaySize == Enum.DisplaySize.Small then
        v14 = not v13
    end

    local v15 = not v14
    local thumbnailImageUrl = a1.thumbnailImageUrl
    local content = if not FFlagGameJoinCardContent then nil else a1.content
    local v16 = if not FFlagMobileGameJoinCardGamepadSupport then
        nil
    else
        useGameJoinCardGamepadNavigation(a1.onClose, a1.isNavigationFocused ~= false)
    local rootRef = if not v16 then nil else v16.rootRef
    local primaryButtonFocusRef = if not v16 then nil else v16.primaryButtonFocusRef
    local useCallback = React.useCallback
    local v17 = {
        content ~= nil,
        if not FFlagGameJoinCardOptionalActions then nil else a1.disableAppTelemetry,
    }
    local v18 = useCallback(
        function(a1_2)
            -- Line: 173
            -- upvalues: u24 (val), content (val), FFlagGameJoinCardOptionalActions (upval), a1 (val)
            -- upvalues: GameJoinCardTTI (upval)
            if a1_2 ~= Enum.AssetFetchStatus.Success then
                return
            end

            u24(true)

            if content ~= nil then
                return
            end

            if FFlagGameJoinCardOptionalActions and a1.disableAppTelemetry then
                return
            end

            GameJoinCardTTI.trackBannerLoaded()
        end,
        v17
    )
    local v19 = nil

    if FFlagMobileGameJoinCardThumbnail then
        v19 = React.useCallback(
            function(a1) -- Line: 189; upvalues: u34 (ref)
                if a1 == Enum.AssetFetchStatus.Success then
                    u34(true)
                end
            end,
            {}
        )
    end

    v17 = FFlagMobileGameJoinCardThumbnail

    if v17 then
        v17 = false

        if thumbnailImageUrl ~= nil then
            v17 = not v4
        end
    end

    local v20 = if content == nil then
        if not FFlagMobileGameJoinCardThumbnail then not v4 else not v4 and not v11
    else
        false
    local v21 = if content ~= nil then nil else if not v20 then v8 else nil
    local useEffect = React.useEffect
    local v22 = {
        content ~= nil,
        if not FFlagGameJoinCardOptionalActions then nil else a1.disableAppTelemetry,
    }

    useEffect(
        function()
            -- Line: 203
            -- upvalues: content (val), FFlagGameJoinCardOptionalActions (upval), a1 (val), GameJoinCardTTI (upval)
            if content ~= nil then
                return
            end

            if FFlagGameJoinCardOptionalActions and a1.disableAppTelemetry then
                return
            end

            GameJoinCardTTI.trackCardMounted()
        end,
        v22
    )

    v22 = {a1}
    local v23 = React.useCallback(
        function()
            -- Line: 215
            -- upvalues: FFlagGameJoinCardOptionalActions (upval), a1 (val), viewProfileSourceValues (upval)
            if FFlagGameJoinCardOptionalActions and a1.onViewProfile == nil then
                return
            end

            a1.onViewProfile(viewProfileSourceValues.UserTile)
        end,
        v22
    )
    local v24 = {a1}
    local v25 = React.useCallback(
        function()
            -- Line: 222
            -- upvalues: FFlagGameJoinCardOptionalActions (upval), a1 (val), viewProfileSourceValues (upval)
            if FFlagGameJoinCardOptionalActions and a1.onViewProfile == nil then
                return
            end

            a1.onViewProfile(viewProfileSourceValues.ViewProfileButton)
        end,
        v24
    )

    if not FFlagMobileGameJoinCardEDPFromThumbnail then
        v22 = nil
    else
        local useCallback_5 = React.useCallback
        v1 = {a1.onViewExperienceDetails}
        v22 = useCallback_5(
            function()
                -- Line: 230
                -- upvalues: FFlagGameJoinCardOptionalActions (upval), a1 (val), viewEDPsourceValues (upval)
                if FFlagGameJoinCardOptionalActions and a1.onViewExperienceDetails == nil then
                    return
                end

                a1.onViewExperienceDetails(viewEDPsourceValues.Thumbnail)
            end,
            v1
        )
    end

    if not FFlagMobileGameJoinCardEDPFromTitle then
        v24 = nil
    else
        local useCallback_6 = React.useCallback
        v2 = {a1.onViewExperienceDetails}
        v24 = useCallback_6(
            function()
                -- Line: 239
                -- upvalues: FFlagGameJoinCardOptionalActions (upval), a1 (val), viewEDPsourceValues (upval)
                if FFlagGameJoinCardOptionalActions and a1.onViewExperienceDetails == nil then
                    return
                end

                a1.onViewExperienceDetails(viewEDPsourceValues.Title)
            end,
            v2
        )
    end

    v1 = v7.Typography.TitleMedium.FontSize * v7.Typography.TitleMedium.LineHeight
    v2 = v1
        + v7.Typography.BodyMedium.FontSize * v7.Typography.BodyMedium.LineHeight
        + v7.Padding.Small
    local v26 = 88 + v2
    local v27 = false

    if FFlagJoinabilityCTARefactor then
        for i, j in a1.actions do
            if j.id == UserCtaAction.UnlockExperience then
                v27 = true
                break
            end
        end
    end

    local v28 = if not FFlagJoinabilityCTARefactor then a1.ageCheckRequired == true else v27
    local v29 = {}
    local isLoading = a1.isLoading
        or FFlagJoinabilityCTARefactor and a1.areActionsLoading == true
    v29.isLoading = isLoading
    local AgeCheckUnlock = if not v28 then CtaType.Join else CtaType.AgeCheckUnlock
    v29.ctaType = AgeCheckUnlock
    v29.wasCached = a1.wasPlayabilityCached
    v29.isDisabled = if content == nil then
        if not FFlagGameJoinCardOptionalActions then nil else a1.disableAppTelemetry
    else
        true

    useJoinCardCtaLoadTime(v29)

    local v30 = useLocalization({
        join = "Feature.Profile.Action.JoinGame",
        viewProfile = "Feature.Profile.Action.ViewProfile",
        chat = "Feature.Profile.Action.Chat",
        playTogether = "Feature.GameJoin.Label.PlayTogether",
        playTogetherSoon = "Feature.GameJoin.Label.PlayTogetherSoon",
        differentServer = "Feature.GameJoin.Description.DifferentServer",
        playingExperience = {"Feature.Profile.Label.PlayingExperience", experienceName = a1.experienceName},
        userIsPlayingExperience = {
            "Feature.Profile.Label.UserIsPlayingExperience",
            userName = a1.playerName,
            experienceName = a1.experienceName,
        },
        playedExperience = if not FFlagCoplayHistoryGameJoinCard then
            nil
        else
            {"Feature.GameJoin.Label.PlayedExperience", experienceName = a1.experienceName},
        userPlayedExperience = if not FFlagCoplayHistoryGameJoinCard then
            nil
        else
            {
                "Feature.GameJoin.Label.UserPlayedExperience",
                userName = a1.playerName,
                experienceName = a1.experienceName,
            },
        chatWithName = {"Feature.Home.PeopleList.ChatWith", username = a1.playerName},
    })
    v29 = if not FFlagCoplayHistoryGameJoinCard then nil else useLocalization(ContextCopyTextKeys)
    local v31 = {}
    local v32 = nil

    if FFlagJoinabilityCTARefactor or content ~= nil then
        if not a1.areActionsLoading then
            local actions_2 = primaryButtonFocusRef
                and assignPrimaryFocusRef(a1.actions, primaryButtonFocusRef)
                or a1.actions
            v3 = if not FFlagCoplayHistoryGameJoinCard then
                {
                    playTogether = v30.playTogether,
                    playTogetherSoon = v30.playTogetherSoon,
                    differentServer = v30.differentServer,
                }
            else
                v29
            local onClose_2 = a1.onClose
            local isCoplayInviteCard = if not FFlagCoplayHistoryGameJoinCard then
                nil
            else
                a1.isCoplayInviteCard
            local v33, v34 = buildJoinCardActionsComponent(
                actions_2,
                v3,
                onClose_2,
                function(a1, a2)
                    -- Line: 333
                    -- upvalues: React (upval), Button (upval), FFlagLuaAppAddTestIdsForArrow (upval)
                    return React.createElement(
                        Button,
                        {
                            ref = a1.focusRef,
                            text = a1.text,
                            onActivated = function() -- Line: 337; upvalues: a1 (val)
                                a1.onActivated()
                            end,
                            variant = a1.variant,
                            size = a1.inputSize,
                            isLoading = a1.isLoading,
                            isDisabled = a1.isDisabled,
                            width = a1.width,
                            LayoutOrder = a2,
                            testId = if not FFlagLuaAppAddTestIdsForArrow then
                                nil
                            else
                                ("--game-join-card-action-%*"):format(a1.id),
                        }
                    )
                end,
                isCoplayInviteCard
            )
            v31 = v33
            v32 = v34
        else
            v31.ActionsLoading = React.createElement(
                Skeleton,
                {LayoutOrder = 1, Size = UDim2.new(1, 0, 0, v7.Size.Size_600)}
            )
        end
    end

    local v35 = FFlagJoinabilityCTAContextCopy
        or FFlagCoplayHistoryGameJoinCard and a1.isCoplayInviteCard == true
    local createElement_2 = React.createElement
    v3 = {BackgroundTransparency = 1}
    v3.Size = UDim2.fromScale(1, 1)
    v3.ref = v6
    local v36 = {}
    local v37 = v5

    if v37 then
        local v38, v39
        local createElement_3 = React.createElement
        local v40 = {}
        local createElement_4 = React.createElement
        local Root = Sheet.Root
        local v41 = {preferCenterSheet = true, onClose = a1.onClose}
        v41.ref = if not FFlagMobileGameJoinCardGamepadSupport then nil else rootRef
        local v42 = {}
        local createElement_5 = React.createElement
        local Content = Sheet.Content
        local v43 = {
            BottomPadding = if not v15 then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {PaddingBottom = UDim.new(0, v7.Padding.Medium)}
                ),
        }
        local createElement_7 = React.createElement
        local v44 = {}
        local createElement_8 = React.createElement
        local v45 = {tag = "size-full-0", LayoutOrder = 1}
        local v46 = if not u136 then
            UDim2.new(1, 0, 0, 111)
        else
            UDim2.new(1, 0, 0, 187 - v7.Padding.XLarge)
        v45.Size = v46
        v46 = {}
        local createElement_9 = React.createElement
        local v47 = {
            tag = "clip",
            Position = UDim2.new(0, -v7.Padding.XLarge, 0, -v7.Padding.XLarge),
        }
        v47.Size = UDim2.new(1, v7.Padding.XLarge * 2, 0, 187)
        local v48 = appendIarcRatingIcon
        local v49 = {}
        local createElement_10 = React.createElement
        local v50 = "CanvasGroup"
        local v51 = {BackgroundTransparency = 1, GroupTransparency = 0, Size = UDim2.new(1, 0, 0, 202)}
        local v52 = {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 15)}
            ),
        }
        local createElement_12 = React.createElement
        local v53 = {
            BackgroundTransparency = 1,
            Image = a1.bannerImageUrl,
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Crop,
        }
        v53.ZIndex = if not FFlagMobileGameJoinCardThumbnail then 2 else 3
        v53.onLoaded = v18
        v53.onActivated = if content ~= nil then
            nil
        else
            if not FFlagGameJoinCardOptionalActions then
                if not FFlagMobileGameJoinCardEDPFromThumbnail then nil else if not v4 then nil else v22
            else
                if a1.onViewExperienceDetails ~= nil then
                    if not FFlagMobileGameJoinCardEDPFromThumbnail then nil else if not v4 then nil else v22
                else
                    nil
        v53.stateLayer = if content ~= nil then
            nil
        else
            if not FFlagGameJoinCardOptionalActions then
                if not FFlagMobileGameJoinCardEDPFromThumbnail or not v4 then
                    nil
                else
                    {affordance = StateLayerAffordance.None}
            else
                if a1.onViewExperienceDetails == nil
                    or not FFlagMobileGameJoinCardEDPFromThumbnail or not v4 then
                    nil
                else
                    {affordance = StateLayerAffordance.None}
        v52.BannerImage = createElement_12(Image, v53)
        v52.BannerThumbnail = if not v17 then
            nil
        else
            React.createElement(
                Image,
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Image = thumbnailImageUrl,
                    Size = UDim2.fromScale(1, 1),
                    ScaleType = Enum.ScaleType.Crop,
                    onLoaded = v19,
                }
            )
        v52.Media = if not content then
            nil
        else
            React.createElement(
                View,
                {tag = "size-full", ZIndex = 4},
                {Content = content.media}
            )
        v52.BannerSkeleton = if not v20 then
            nil
        else
            React.createElement(
                Skeleton,
                {ZIndex = 1, Size = UDim2.fromScale(1, 1)}
            )
        v49.BannerImageCanvas = createElement_10(v50, v51, v52)
        v49.BannerVideo = if not FFlagMobileGameJoinCardVideo or not a1.bannerVideoId then
            nil
        else
            React.createElement(
                JoinCardBannerVideoContainer,
                {
                    cornerRadius = 15,
                    ZIndex = 2,
                    videoId = a1.bannerVideoId,
                    videoPlaybackContext = a1.bannerVideoPlaybackContext,
                    universeId = a1.universeId,
                    Size = UDim2.new(1, 0, 0, 202),
                    onActivated = if not FFlagMobileGameJoinCardEDPFromThumbnail then nil else v22,
                }
            )
        local Size_1300 = v7.Size.Size_1300

        if v21 == nil then
            v52 = nil
        else
            v52 = {ZIndex = 5, AnchorPoint = Vector2.new(1, 1)}
            v52.Position = UDim2.new(1, -v7.Padding.Medium, 1, -v7.Padding.Medium)
        end

        v46.BannerImageClipper = createElement_9(View, v47, v48(v49, v21, v9, Size_1300, v52))
        v44.BannerImageContainer = createElement_8(View, v45, v46)

        if not a1.userId then
            v38 = nil
        else
            local createElement_17 = React.createElement
            v45 = {ZIndex = 2, LayoutOrder = 2}
            v46 = if u142 then
                UDim2.new(1, 0, 0, if content == nil then v1 else v2)
            else
                if content == nil then
                    if not u136 then UDim2.new(1, 0, 0, v26) else UDim2.new(1, 0, 0, v2)
                else
                    UDim2.new(1, 0, 0, if content == nil then v1 else v2)
            v45.Size = v46
            v46 = {}

            if u142 or content ~= nil then
                local createElement_21 = React.createElement
                v47 = {
                    tag = if content == nil then
                        "row align-x-center align-y-center size-full"
                    else
                        "col align-x-center align-y-center gap-small size-full",
                }
                v47.onActivated = if content ~= nil then
                    nil
                else
                    if not FFlagGameJoinCardOptionalActions then
                        if not FFlagMobileGameJoinCardEDPFromTitle then nil else v24
                    else
                        if a1.onViewExperienceDetails ~= nil then
                            if not FFlagMobileGameJoinCardEDPFromTitle then nil else v24
                        else
                            nil
                v47.stateLayer = if content ~= nil then
                    nil
                else
                    if not FFlagGameJoinCardOptionalActions then
                        if not FFlagMobileGameJoinCardEDPFromTitle then
                            nil
                        else
                            {affordance = StateLayerAffordance.None}
                    else
                        if a1.onViewExperienceDetails == nil
                            or not FFlagMobileGameJoinCardEDPFromTitle then
                            nil
                        else
                            {affordance = StateLayerAffordance.None}
                v48 = {}
                local createElement_22 = React.createElement
                v50 = {
                    tag = "shrink auto-xy text-align-x-center content-emphasis",
                    LayoutOrder = 1,
                    RichText = true,
                    fontStyle = v7.Typography.TitleMedium,
                }
                local title = if not content then a1.experienceName else content.title
                v50.Text = title
                v50.TextTruncate = Enum.TextTruncate.AtEnd
                v48.ExperienceText = createElement_22(Text, v50)
                v48.Subtitle = if not content then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            tag = "shrink auto-xy text-align-x-center content-default",
                            LayoutOrder = 2,
                            fontStyle = v7.Typography.BodyMedium,
                            Text = content.subtitle,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                        }
                    )
                v39 = createElement_21(View, v47, v48)
            elseif not u136 then
                local createElement_20 = React.createElement
                v47 = {userId = a1.userId, title = a1.playerName}
                local playedExperience = if not FFlagCoplayHistoryGameJoinCard then
                    v30.playingExperience
                else
                    if not a1.isCoplayInviteCard then
                        v30.playingExperience
                    else
                        v30.playedExperience
                v47.subtitle = playedExperience
                v47.layoutMode = LayoutMode.compact
                v47.avatarSize = UDim2.fromOffset(88, 88)
                v47.backplateStyle = v7.Color.Surface.Surface_100
                v47.onActivated = if not FFlagGameJoinCardOptionalActions then
                    v23
                else
                    if a1.onViewProfile ~= nil then v23 else nil
                v47.selectable = if not FFlagGameJoinCardOptionalActions then
                    nil
                else
                    if a1.onViewProfile ~= nil then nil else false
                v39 = createElement_20(UserTile, v47)
            else
                local createElement_18 = React.createElement
                v48 = {}
                local createElement_19 = React.createElement
                v50 = {
                    tag = "shrink auto-xy text-wrap text-align-x-center content-default",
                    LayoutOrder = 1,
                    RichText = true,
                    fontStyle = v7.Typography.BodyMedium,
                }
                local userPlayedExperience = if not FFlagCoplayHistoryGameJoinCard then
                    v30.userIsPlayingExperience
                else
                    if not a1.isCoplayInviteCard then
                        v30.userIsPlayingExperience
                    else
                        v30.userPlayedExperience
                v50.Text = userPlayedExperience
                v48.CombinedText = createElement_19(Text, v50)
                v39 = createElement_18(
                    View,
                    {tag = "col align-x-center align-y-center size-full"},
                    v48
                )
            end

            v46.Tile = v39
            v38 = createElement_17(View, v45, v46)
        end

        v44.UserTileWrapper = v38

        if not v35 or v32 == nil then
            v38 = nil
        else
            v38 = React.createElement(
                View,
                {
                    tag = "col align-x-center items-center gap-xxsmall size-full-0 auto-y",
                    LayoutOrder = 3,
                },
                {
                    CtaContextTitle = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-body-medium text-align-x-center content-emphasis",
                            LayoutOrder = 1,
                            Text = v32.title,
                        }
                    ),
                    CtaContextSubtitle = if v32.subtitle == nil then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                tag = "auto-xy text-label-small text-align-x-center content-muted",
                                LayoutOrder = 2,
                                Text = v32.subtitle,
                            }
                        ),
                }
            )
        end

        v44.CtaContext = v38
        local createElement_27 = React.createElement
        v45 = {tag = "col gap-small size-full-0 auto-y"}
        v45.LayoutOrder = if not v35 then 3 else if v32 == nil then 3 else 4

        if FFlagJoinabilityCTARefactor then
            v46 = v31
        elseif content == nil then
            v46 = {}

            if not v28 then
                local createElement_29 = React.createElement
                v47 = {
                    LayoutOrder = 1,
                    ref = if not FFlagMobileGameJoinCardGamepadSupport then nil else primaryButtonFocusRef,
                    text = v30.join,
                    onActivated = a1.onJoin,
                    variant = ButtonVariant.Emphasis,
                    inputSize = InputSize.Medium,
                    isLoading = a1.isLoading,
                    isDisabled = not a1.isInExperience,
                    width = UDim.new(1, 0),
                    testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--game-join-card-action-JoinExperience",
                }
                v39 = createElement_29(Button, v47)
            else
                local createElement_28 = React.createElement
                v47 = {LayoutOrder = 1}
                local onAgeCheckPressed = a1.onAgeCheckPressed
                    or function() -- Line: 617
                    end
                v47.onUnlockPressed = onAgeCheckPressed
                v47.focusRef = if not FFlagMobileGameJoinCardGamepadSupport then nil else primaryButtonFocusRef
                v39 = createElement_28(AgeCheckUpsellCTA, v47)
            end

            v46.PrimaryButton = v39

            if not a1.canUsePlatformChat then
                v39 = nil
            else
                local createElement_30 = React.createElement
                v47 = {LayoutOrder = 2}
                local chatWithName = if not u142 then
                    v30.chat
                else
                    if u179 then v30.chat else v30.chatWithName
                v47.text = chatWithName
                v47.onActivated = a1.onChat
                v47.variant = ButtonVariant.Standard
                v47.inputSize = InputSize.Medium
                v47.width = UDim.new(1, 0)
                v39 = createElement_30(Button, v47)
            end

            v46.ChatButton = v39

            if not FFlagGameJoinCardOptionalActions or a1.onViewProfile ~= nil then
                local createElement_31 = React.createElement
                v47 = {
                    LayoutOrder = 3,
                    text = v30.viewProfile,
                    onActivated = v25,
                    variant = ButtonVariant.Utility,
                    inputSize = InputSize.Medium,
                    width = UDim.new(1, 0),
                    testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--game-join-card-action-ViewProfile",
                }
                v39 = createElement_31(Button, v47)
            else
                v39 = nil
            end

            v46.SecondaryButton = v39
        else
            v46 = v31
        end

        v44.Buttons = createElement_27(View, v45, v46)
        v43.Layout = createElement_7(
            View,
            {tag = "col gap-medium size-full-0 auto-y", testId = u160, selectionGroup = u157},
            v44
        )
        v42.Content = createElement_5(Content, nil, v43)
        v40.SheetRoot = createElement_4(Root, v41, v42)
        v37 = createElement_3(
            OverlayProvider,
            {gui = v5},
            v40
        )
    end

    v36.SheetProvider = v37

    return (createElement_2("Frame", v3, v36))
end