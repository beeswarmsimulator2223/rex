-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Hooks.useJoinUserInExperience
-- Decompile time: 17.76 ms

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local GameLaunch = require(Parent.GameLaunch)
local NavigationRodux = require(Parent.NavigationRodux)
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local Games = require(SocialExperienceJoin.Rodux.Games)
local EventNames = require(SocialExperienceJoin.Analytics.EventNames)
local JoinExperienceStatus = require(SocialExperienceJoin.Analytics.JoinExperienceStatus)
local initializeSocialExperienceJoinAnalytics = require(SocialExperienceJoin.Analytics.initializeSocialExperienceJoinAnalytics)
local Constants = require(SocialExperienceJoin.Common.Constants)
local NetworkingGames = require(SocialExperienceJoin.Networking.NetworkingGames)
local myRoduxNetworking = require(SocialExperienceJoin.Networking.myRoduxNetworking)
local useAgeCheckUpsellState = require(script.Parent.useAgeCheckUpsellState)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local PlayabilityStatus = Games.Enums.PlayabilityStatus
local NetworkStatus = myRoduxNetworking.Enum.NetworkStatus
local LaunchGame = GameLaunch.LaunchGame
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local AppSessionService = RoactServiceTags.AppSessionService
local useRoactService = RobloxAppHooks.useRoactService
local AppPage = RobloxAppEnums.AppPage
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppGame = RoactServiceTags.AppGame
local useLocalUserId = RobloxAppHooks.useLocalUserId
local FFlagProfilePlatformImproveGameDetailsAnalytics = require(Parent.SharedFlags).FFlagProfilePlatformImproveGameDetailsAnalytics
local FFlagGameJoinCardSourceAttribution = require(Parent.SharedFlags).FFlagGameJoinCardSourceAttribution
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local CentralOverlay = require(Parent.CentralOverlay)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local u129 = game:DefineFastFlag("SocialJoinPassPlaceIdToLaunch", false)
local u130 = {skipFetch = true}

