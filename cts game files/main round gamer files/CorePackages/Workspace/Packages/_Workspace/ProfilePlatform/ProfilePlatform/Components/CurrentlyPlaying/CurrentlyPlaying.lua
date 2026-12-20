-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CurrentlyPlaying.CurrentlyPlaying
-- Decompile time: 35.85 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local HorizontalPageMargin = require(Parent.UIBlox).App.Container.HorizontalPageMargin
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local getRbxThumb = Foundation.Utility.getRbxThumb
local useTokens = Foundation.Hooks.useTokens
local Radius = Foundation.Enums.Radius
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local Enums = require(ProfilePlatform.Common.Enums)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local NetworkingGames = require(ProfilePlatform.Networking.NetworkingGames)
local RoactUtils = require(Parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useNavigation = require(Parent.Navigation).useNavigation
local OpenGameDetails = require(Parent.GameDetail).OpenGameDetails
local RoactAnalyticsCommonGameEvents = require(Parent.RoactServiceTags).RoactAnalyticsCommonGameEvents
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppPage = require(Parent.RobloxAppEnums).AppPage
local ContentProvider = game:GetService("ContentProvider")
local FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail = require(ProfilePlatform.Flags.FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail)
local FFlagProfileCurrentlyPlayingEDPFromCard = require(ProfilePlatform.Flags.FFlagProfileCurrentlyPlayingEDPFromCard)
local FFlagProfilePlatformImproveGameDetailsAnalytics = require(Parent.SharedFlags).FFlagProfilePlatformImproveGameDetailsAnalytics
local FFlagJoinabilityCTAContextCopy = require(Parent.SharedFlags).FFlagJoinabilityCTAContextCopy
local FFlagSocialPlayIarcRatingLogo = (require(Parent.SharedFlags)).FFlagSocialPlayIarcRatingLogo
local FFlagExperienceGuidelinesRatingDisplayStore_2 = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local useGetFullRatingIcon = if not FFlagSocialPlayIarcRatingLogo then
    nil
else
    if not FFlagExperienceGuidelinesRatingDisplayStore_2 then
        nil
    else
        require(Parent.SocialCommon).Hooks.useGetFullRatingIcon
local appendIarcRatingIcon = (require(Parent.SocialCommon)).Components.appendIarcRatingIcon

return function(a1)
    -- Line: 65
    -- upvalues: useTokens (val), useProfileJsonComponent (val), Enums (val), useDispatch (val)
    -- upvalues: FFlagProfileCurrentlyPlayingEDPFromCard (val)
    -- upvalues: FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail (val), useNavigation (val)
    -- upvalues: useProfileWrapperContext (val), FFlagProfilePlatformImproveGameDetailsAnalytics (val)
    -- upvalues: useRoactService (val), RoactAnalyticsCommonGameEvents (val), FFlagJoinabilityCTAContextCopy (val)
    -- upvalues: useLocalization (val), TextKeys (val), useGetFullRatingIcon (val), React (val), NetworkingGames (val)
    -- upvalues: useSelector (val), getDeepValue (val), AppPage (val), OpenGameDetails (val), getRbxThumb (val)
    -- upvalues: ThumbnailType (val), ThumbnailSize (val), ContentProvider (val), HorizontalPageMargin (val), View (val)
    -- upvalues: StateLayerAffordance (val), appendIarcRatingIcon (val), Image (val), Skeleton (val), Radius (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local u202, u98, v1, v2, v3, v4, v5, v6
    local v7 = useTokens()
    local v8 = useProfileJsonComponent(Enums.Components.CurrentlyPlaying)
    local u9 = useDispatch()
    local u12 = if FFlagProfileCurrentlyPlayingEDPFromCard then
        useNavigation()
    else
        if not FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then nil else useNavigation()
    local profileId = if FFlagProfileCurrentlyPlayingEDPFromCard then
        useProfileWrapperContext()
    else
        if not FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then nil else useProfileWrapperContext()

    if profileId then
        local v9
        profileId = v9.profileId
    end

    local u27 = if not FFlagProfilePlatformImproveGameDetailsAnalytics then
        nil
    else
        useRoactService(RoactAnalyticsCommonGameEvents)
    local v10 = if not FFlagJoinabilityCTAContextCopy then
        nil
    else
        useLocalization({
            playTogether = TextKeys.PlayTogether,
            playTogetherSoon = TextKeys.PlayTogetherSoon,
        })
    local universeId = v8.universeId
    local v11 = nil
    local v12 = nil

    if useGetFullRatingIcon ~= nil then
        local v13
        v13, v1 = useGetFullRatingIcon(if universeId == nil then nil else tostring(universeId))
        v11 = v13
        v12 = v1
    end

    local Size_1300 = v7.Size.Size_1300
    local v14 = {universeId, u9}

    React.useEffect(
        function() -- Line: 97; upvalues: universeId (val), u9 (val), NetworkingGames (upval)
            if not universeId then
                return
            end

            ;(u9(
                (NetworkingGames.GetExperiencesDetails.API({(tostring(universeId))}))
            )):catch(function(a1) -- Line: 101; upvalues: universeId (upval)
                warn("CurrentlyPlaying: failed to fetch experience details for universeId", universeId, a1)
            end)
        end,
        v14
    )

    v1 = useSelector(function(a1) -- Line: 106; upvalues: getDeepValue (upval), universeId (val)
        return getDeepValue(a1, (("ProfilePlatform.Games.byGameId.%*"):format((tostring(universeId)))))
    end)
    local rootPlaceId = v1

    if rootPlaceId then
        rootPlaceId = v1.rootPlaceId
    end

    local name = v1 and v1.name or ""

    if FFlagProfileCurrentlyPlayingEDPFromCard then
        v3 = {universeId, rootPlaceId, profileId, u27, u9, u12}
        u98 = React.useCallback(
            function(a1)
                -- Line: 114
                -- upvalues: rootPlaceId (val), FFlagProfilePlatformImproveGameDetailsAnalytics (upval), u27 (val)
                -- upvalues: universeId (val), AppPage (upval), profileId (val), u9 (val), OpenGameDetails (upval)
                -- upvalues: u12 (val)
                -- types: a1: string
                if rootPlaceId == nil then
                    return
                end

                if FFlagProfilePlatformImproveGameDetailsAnalytics then
                    u27.reportOpenGameDetailFromProfileContext(rootPlaceId, tostring(universeId), AppPage.ProfilePlatform, profileId, a1)
                end

                u9(
                    OpenGameDetails(
                        tostring(universeId),
                        u12,
                        {mountAsFullView = true, showBackButton = true}
                    )
                )
            end,
            v3
        )
    elseif not FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
        u98 = nil
    else
        v3 = {universeId, rootPlaceId, profileId, u27, u9, u12}
        u98 = React.useCallback(
            function(a1)
                -- Line: 114
                -- upvalues: rootPlaceId (val), FFlagProfilePlatformImproveGameDetailsAnalytics (upval), u27 (val)
                -- upvalues: universeId (val), AppPage (upval), profileId (val), u9 (val), OpenGameDetails (upval)
                -- upvalues: u12 (val)
                -- types: a1: string
                if rootPlaceId == nil then
                    return
                end

                if FFlagProfilePlatformImproveGameDetailsAnalytics then
                    u27.reportOpenGameDetailFromProfileContext(rootPlaceId, tostring(universeId), AppPage.ProfilePlatform, profileId, a1)
                end

                u9(
                    OpenGameDetails(
                        tostring(universeId),
                        u12,
                        {mountAsFullView = true, showBackButton = true}
                    )
                )
            end,
            v3
        )
    end

    if not FFlagProfileCurrentlyPlayingEDPFromCard then
        v2 = nil
    else
        v4 = {u98}
        v2 = React.useCallback(
            function() -- Line: 146; upvalues: u98 (val)
                u98("ProfilePlatformCurrentlyPlayingCard")
            end,
            v4
        )
    end

    if not FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
        v3 = nil
    else
        local v15 = {u98}
        v3 = React.useCallback(
            function() -- Line: 152; upvalues: u98 (val)
                u98("ProfilePlatformCurrentlyPlayingThumbnail")
            end,
            v15
        )
    end

    if not FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
        v4 = nil
    else
        v5 = {u98}
        v4 = React.useCallback(
            function() -- Line: 158; upvalues: u98 (val)
                u98("ProfilePlatformCurrentlyPlayingGameName")
            end,
            v5
        )
    end

    local u189 = if not universeId then
        nil
    else
        getRbxThumb(ThumbnailType.GameIcon, universeId, ThumbnailSize.Small)
    v5, u202 = React.useState(if not u189 then Enum.AssetFetchStatus.None else ContentProvider:GetAssetFetchStatus(u189))
    local v16 = {u189}

    React.useEffect(
        function() -- Line: 169; upvalues: u189 (val), ContentProvider (upval), u202 (val)
            if not u189 then
                return
            end

            local u9 = (ContentProvider:GetAssetFetchStatusChangedSignal(u189)):Connect(u202)

            return function() -- Line: 175; upvalues: u9 (val)
                u9:Disconnect()
            end
        end,
        v16
    )

    local v17 = getDeepValue(v8, "ageRecommendation.ageRecommendationSummary.ageRecommendation.displayNameWithHeaderShort")
    local v18 = true

    if name ~= "" then
        v18 = v5 == Enum.AssetFetchStatus.Loading
    end

    local playTogether = if not FFlagJoinabilityCTAContextCopy then
        nil
    else
        if v18 then
            nil
        else
            if v8.joinability ~= "Joinable" then
                if v8.joinability ~= "NotJoinable" then nil else v10.playTogetherSoon
            else
                v10.playTogether

    if not universeId then
        return nil
    end

    local createElement = React.createElement
    local v19 = {
        backgroundTransparency = 1,
        useAutomaticSizing = true,
        size = UDim2.new(1, 0, 0, 0),
        layoutOrder = a1.layoutOrder,
    }
    local v20 = {}
    local createElement_2 = React.createElement
    local v21 = {
        tag = "row align-y-center gap-medium size-full-0 auto-y padding-large stroke-standard stroke-default radius-medium bg-shift-100",
        onActivated = if not FFlagProfileCurrentlyPlayingEDPFromCard then nil else if v18 then nil else v2,
    }
    v21.stateLayer = if not FFlagProfileCurrentlyPlayingEDPFromCard or v18 then
        nil
    else
        {affordance = StateLayerAffordance.None}
    local v22 = {}

    if v18 then
        v6 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.fromOffset(v7.Size.Size_1000, v7.Size.Size_1000),
                Radius = Radius.Small,
            }
        )
    else
        v6 = React.createElement(
            Image,
            {
                tag = "radius-small aspect-1-1 size-1000-1000 auto-xy align-y-center",
                LayoutOrder = 1,
                Image = u189,
                onActivated = if not FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then nil else v3,
                stateLayer = if not FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
                    nil
                else
                    {affordance = StateLayerAffordance.None},
            }
        )
    end

    v22.GameThumbnail = v6
    local createElement_5 = React.createElement
    local v23 = {}
    local v24 = if v18 then
        React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.new(0.7, 0, 0, v7.Typography.TitleMedium.FontSize),
                Radius = Radius.Small,
            }
        )
    else
        if not FFlagProfileCurrentlyPlayingEDPFromNameAndThumbnail then
            React.createElement(
                Text,
                {
                    tag = "emphasis size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end",
                    LayoutOrder = 1,
                    Text = name,
                }
            )
        else
            React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y",
                    LayoutOrder = 1,
                    onActivated = v4,
                    stateLayer = {affordance = StateLayerAffordance.None},
                },
                {
                    Label = React.createElement(
                        Text,
                        {
                            tag = "emphasis size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end",
                            Text = name,
                        }
                    ),
                }
            )
    v23.GameTitle = v24
    v24 = if v18 then
        React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                Size = UDim2.new(0.5, 0, 0, v7.Typography.BodyMedium.FontSize),
                Radius = Radius.Small,
            }
        )
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end",
                LayoutOrder = 2,
                Text = v17,
            }
        )
    v23.AgeRecommendationText = v24
    v23.JoinabilityStatusText = if playTogether == nil then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end",
                LayoutOrder = 3,
                Text = playTogether,
            }
        )
    v22.TextStack = createElement_5(
        View,
        {tag = "col align-y-center fill gap-xsmall auto-y content-default", LayoutOrder = 2},
        v23
    )
    v20.Content = createElement_2(View, v21, appendIarcRatingIcon(v22, if not v18 then v11 else nil, v12, Size_1300))

    return createElement(HorizontalPageMargin, v19, v20)
end