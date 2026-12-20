-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.MobileGameJoinCard.MobileGameJoinCardContainer
-- Decompile time: 45.73 ms

local Parent = script.Parent.Parent.Parent.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local FFlagMobileGameJoinCardEDPFromTitle = require(GameJoinCard.Flags.FFlagMobileGameJoinCardEDPFromTitle)
local FFlagMobileGameJoinCardEDPFromThumbnail = require(GameJoinCard.Flags.FFlagMobileGameJoinCardEDPFromThumbnail)
local FFlagGameJoinCardChatEntryPoint = require(GameJoinCard.Flags.FFlagGameJoinCardChatEntryPoint)
local FFlagMobileGameJoinCardVideo = require(Parent.SharedFlags).FFlagMobileGameJoinCardVideo
local useJoinCardBannerVideoId = require(GameJoinCard.Hooks.useJoinCardBannerVideoId)
local AnalyticsConstants = require(script.Parent.Parent.Parent.Analytics.AnalyticsConstants)
local GameJoinCardButtonAction = AnalyticsConstants.GameJoinCardButtonAction
local GameJoinCardSurface = AnalyticsConstants.GameJoinCardSurface
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local useGameJoinCardAnalytics = require(script.Parent.Parent.Parent.Analytics.useGameJoinCardAnalytics)
local useAgeCheckUpsellAnalytics = require(script.Parent.Parent.Parent.Analytics.useAgeCheckUpsellAnalytics)
local useAgeCheckCompletionLogger = useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local useAgeCheckPressLogger = useAgeCheckUpsellAnalytics.useAgeCheckPressLogger
local GameJoinCardTelemetry = require(script.Parent.Parent.Parent.Telemetry.GameJoinCardTelemetry)
local FFlagMobileGameJoinCardThumbnail = require(script.Parent.Parent.Parent.Flags.FFlagMobileGameJoinCardThumbnail)
local Foundation = require(Parent.Foundation)
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RoactUtils = require(Parent.RoactUtils)
local SocialExperienceJoin = require(Parent.SocialExperienceJoin)
local useNavigation = require(Parent.Navigation).useNavigation
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local usePlayerName = require(GameJoinCard.Hooks.usePlayerName)
local UserProfiles = require(Parent.UserProfiles)
local SocialCommon = require(Parent.SocialCommon)
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local PresenceTypes = SocialCommon.Enums.PresenceTypes
local EnteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint

require(Parent.VideoUtils)

local SharedFlags = require(Parent.SharedFlags)
local FFlagSocialCarouselUseProfileStore = SharedFlags.FFlagSocialCarouselUseProfileStore
local FFlagUserProfilePlatformProfile = SharedFlags.FFlagUserProfilePlatformProfile
local FFlagSocialCarouselBuildPresence = SharedFlags.FFlagSocialCarouselBuildPresence
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local FFlagGameJoinCardSourceAttribution = SharedFlags.FFlagGameJoinCardSourceAttribution
local FFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local FFlagJoinUserCTAsIxpEnabled = SharedFlags.FFlagJoinUserCTAsIxpEnabled
local FStringJoinUserCTAsIxpLayer = SharedFlags.FStringJoinUserCTAsIxpLayer
local FFlagMobileGameJoinCardGamepadSupport = SharedFlags.FFlagMobileGameJoinCardGamepadSupport
local FFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard
local FFlagSocialPlayIarcRatingLogo = SharedFlags.FFlagSocialPlayIarcRatingLogo
local IXPServiceWrapper = if not FFlagJoinUserCTAsIxpEnabled then
    nil
else
    require(Parent.IXPServiceWrapper).IXPServiceWrapper
local DataHydration = require(Parent.DataHydration)
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local u174 = if not FFlagSocialCarouselUseProfileStore then
    nil
else
    UserProfiles.Stores.UserProfileStore.get()