return function(a1, a2)
    -- Line: 63
    -- upvalues: useDispatch (val), useRoactService (val), AppSessionService (val), AppGame (val), React (val)
    -- upvalues: initializeSocialExperienceJoinAnalytics (val), useLocalUserId (val), useGetPresenceByUserId (val)
    -- upvalues: u130 (val), useSelector (val), NetworkingGames (val), NetworkStatus (val), useAgeCheckUpsellState (val)
    -- upvalues: SetGamePlaySession (val), SessionType (val), EventNames (val), FFlagJoinabilityCTARefactor (val)
    -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (val), JoinExperienceStatus (val), Promise (val)
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val), CloseCentralOverlay (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val), PlayabilityStatus (val)
    -- upvalues: LaunchGame (val), u129 (val), FFlagGameJoinCardSourceAttribution (val), Constants (val)
    -- types: a1: string, a2: table
    local isLoading
    local u3 = useDispatch()
    local u6 = useRoactService(AppSessionService)
    local u9 = useRoactService(AppGame)
    local u14 = React.useMemo(
        function() -- Line: 83; upvalues: initializeSocialExperienceJoinAnalytics (upval), a2 (val)
            return initializeSocialExperienceJoinAnalytics(a2.analyticProps)
        end,
        {}
    )
    local u16 = useLocalUserId()
    local u20 = useGetPresenceByUserId(a1, u130)
    local u23 = useSelector(function(a1)
        -- Line: 90
        -- upvalues: a2 (val), u20 (val), NetworkingGames (upval), NetworkStatus (upval)
        local v1
        local presence = if not a2.presence then u20 else a2.presence
        local v2 = if not presence or not presence.universeId then
            ""
        else
            tostring(presence.universeId)
        local v3 = false

        if v2 ~= "" then
            v1 = true

            if (NetworkingGames.GetExperiencesPlayabilityStatus.getStatus(a1, v2))
                ~= NetworkStatus.Fetching then
                v1 = true

                if (NetworkingGames.GetExperiencesDetails.getStatus(a1, v2))
                    ~= NetworkStatus.Fetching then
                    v1 = (NetworkingGames.GetExperiencesProductInfo.getStatus(a1, v2))
                        == NetworkStatus.Fetching
                end
            end

            v3 = v1
        end

        v1 = {}
        v1.universeId = v2
        v1.presenceType = if not presence then
            ""
        else
            if not presence.userPresenceType then "" else presence.userPresenceType
        v1.lastLocation = if not presence then
            nil
        else
            if not presence.lastLocation then nil else presence.lastLocation
        v1.placeId = if not presence or not presence.placeId then
            ""
        else
            tostring(presence.placeId)
        v1.rootPlaceId = if not presence or not presence.rootPlaceId then
            ""
        else
            tostring(presence.rootPlaceId)
        v1.gameId = if not presence or not presence.gameId then
            ""
        else
            tostring(presence.gameId)
        v1.isLoading = v3

        return v1
    end)
    local u27 = useAgeCheckUpsellState(u23.universeId, a2.onAgeCheckCompletion)
    local useCallback = React.useCallback
    local v1 = {
        u3,
        u23.universeId,
        u23.placeId,
        u23.rootPlaceId,
        u23.gameId,
        u23.lastLocation,
        a1,
        u16,
        u14,
        u6,
        u9,
        a2.isHomePageCarousel,
        a2.homepageCarouselAbsolutePosition,
        a2.analyticProps,
        a2.openGameDetailsPeekViewClosed,
        a2.onBeforeJoin,
        if not FFlagGameJoinCardSourceAttribution then nil else a2.joinAttemptOrigin,
        u27,
    }
    local u57 = useCallback(
        function(a1_2)
            -- Line: 120
            -- upvalues: u3 (val), NetworkingGames (upval), SetGamePlaySession (upval), u6 (val), SessionType (upval)
            -- upvalues: u14 (val), EventNames (upval), u23 (val), a1 (val), u16 (val)
            -- upvalues: FFlagJoinabilityCTARefactor (upval), a2 (val)
            -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval), JoinExperienceStatus (upval)
            -- upvalues: Promise (upval), SetCentralOverlay (upval), CentralOverlayType (upval)
            -- upvalues: CloseCentralOverlay (upval), u27 (val), AppPage (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), NavigateDown (upval), PlayabilityStatus (upval), LaunchGame (upval)
            -- upvalues: u129 (upval), u9 (val), FFlagGameJoinCardSourceAttribution (upval), Constants (upval)
            -- types: a1_2: boolean
            local function v1(a1) -- Line: 121; upvalues: u3 (upval), NetworkingGames (upval); types: a1: string
                return u3(
                    NetworkingGames.GetExperiencesDetails.API({a1})
                )
            end

            local function u2(a1) -- Line: 125; upvalues: u3 (upval), NetworkingGames (upval); types: a1: string
                return u3(
                    NetworkingGames.GetExperiencesProductInfo.API({a1})
                )
            end

            local function v2(a1_3)
                -- Line: 129
                -- upvalues: SetGamePlaySession (upval), u6 (upval), SessionType (upval), u14 (upval)
                -- upvalues: EventNames (upval), u23 (upval), a1 (upval), u16 (upval)
                -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (val), a2 (upval)
                -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval)
                return function(a1_4)
                    -- Line: 130
                    -- upvalues: SetGamePlaySession (upval), u6 (upval), SessionType (upval), u14 (upval)
                    -- upvalues: EventNames (upval), u23 (upval), a1 (upval), u16 (upval), a1_3 (val)
                    -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (upval), a2 (upval)
                    -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval)
                    -- types: a1_4: string?
                    SetGamePlaySession(u6, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)

                    u14.fireAnalyticsEvent(
                        EventNames.JoinExperience,
                        {
                            placeId = u23.placeId,
                            rootPlaceId = u23.rootPlaceId,
                            gameInstanceId = u23.gameId,
                            profileUserId = a1,
                            uid = u16,
                            joinAttemptId = a1_4,
                            status = a1_3,
                            followUser = if not FFlagJoinabilityCTARefactor then nil else tostring(a1_2),
                            isHomePageCarousel = a2.isHomePageCarousel or false,
                            absolutePosition = a2.homepageCarouselAbsolutePosition,
                            friendId = if not FFlagProfilePlatformImproveGameDetailsAnalytics then nil else a1,
                        }
                    )
                end
            end

            local function u4()
                -- Line: 152
                -- upvalues: JoinExperienceStatus (upval), SetGamePlaySession (upval), u6 (upval), SessionType (upval)
                -- upvalues: u14 (upval), EventNames (upval), u23 (upval), a1 (upval), u16 (upval)
                -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (val), a2 (upval)
                -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval), Promise (upval), u3 (upval)
                -- upvalues: NetworkingGames (upval), u2 (val), SetCentralOverlay (upval), CentralOverlayType (upval)
                -- upvalues: CloseCentralOverlay (upval), u27 (upval)
                local PurchaseRequired = JoinExperienceStatus.PurchaseRequired
                ;(function(a1_3)
                    -- Line: 130
                    -- upvalues: SetGamePlaySession (upval), u6 (upval), SessionType (upval), u14 (upval)
                    -- upvalues: EventNames (upval), u23 (upval), a1 (upval), u16 (upval), PurchaseRequired (val)
                    -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (upval), a2 (upval)
                    -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval)
                    -- types: a1_3: string?
                    SetGamePlaySession(u6, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)

                    u14.fireAnalyticsEvent(
                        EventNames.JoinExperience,
                        {
                            placeId = u23.placeId,
                            rootPlaceId = u23.rootPlaceId,
                            gameInstanceId = u23.gameId,
                            profileUserId = a1,
                            uid = u16,
                            joinAttemptId = a1_3,
                            status = PurchaseRequired,
                            followUser = if not FFlagJoinabilityCTARefactor then nil else tostring(a1_2),
                            isHomePageCarousel = a2.isHomePageCarousel or false,
                            absolutePosition = a2.homepageCarouselAbsolutePosition,
                            friendId = if not FFlagProfilePlatformImproveGameDetailsAnalytics then nil else a1,
                        }
                    )
                end)()

                local all = Promise.all
                local universeId = u23.universeId

                ;(all(
                    u3(
                        NetworkingGames.GetExperiencesDetails.API({universeId})
                    ),
                    u2(u23.universeId)
                )):andThen(function()
                    -- Line: 160
                    -- upvalues: u23 (upval), u3 (upval), SetCentralOverlay (upval), CentralOverlayType (upval)
                    -- upvalues: CloseCentralOverlay (upval), u27 (upval)
                    local v1 = u23.lastLocation or ""
                    local v2 = string.format("rbxthumb://type=GameIcon&id=%s&w=150&h=150", u23.universeId)

                    u3(
                        SetCentralOverlay(
                            CentralOverlayType.UnifiedProductPurchaseModal,
                            {
                                productPayload = {
                                    kind = "Experience",
                                    universeId = u23.universeId,
                                    experienceName = v1,
                                    experienceIconUrl = v2,
                                },
                                purchaseCallbacks = {
                                    onFlowComplete = function() -- Line: 173; upvalues: u3 (upval), CloseCentralOverlay (upval)
                                        u3(CloseCentralOverlay())
                                    end,
                                    onPurchaseSuccess = function() -- Line: 176; upvalues: u27 (upval)
                                        if u27 then
                                            u27.refetchPlayability()
                                        end
                                    end,
                                },
                                purchaseAnalyticsMetadata = {surface = "JoinUserInExperience"},
                            }
                        )
                    )
                end)
            end

            local function u5()
                -- Line: 189
                -- upvalues: JoinExperienceStatus (upval), SetGamePlaySession (upval), u6 (upval), SessionType (upval)
                -- upvalues: u14 (upval), EventNames (upval), u23 (upval), a1 (upval), u16 (upval)
                -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (val), a2 (upval)
                -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval), AppPage (upval)
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u3 (upval)
                -- upvalues: NavigateDown (upval)
                local Unable = JoinExperienceStatus.Unable
                ;(function(a1_3)
                    -- Line: 130
                    -- upvalues: SetGamePlaySession (upval), u6 (upval), SessionType (upval), u14 (upval)
                    -- upvalues: EventNames (upval), u23 (upval), a1 (upval), u16 (upval), Unable (val)
                    -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (upval), a2 (upval)
                    -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval)
                    -- types: a1_3: string?
                    SetGamePlaySession(u6, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)

                    u14.fireAnalyticsEvent(
                        EventNames.JoinExperience,
                        {
                            placeId = u23.placeId,
                            rootPlaceId = u23.rootPlaceId,
                            gameInstanceId = u23.gameId,
                            profileUserId = a1,
                            uid = u16,
                            joinAttemptId = a1_3,
                            status = Unable,
                            followUser = if not FFlagJoinabilityCTARefactor then nil else tostring(a1_2),
                            isHomePageCarousel = a2.isHomePageCarousel or false,
                            absolutePosition = a2.homepageCarouselAbsolutePosition,
                            friendId = if not FFlagProfilePlatformImproveGameDetailsAnalytics then nil else a1,
                        }
                    )
                end)(JoinExperienceStatus.Unable)

                local v1 = {
                    name = AppPage.SocialUnableToJoinExperience,
                    detail = u23.universeId,
                    extraProps = {
                        userId = a1,
                        analyticProps = a2.analyticProps,
                        openGameDetailsPeekViewClosed = a2.openGameDetailsPeekViewClosed,
                    },
                }

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                    return
                end

                u3(NavigateDown(v1))
            end

            local universeId = u23.universeId

            ;(((function(a1)
                -- Line: 211
                -- upvalues: u27 (upval), Promise (upval), u3 (upval), NetworkingGames (upval)
                -- types: a1: string
                if u27 and u27.cachedPlayabilityStatus then
                    return Promise.resolve(u27.cachedPlayabilityStatus)
                end

                return u3(
                    NetworkingGames.GetExperiencesPlayabilityStatus.API({a1})
                ):andThen(function(a1) -- Line: 216
                    return a1.responseBody[1].playabilityStatus
                end)
            end)(universeId)):andThen(function(a1_3)
                -- Line: 223
                -- upvalues: PlayabilityStatus (upval), u4 (val), a2 (upval), JoinExperienceStatus (upval)
                -- upvalues: SetGamePlaySession (upval), u6 (upval), SessionType (upval), u14 (upval)
                -- upvalues: EventNames (upval), u23 (upval), a1 (upval), u16 (upval)
                -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (val)
                -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval), LaunchGame (upval), u129 (upval)
                -- upvalues: u9 (upval), FFlagGameJoinCardSourceAttribution (upval), Constants (upval), u27 (upval)
                -- upvalues: u5 (val)
                if a1_3 == PlayabilityStatus.PurchaseRequired.rawValue() then
                    u4()
                    return
                end

                if a1_3 ~= PlayabilityStatus.Playable.rawValue() then
                    if u27 and u27.ageCheckRequired then
                        u27.joinAgeCheckUpsellFlow()
                        return
                    end

                    u5()

                    return
                end

                if a2.onBeforeJoin then
                    a2.onBeforeJoin()
                end

                local Success = JoinExperienceStatus.Success

                local function v1(a1_3)
                    -- Line: 130
                    -- upvalues: SetGamePlaySession (upval), u6 (upval), SessionType (upval), u14 (upval)
                    -- upvalues: EventNames (upval), u23 (upval), a1 (upval), u16 (upval), Success (val)
                    -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (upval), a2 (upval)
                    -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval)
                    -- types: a1_3: string?
                    SetGamePlaySession(u6, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)

                    u14.fireAnalyticsEvent(
                        EventNames.JoinExperience,
                        {
                            placeId = u23.placeId,
                            rootPlaceId = u23.rootPlaceId,
                            gameInstanceId = u23.gameId,
                            profileUserId = a1,
                            uid = u16,
                            joinAttemptId = a1_3,
                            status = Success,
                            followUser = if not FFlagJoinabilityCTARefactor then nil else tostring(a1_2),
                            isHomePageCarousel = a2.isHomePageCarousel or false,
                            absolutePosition = a2.homepageCarouselAbsolutePosition,
                            friendId = if not FFlagProfilePlatformImproveGameDetailsAnalytics then nil else a1,
                        }
                    )
                end

                local v2 = LaunchGame
                local rootPlaceId = if not FFlagJoinabilityCTARefactor then
                    if not u129 then nil else if u23.placeId == "" then nil else u23.placeId
                else
                    if a1_2 then
                        if not u129 then nil else if u23.placeId == "" then nil else u23.placeId
                    else
                        u23.rootPlaceId
                local joinAttemptOrigin = FFlagGameJoinCardSourceAttribution and a2.joinAttemptOrigin
                    or Constants.AnalyticsContext.PeopleListInHomePage

                v2(
                    rootPlaceId,
                    nil,
                    if not a1_2 then nil else {userId = a1},
                    u9,
                    joinAttemptOrigin,
                    v1
                )
            end)):catch(function()
                -- Line: 253
                -- upvalues: JoinExperienceStatus (upval), SetGamePlaySession (upval), u6 (upval), SessionType (upval)
                -- upvalues: u14 (upval), EventNames (upval), u23 (upval), a1 (upval), u16 (upval)
                -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (val), a2 (upval)
                -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval)
                local Failure = JoinExperienceStatus.Failure
                ;(function(a1_3)
                    -- Line: 130
                    -- upvalues: SetGamePlaySession (upval), u6 (upval), SessionType (upval), u14 (upval)
                    -- upvalues: EventNames (upval), u23 (upval), a1 (upval), u16 (upval), Failure (val)
                    -- upvalues: FFlagJoinabilityCTARefactor (upval), a1_2 (upval), a2 (upval)
                    -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval)
                    -- types: a1_3: string?
                    SetGamePlaySession(u6, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)

                    u14.fireAnalyticsEvent(
                        EventNames.JoinExperience,
                        {
                            placeId = u23.placeId,
                            rootPlaceId = u23.rootPlaceId,
                            gameInstanceId = u23.gameId,
                            profileUserId = a1,
                            uid = u16,
                            joinAttemptId = a1_3,
                            status = Failure,
                            followUser = if not FFlagJoinabilityCTARefactor then nil else tostring(a1_2),
                            isHomePageCarousel = a2.isHomePageCarousel or false,
                            absolutePosition = a2.homepageCarouselAbsolutePosition,
                            friendId = if not FFlagProfilePlatformImproveGameDetailsAnalytics then nil else a1,
                        }
                    )
                end)()
            end)
        end,
        v1
    )
    local v2 = {u57}
    local u63 = React.useCallback(
        function() -- Line: 280; upvalues: u57 (val)
            u57(true)
        end,
        v2
    )
    local u72 = nil

    if FFlagJoinabilityCTARefactor then
        local v3 = {u57}
        u72 = React.useCallback(
            function() -- Line: 286; upvalues: u57 (val)
                u57(false)
            end,
            v3
        )
    end

    local u79 = if not u23.presenceType then
        false
    else
        if not u23.lastLocation then false else not (u23.universeId == "")

    if not u27 then
        isLoading = u23.isLoading
    else
        isLoading = u23.isLoading

        if not isLoading then
            isLoading = not u27.playabilityChecked

            if not isLoading then
                isLoading = u27.pendingParentalControlsResolution
            end
        end
    end

    return (React.useMemo(
        function()
            -- Line: 304
            -- upvalues: u63 (val), FFlagJoinabilityCTARefactor (upval), u72 (ref), u27 (val), u79 (val)
            -- upvalues: isLoading (val)
            return {
                joinExperience = u63,
                playExperience = if not FFlagJoinabilityCTARefactor then nil else u72,
                joinAgeCheckUpsellFlow = if not u27 then
                    function() -- Line: 310
                    end
                else
                    u27.joinAgeCheckUpsellFlow,
                ageCheckRequired = if not u27 then false else u27.ageCheckRequired,
                cachedPlayabilityStatus = if not u27 then nil else u27.cachedPlayabilityStatus,
                playabilityFromCache = if not u27 then false else u27.playabilityFromCache,
                isInExperience = u79,
                isLoading = isLoading,
            }
        end,
        {
            u63,
            if not FFlagJoinabilityCTARefactor then nil else u72,
            u79,
            isLoading,
            u27,
            u79,
        }
    ))
end