local GameDetail = require(Parent.GameDetail)
local useExperienceBannerImage = GameDetail.useExperienceBannerImage
local OpenGameDetails = GameDetail.OpenGameDetails
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local gameDetailReferral = DiscoveryAnalytics.Events.gameDetailReferral
local PeopleListInHomePage = DiscoveryAnalytics.Constants.Context.PeopleListInHomePage
local RoactServiceTags = require(Parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local AppGuiService = RoactServiceTags.AppGuiService
local AppSessionService = RoactServiceTags.AppSessionService
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local AppPage = RobloxAppEnums.AppPage
local NotificationType = RobloxAppEnums.NotificationType
local dependencyArray = RoactUtils.Hooks.dependencyArray
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience
local MobileGameJoinCard = require(script.Parent.MobileGameJoinCard)
local FFlagMobileGameJoinCardServerChatWithName = require(GameJoinCard.Flags.FFlagMobileGameJoinCardServerChatWithName)
local Actions = require(GameJoinCard.Components.Actions)
local containsAction = require(GameJoinCard.Components.Actions.containsAction)
local useJoinUserActions = require(GameJoinCard.Hooks.useJoinUserActions)
local useExperienceDetails = if not FFlagCoplayHistoryGameJoinCard then
    nil
else
    require(GameJoinCard.Hooks.useExperienceDetails)
local resolveGameJoinCardUniverse = require(GameJoinCard.Utils.resolveGameJoinCardUniverse)
local UniverseSource = require(GameJoinCard.Enums.UniverseSource)
local useLogActionsResolveTime = require(GameJoinCard.Telemetry.useLogActionsResolveTime)
local DataStatus = DataHydration.DataStatus
local u274 = DataHydration.Presence.PresenceStore.get()
local FFlagProfileCTAHydratePresenceFromMetadata = require(Parent.DataHydration.FFlagProfileCTAHydratePresenceFromMetadata)
local u280 = {
    universeId = "",
    lastLocation = "",
    userPresenceType = "",
    placeId = "",
    rootPlaceId = "",
    gameId = "",
}
local u281 = {skipFetch = true}

return function()
    -- Line: 143
    -- upvalues: FFlagMobileGameJoinCardEDPFromTitle (val), FFlagMobileGameJoinCardEDPFromThumbnail (val)
    -- upvalues: FFlagGameJoinCardChatEntryPoint (val), FFlagJoinabilityCTARefactor (val), useDispatch (val)
    -- upvalues: useNavigation (val), FFlagMobileGameJoinCardGamepadSupport (val), useNavigationFocus (val)
    -- upvalues: FFlagSocialPlayIarcRatingLogo (val), FFlagGameJoinCardSourceAttribution (val), React (val)
    -- upvalues: HttpService (val), useRoactService (val), AppEventIngestService (val), AppGuiService (val)
    -- upvalues: AppSessionService (val), useAppPolicy (val), Signals (val), u274 (val)
    -- upvalues: FFlagProfileCTAHydratePresenceFromMetadata (val), u281 (val), SignalsReact (val)
    -- upvalues: FFlagCoplayHistoryGameJoinCard (val), PresenceTypes (val), resolveGameJoinCardUniverse (val)
    -- upvalues: FFlagJoinUserCTAsIxpEnabled (val), IXPServiceWrapper (val), FStringJoinUserCTAsIxpLayer (val)
    -- upvalues: useGameJoinCardAnalytics (val), FFlagSocialCarouselBuildPresence (val), usePlayerName (val)
    -- upvalues: FFlagSocialCarouselUseProfileStore (val), u174 (val), UserProfiles (val)
    -- upvalues: FFlagUserProfilePlatformProfile (val), useExperienceDetails (val), UniverseSource (val)
    -- upvalues: FFlagMobileGameJoinCardVideo (val), useExperienceBannerImage (val)
    -- upvalues: FFlagMobileGameJoinCardThumbnail (val), getRbxThumb (val), ThumbnailType (val), ThumbnailSize (val)
    -- upvalues: GameJoinCardTelemetry (val), useAgeCheckCompletionLogger (val), useJoinUserInExperience (val)
    -- upvalues: u280 (val), useJoinCardBannerVideoId (val), useJoinUserActions (val), useLocalization (val)
    -- upvalues: Actions (val), FFlagMobileGameJoinCardServerChatWithName (val), useLogActionsResolveTime (val)
    -- upvalues: GameJoinCardSurface (val), useAgeCheckPressLogger (val), DataStatus (val), containsAction (val)
    -- upvalues: UserCtaAction (val), GameJoinCardButtonAction (val), gamePlayIntent (val), PeopleListInHomePage (val)
    -- upvalues: dependencyArray (val), FFlagEnableSplitPane (val), AppPage (val), viewProfileSourceValues (val)
    -- upvalues: SetGamePlaySession (val), SessionType (val), gameDetailReferral (val), OpenGameDetails (val)
    -- upvalues: viewEDPsourceValues (val), EnteredChatFromEntryPoint (val), ChatEntryPointNames (val)
    -- upvalues: NotificationType (val), MobileGameJoinCard (val)
    local u106, u731, u823, useCallback_6, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local u4 = if FFlagMobileGameJoinCardEDPFromTitle then
        useDispatch()
    else
        if FFlagMobileGameJoinCardEDPFromThumbnail then
            useDispatch()
        else
            if FFlagGameJoinCardChatEntryPoint then
                useDispatch()
            else
                if not FFlagJoinabilityCTARefactor then nil else useDispatch()
    local u8 = useNavigation()
    local v11 = if not FFlagMobileGameJoinCardGamepadSupport then nil else useNavigationFocus()
    local u1488 = u8.getParam("userId") or ""
    local presence = if not FFlagSocialPlayIarcRatingLogo then nil else u8.getParam("presence")
    local homepageCarouselAbsolutePosition = u8.getParam("homepageCarouselAbsolutePosition")
    local joinSource = if FFlagGameJoinCardSourceAttribution then
        u8.getParam("joinSource")
    else
        if not FFlagSocialPlayIarcRatingLogo then nil else u8.getParam("joinSource")
    local v12 = {u8}
    local v13 = React.useCallback(
        function() -- Line: 160; upvalues: u8 (val)
            u8.goBack()
        end,
        v12
    )
    local u45 = React.useMemo(
        function() -- Line: 164; upvalues: HttpService (upval)
            return HttpService:GenerateGUID(false)
        end,
        {}
    )
    local u48 = useRoactService(AppEventIngestService)
    local u51 = useRoactService(AppGuiService)
    local u54 = if FFlagMobileGameJoinCardEDPFromTitle then
        useRoactService(AppSessionService)
    else
        if not FFlagMobileGameJoinCardEDPFromThumbnail then nil else useRoactService(AppSessionService)
    local v14 = useAppPolicy(function(a1) -- Line: 173
        return a1.getCanUsePlatformChat()
    end)
    local v15 = {u1488}
    local u84 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 178
                -- upvalues: Signals (upval), u274 (upval), u1488 (val), FFlagJoinabilityCTARefactor (upval)
                -- upvalues: FFlagProfileCTAHydratePresenceFromMetadata (upval), u281 (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 179
                    -- upvalues: u274 (upval), u1488 (upval), FFlagJoinabilityCTARefactor (upval)
                    -- upvalues: FFlagProfileCTAHydratePresenceFromMetadata (upval), u281 (upval)
                    return u274.GetPresenceByUserId(u1488, if not FFlagJoinabilityCTARefactor then nil else if not FFlagProfileCTAHydratePresenceFromMetadata then nil else u281).data(a1)
                end)
            end,
            v15
        ))
    )

    if FFlagSocialPlayIarcRatingLogo then
        u84 = u84 or presence
    end

    local v16 = {universeId = "", experienceName = ""}

    if FFlagCoplayHistoryGameJoinCard
        and u84
        and tostring(u84.universeId) ~= ""
        and u84.userPresenceType == PresenceTypes.InGame then
        v16 = {
            universeId = tostring(u84.universeId),
            experienceName = u84.lastLocation,
            userPresenceType = u84.userPresenceType,
        }
    end

    v15, u106 = React.useState(v16)
    local v17 = {u84}

    React.useEffect(
        function()
            -- Line: 213
            -- upvalues: u84 (ref), FFlagCoplayHistoryGameJoinCard (upval), PresenceTypes (upval), u106 (val)
            if u84 and tostring(u84.universeId) ~= "" then
                if FFlagCoplayHistoryGameJoinCard and u84.userPresenceType ~= PresenceTypes.InGame then
                    return
                end

                u106({
                    universeId = tostring(u84.universeId),
                    experienceName = u84.lastLocation,
                    userPresenceType = if not FFlagCoplayHistoryGameJoinCard then nil else u84.userPresenceType,
                })
            end
        end,
        v17
    )

    local universeId = v15.universeId
    local source = nil

    if FFlagCoplayHistoryGameJoinCard then
        v17 = resolveGameJoinCardUniverse(u8.getParam("isCoplayInviteCard"), u8.getParam("universeId"), v15.userPresenceType, v15.universeId)
        universeId = v17.universeId
        source = v17.source
    end

    local experienceName = v15.experienceName
    React.useEffect(
        function()
            -- Line: 243
            -- upvalues: u1488 (val), FFlagCoplayHistoryGameJoinCard (upval), universeId (ref), u84 (ref)
            -- upvalues: FFlagJoinUserCTAsIxpEnabled (upval), IXPServiceWrapper (upval)
            -- upvalues: FStringJoinUserCTAsIxpLayer (upval), useGameJoinCardAnalytics (upval)
            -- upvalues: homepageCarouselAbsolutePosition (val), u45 (val)
            if u1488 == "" then
                return
            end

            local v1 = if FFlagCoplayHistoryGameJoinCard then
                if universeId == "" then nil else universeId
            else
                if not u84 or u84.universeId == nil or tostring(u84.universeId) == "" then
                    nil
                else
                    tostring(u84.universeId)

            if FFlagJoinUserCTAsIxpEnabled then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringJoinUserCTAsIxpLayer)
            end

            useGameJoinCardAnalytics.logGameJoinCardPageLoaded({
                friendId = u1488,
                universeId = v1,
                absolutePosition = homepageCarouselAbsolutePosition,
                joinGameCardId = u45,
            })
        end,
        {}
    )

    if FFlagSocialCarouselBuildPresence then
        v1 = usePlayerName(u1488)
    elseif not FFlagSocialCarouselUseProfileStore then
        local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
        local v18 = {userIds = {u1488}}
        local userProfilesCombinedNameByUserIds = if not FFlagUserProfilePlatformProfile then
            UserProfiles.Queries.userProfilesCombinedAndPlatformByUserIds
        else
            UserProfiles.Queries.userProfilesCombinedNameByUserIds
        v18.query = userProfilesCombinedNameByUserIds
        local u197 = useUserProfilesFetch(v18)
        local useMemo_5 = React.useMemo
        v2 = {u197.data, u1488}
        v1 = useMemo_5(
            function() -- Line: 289; upvalues: u197 (val), UserProfiles (upval), u1488 (val)
                if not u197.data then
                    return ""
                end

                return UserProfiles.Selectors.getCombinedNameFromId(u197.data, u1488) or ""
            end,
            v2
        )
    else
        local v19 = {u1488}
        local u169 = React.useMemo(
            function() -- Line: 268; upvalues: u174 (upval), u1488 (val)
                return u174.fetchNamesByUserIds({u1488})
            end,
            v19
        )
        v2 = {u169}
        v1 = SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 272; upvalues: Signals (upval), u169 (val)
                    return Signals.createComputed(function(a1) -- Line: 273; upvalues: u169 (upval)
                        local v1 = u169(a1)
                        local data = v1 and v1.data and v1.data[1]

                        if data and data.names then
                            return (data.names.getCombinedName(a1))
                        end

                        return nil
                    end)
                end,
                v2
            ))
        )
            or ""
    end

    local rootPlaceId = if not u84 or u84.rootPlaceId == nil then
        nil
    else
        tostring(u84.rootPlaceId)
    local u248 = nil

    if FFlagCoplayHistoryGameJoinCard then
        u248 = useExperienceDetails(if source ~= UniverseSource.Coplay then nil else universeId, FFlagMobileGameJoinCardVideo and u8.getParam("isBannerVideoEnabled") == true)

        if source == UniverseSource.Coplay then
            experienceName = u248.name or ""
            rootPlaceId = u248.rootPlaceId
        end
    end

    local u1618 = useExperienceBannerImage(universeId, rootPlaceId)
    v2 = nil

    if FFlagMobileGameJoinCardThumbnail and universeId ~= "" then
        v2 = getRbxThumb(ThumbnailType.GameIcon, universeId, ThumbnailSize.Medium)
    end

    React.useEffect(
        function()
            -- Line: 319
            -- upvalues: universeId (ref), FFlagCoplayHistoryGameJoinCard (upval), u248 (ref)
            -- upvalues: GameJoinCardTelemetry (upval), u1618 (val)
            if universeId == "" then
                return
            end

            if FFlagCoplayHistoryGameJoinCard and u248 and u248.isLoading then
                return
            end

            GameJoinCardTelemetry.logBannerLoadResult(u1618.status)
        end,
        {
            u1618.status,
            universeId,
            if not FFlagCoplayHistoryGameJoinCard then
                nil
            else
                if not u248 then nil else u248.isLoading,
        }
    )

    local v20 = {u8}
    local v21 = React.useCallback(
        function() -- Line: 335; upvalues: FFlagJoinabilityCTARefactor (upval), u8 (val)
            if not FFlagJoinabilityCTARefactor then
                u8.goBack()
            end
        end,
        v20
    )
    local v22 = useAgeCheckCompletionLogger(universeId)

    if FFlagGameJoinCardSourceAttribution then
        v3 = {joinSource}
        v20 = React.useMemo(
            function() -- Line: 343; upvalues: joinSource (val)
                if joinSource == nil then
                    return nil
                end

                return {context = joinSource.surface, subpage = joinSource.subpage}
            end,
            v3
        )
    elseif not FFlagSocialPlayIarcRatingLogo then
        v20 = nil
    else
        v3 = {joinSource}
        v20 = React.useMemo(
            function() -- Line: 343; upvalues: joinSource (val)
                if joinSource == nil then
                    return nil
                end

                return {context = joinSource.surface, subpage = joinSource.subpage}
            end,
            v3
        )
    end

    v3 = u1488
    local v23 = {
        isHomePageCarousel = if FFlagGameJoinCardSourceAttribution then
            joinSource == nil
        else
            if not FFlagSocialPlayIarcRatingLogo then true else joinSource == nil,
        analyticProps = v20,
    }
    v23.joinAttemptOrigin = if not FFlagGameJoinCardSourceAttribution then
        nil
    else
        if joinSource == nil then nil else joinSource.surface
    v23.presence = u84 or u280
    v23.onBeforeJoin = v21
    v23.onAgeCheckCompletion = v22
    local u1719 = useJoinUserInExperience(v3, v23)

    if not FFlagMobileGameJoinCardVideo then
        v3 = nil
    else
        local playabilityStatus = if not FFlagCoplayHistoryGameJoinCard then
            u1719.cachedPlayabilityStatus
        else
            if not u248 then
                u1719.cachedPlayabilityStatus
            else
                if source ~= UniverseSource.Coplay then
                    u1719.cachedPlayabilityStatus
                else
                    u248.playabilityStatus
        v4 = u8.getParam("isBannerVideoEnabled") == true
        v3 = useJoinCardBannerVideoId(universeId, playabilityStatus, v4)
    end

    local videoPlaybackContext = if not FFlagMobileGameJoinCardVideo then
        nil
    else
        u8.getParam("videoPlaybackContext")
    local v24 = nil
    v4 = nil
    local v25 = nil

    if FFlagJoinabilityCTARefactor then
        local v26, v27 = useJoinUserActions(u1488, true, (("%*:%*:%*:%*:%*"):format(tostring(u84 and u84.userPresenceType), tostring(u84 and u84.universeId), tostring(u84 and u84.placeId), tostring(u84 and u84.rootPlaceId), (tostring(u1719.ageCheckRequired)))))
        v24 = v26
        v4 = v27
        v26 = useLocalization(Actions.TextKeys)

        if FFlagMobileGameJoinCardServerChatWithName then
            v26.chatWithName = useLocalization({chatWithName = {"Feature.Home.PeopleList.ChatWith", username = v1}}).chatWithName
        end

        v25 = v26
    end

    useLogActionsResolveTime(if not FFlagJoinabilityCTARefactor then nil else v4, true, GameJoinCardSurface.Mobile)

    local v28 = useAgeCheckPressLogger({
        userId = u1488,
        universeId = universeId,
        absolutePosition = homepageCarouselAbsolutePosition,
        joinGameCardId = u45,
        joinAgeCheckUpsellFlow = u1719.joinAgeCheckUpsellFlow,
    })

    if not FFlagJoinabilityCTARefactor then
        u731 = u1719.ageCheckRequired == true
    else
        u731 = false

        if v4 == DataStatus.Ready then
            u731 = containsAction(v24, UserCtaAction.UnlockExperience)
        end
    end

    local v29 = {u731, universeId}
    React.useEffect(
        function() -- Line: 427; upvalues: u731 (val), universeId (ref), useGameJoinCardAnalytics (upval)
            if u731 and universeId ~= "" then
                useGameJoinCardAnalytics.logJoinCardAgeCheckUpsellImpression({universeId = universeId})
            end
        end,
        v29
    )

    local u794 = React.useCallback(
        function()
            -- Line: 436
            -- upvalues: u1488 (val), useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval)
            -- upvalues: universeId (ref), homepageCarouselAbsolutePosition (val), u45 (val), u84 (ref)
            -- upvalues: gamePlayIntent (upval), u48 (val), PeopleListInHomePage (upval), HttpService (upval)
            local v1 = u1488

            if v1 ~= "" then
                useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
                    GameJoinCardButtonAction.JoinGame,
                    {
                        friendId = v1,
                        universeId = if universeId == "" then nil else universeId,
                        absolutePosition = homepageCarouselAbsolutePosition,
                        joinGameCardId = u45,
                    }
                )
            end

            if v1 ~= "" and u84 then
                local v2 = if u84.placeId == nil or tostring(u84.placeId) == "" then
                    ""
                else
                    tostring(u84.placeId)
                local v3 = tonumber(u84.rootPlaceId)

                if v2 ~= "" and v3 ~= nil then
                    gamePlayIntent(
                        u48,
                        PeopleListInHomePage,
                        {
                            placeId = v2,
                            rootPlaceId = v3,
                            friendId = v1,
                            joinAttemptId = HttpService:GenerateGUID(false),
                        }
                    )
                end
            end
        end,
        dependencyArray(u1488, universeId, homepageCarouselAbsolutePosition, u84)
    )
    local v30 = {u8, u1488}
    local u810 = React.useCallback(
        function() -- Line: 464; upvalues: FFlagEnableSplitPane (upval), u8 (val), AppPage (upval), u1488 (val)
            (if not FFlagEnableSplitPane then u8.navigate else u8.push)(
                AppPage.ProfilePlatform,
                {detail = u1488}
            )
        end,
        v30
    )
    v29 = React.useCallback(
        function(a1)
            -- Line: 471
            -- upvalues: u1488 (val), universeId (ref), homepageCarouselAbsolutePosition (val), u45 (val)
            -- upvalues: viewProfileSourceValues (upval), useGameJoinCardAnalytics (upval)
            -- upvalues: GameJoinCardButtonAction (upval), u810 (val)
            if u1488 ~= "" then
                local v1 = {
                    friendId = u1488,
                    universeId = if universeId == "" then nil else universeId,
                    absolutePosition = homepageCarouselAbsolutePosition,
                    joinGameCardId = u45,
                }

                if a1 == viewProfileSourceValues.UserTile then
                    useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.OpenProfileFromUserTile, v1)
                elseif a1 == viewProfileSourceValues.ViewProfileButton then
                    useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.OpenProfileFromViewProfile, v1)
                end
            end

            u810()
        end,
        dependencyArray(u810, u1488, universeId, homepageCarouselAbsolutePosition)
    )

    if FFlagMobileGameJoinCardEDPFromTitle then
        useCallback_6 = React.useCallback
        v6 = {}
        v8 = universeId
        v9 = u84
        v6[1] = u4
        v6[2] = u8
        v6[3] = v8
        v6[4] = v9
        v6[5] = homepageCarouselAbsolutePosition
        v6[6] = u1488
        v6[7] = u48
        v6[8] = u54
        v6[9] = if not FFlagCoplayHistoryGameJoinCard then nil else rootPlaceId
        u823 = useCallback_6(
            function()
                -- Line: 497
                -- upvalues: FFlagCoplayHistoryGameJoinCard (upval), rootPlaceId (ref), u84 (ref), universeId (ref)
                -- upvalues: homepageCarouselAbsolutePosition (val), u54 (val), SetGamePlaySession (upval)
                -- upvalues: SessionType (upval), gameDetailReferral (upval), u48 (val), u1488 (val), u4 (val)
                -- upvalues: OpenGameDetails (upval), u8 (val)
                local rootPlaceId_2 = if not FFlagCoplayHistoryGameJoinCard then
                    u84 and u84.rootPlaceId
                else
                    rootPlaceId
                local v1 = if rootPlaceId_2 == nil then
                    universeId
                else
                    if tostring(rootPlaceId_2) == "" then universeId else tostring(rootPlaceId_2)
                local v2 = homepageCarouselAbsolutePosition or 0

                if u54 then
                    SetGamePlaySession(u54, SessionType.StructuralIdentifier.GameDetailSource, false)
                end

                gameDetailReferral(
                    u48,
                    "home",
                    {
                        ad = "no",
                        pg = "home",
                        rowOnPage = 1,
                        tis = 1,
                        friendId = u1488,
                        pid = v1,
                        pos = v2,
                        sortPos = v2,
                        universeId = universeId,
                    }
                )

                u4(OpenGameDetails(universeId, u8))
            end,
            v6
        )
    elseif not FFlagMobileGameJoinCardEDPFromThumbnail then
        u823 = nil
    else
        useCallback_6 = React.useCallback
        v6 = {}
        v8 = universeId
        v9 = u84
        v6[1] = u4
        v6[2] = u8
        v6[3] = v8
        v6[4] = v9
        v6[5] = homepageCarouselAbsolutePosition
        v6[6] = u1488
        v6[7] = u48
        v6[8] = u54
        v6[9] = if not FFlagCoplayHistoryGameJoinCard then nil else rootPlaceId
        u823 = useCallback_6(
            function()
                -- Line: 497
                -- upvalues: FFlagCoplayHistoryGameJoinCard (upval), rootPlaceId (ref), u84 (ref), universeId (ref)
                -- upvalues: homepageCarouselAbsolutePosition (val), u54 (val), SetGamePlaySession (upval)
                -- upvalues: SessionType (upval), gameDetailReferral (upval), u48 (val), u1488 (val), u4 (val)
                -- upvalues: OpenGameDetails (upval), u8 (val)
                local rootPlaceId_2 = if not FFlagCoplayHistoryGameJoinCard then
                    u84 and u84.rootPlaceId
                else
                    rootPlaceId
                local v1 = if rootPlaceId_2 == nil then
                    universeId
                else
                    if tostring(rootPlaceId_2) == "" then universeId else tostring(rootPlaceId_2)
                local v2 = homepageCarouselAbsolutePosition or 0

                if u54 then
                    SetGamePlaySession(u54, SessionType.StructuralIdentifier.GameDetailSource, false)
                end

                gameDetailReferral(
                    u48,
                    "home",
                    {
                        ad = "no",
                        pg = "home",
                        rowOnPage = 1,
                        tis = 1,
                        friendId = u1488,
                        pid = v1,
                        pos = v2,
                        sortPos = v2,
                        universeId = universeId,
                    }
                )

                u4(OpenGameDetails(universeId, u8))
            end,
            v6
        )
    end

    if FFlagMobileGameJoinCardEDPFromTitle then
        v7 = {u823, universeId, u1488, homepageCarouselAbsolutePosition, u45}
        v5 = React.useCallback(
            function(a1)
                -- Line: 538
                -- upvalues: u1488 (val), universeId (ref), homepageCarouselAbsolutePosition (val), u45 (val)
                -- upvalues: viewEDPsourceValues (upval), GameJoinCardButtonAction (upval)
                -- upvalues: useGameJoinCardAnalytics (upval), u823 (val)
                if u1488 ~= "" then
                    local v1 = {
                        friendId = u1488,
                        universeId = if universeId == "" then nil else universeId,
                        absolutePosition = homepageCarouselAbsolutePosition,
                        joinGameCardId = u45,
                    }
                    local ViewExperienceDetailsFromThumbnail = if a1 ~= viewEDPsourceValues.Thumbnail then
                        if a1 ~= viewEDPsourceValues.Title then
                            nil
                        else
                            GameJoinCardButtonAction.ViewExperienceDetailsFromTitle
                    else
                        GameJoinCardButtonAction.ViewExperienceDetailsFromThumbnail

                    if ViewExperienceDetailsFromThumbnail then
                        useGameJoinCardAnalytics.logGameJoinCardButtonEvent(ViewExperienceDetailsFromThumbnail, v1)
                    end
                end

                if universeId ~= "" then
                    u823()
                end
            end,
            v7
        )
    elseif not FFlagMobileGameJoinCardEDPFromThumbnail then
        v5 = nil
    else
        v7 = {u823, universeId, u1488, homepageCarouselAbsolutePosition, u45}
        v5 = React.useCallback(
            function(a1)
                -- Line: 538
                -- upvalues: u1488 (val), universeId (ref), homepageCarouselAbsolutePosition (val), u45 (val)
                -- upvalues: viewEDPsourceValues (upval), GameJoinCardButtonAction (upval)
                -- upvalues: useGameJoinCardAnalytics (upval), u823 (val)
                if u1488 ~= "" then
                    local v1 = {
                        friendId = u1488,
                        universeId = if universeId == "" then nil else universeId,
                        absolutePosition = homepageCarouselAbsolutePosition,
                        joinGameCardId = u45,
                    }
                    local ViewExperienceDetailsFromThumbnail = if a1 ~= viewEDPsourceValues.Thumbnail then
                        if a1 ~= viewEDPsourceValues.Title then
                            nil
                        else
                            GameJoinCardButtonAction.ViewExperienceDetailsFromTitle
                    else
                        GameJoinCardButtonAction.ViewExperienceDetailsFromThumbnail

                    if ViewExperienceDetailsFromThumbnail then
                        useGameJoinCardAnalytics.logGameJoinCardButtonEvent(ViewExperienceDetailsFromThumbnail, v1)
                    end
                end

                if universeId ~= "" then
                    u823()
                end
            end,
            v7
        )
    end

    v6 = React.useCallback(
        function() -- Line: 562; upvalues: u794 (val), u1719 (val)
            u794()
            u1719.joinExperience()
        end,
        dependencyArray(u794, u1719)
    )
    v7 = React.useCallback(
        function()
            -- Line: 567
            -- upvalues: u1488 (val), useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval)
            -- upvalues: universeId (ref), homepageCarouselAbsolutePosition (val), u45 (val)
            -- upvalues: FFlagGameJoinCardChatEntryPoint (upval), u4 (val), EnteredChatFromEntryPoint (upval)
            -- upvalues: ChatEntryPointNames (upval), u51 (val), NotificationType (upval)
            if u1488 == "" then
                return
            end

            useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
                GameJoinCardButtonAction.Chat,
                {
                    friendId = u1488,
                    universeId = if universeId == "" then nil else universeId,
                    absolutePosition = homepageCarouselAbsolutePosition,
                    joinGameCardId = u45,
                }
            )

            if FFlagGameJoinCardChatEntryPoint then
                u4(EnteredChatFromEntryPoint(ChatEntryPointNames.GameJoinCard))
            end

            u51:BroadcastNotification(u1488, NotificationType.LAUNCH_CONVERSATION)
        end,
        dependencyArray(u1488, universeId, homepageCarouselAbsolutePosition, u8, u51, u4)
    )
    local v31 = nil
    v8 = false

    if FFlagJoinabilityCTARefactor then
        v8 = v4 == DataStatus.NotReady
        v9 = {}

        if v4 == DataStatus.Ready and v25 ~= nil then
            local resolveJoinCardActions = Actions.resolveJoinCardActions
            local v32 = {localized = v25, userId = u1488}
            v32.telemetry = {
                universeId = if universeId == "" then nil else universeId,
                absolutePosition = homepageCarouselAbsolutePosition,
                joinGameCardId = u45,
            }
            local v33 = {
                placeId = if not u84 or u84.placeId == nil then nil else tostring(u84.placeId),
            }
            v33.rootPlaceId = if not FFlagCoplayHistoryGameJoinCard then
                rootPlaceId
            else
                if not u84 or u84.rootPlaceId == nil then nil else tostring(u84.rootPlaceId)
            v32.presence = v33
            v32.experience = {
                isLoading = u1719.isLoading,
                isInExperience = u1719.isInExperience,
                joinExperience = u1719.joinExperience,
                playExperience = u1719.playExperience,
            }
            v32.eventIngest = u48
            v32.dispatch = u4
            v32.guiService = u51
            v32.navigation = u8
            v32.joinAgeCheckUpsellFlow = u1719.joinAgeCheckUpsellFlow
            v10 = resolveJoinCardActions(v24, v32)
            v32 = nil
            v33 = nil

            for i, j in v10, v32, v33 do
                if j.id ~= UserCtaAction.Chat or v14 then
                    if j.id == UserCtaAction.ViewProfile or j.id == UserCtaAction.Chat then
                        j.keepOpenOnActivate = true
                    end

                    table.insert(v9, j)
                end
            end
        end

        v31 = v9
    end

    local createElement = React.createElement
    v10 = {}
    v10.isNavigationFocused = v11
    v10.onClose = v13
    v10.onJoin = v6
    v10.onViewProfile = v29
    v10.onViewExperienceDetails = v5
    v10.onChat = v7
    v10.canUsePlatformChat = v14
    v10.userId = u1488
    v10.universeId = universeId
    v10.homepageCarouselAbsolutePosition = homepageCarouselAbsolutePosition
    v10.playerName = v1
    v10.experienceName = experienceName
    v10.bannerImageUrl = u1618.url
    v10.thumbnailImageUrl = v2
    v10.bannerVideoId = v3
    v10.bannerVideoPlaybackContext = videoPlaybackContext
    v10.isLoading = u1719.isLoading
    v10.isInExperience = u1719.isInExperience
    v10.ageCheckRequired = u1719.ageCheckRequired
    v10.onAgeCheckPressed = v28
    v10.wasPlayabilityCached = u1719.playabilityFromCache
    v10.actions = if not FFlagJoinabilityCTARefactor then {} else v31
    v10.areActionsLoading = if not FFlagJoinabilityCTARefactor then nil else v8
    v10.isCoplayInviteCard = if not FFlagCoplayHistoryGameJoinCard then
        nil
    else
        source == UniverseSource.Coplay

    return (createElement(MobileGameJoinCard, v10))
end