-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.DesktopGameJoinCard.DesktopGameJoinCardContainer
-- Decompile time: 31.08 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local GameDetail = require(Parent.GameDetail)
local DataHydration = require(Parent.DataHydration)
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SocialCommon = require(Parent.SocialCommon)
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local EnteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local SocialExperienceJoin = require(Parent.SocialExperienceJoin)
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local gameDetailReferral = DiscoveryAnalytics.Events.gameDetailReferral
local PeopleListInHomePage = DiscoveryAnalytics.Constants.Context.PeopleListInHomePage
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local NotificationType = RobloxAppEnums.NotificationType
local RoactServiceTags = require(Parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local AppSessionService = RoactServiceTags.AppSessionService
local AppGuiService = RoactServiceTags.AppGuiService
local SetGamePlaySession = require(Parent.RobloxAppSessionization).SetGamePlaySession
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local useDeviceType = RobloxAppHooks.useDeviceType
local ContentProvider = game:GetService("ContentProvider")
local DesktopGameJoinCard = require(script.Parent.DesktopGameJoinCard)
local GamepadJoinFocusBehavior = require(script.Parent.GamepadJoinFocusBehavior)
local OpenGameDetails = GameDetail.OpenGameDetails
local useNavigation = require(Parent.Navigation).useNavigation
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local Hooks = require(Parent.RoactUtils).Hooks
local dependencyArray = Hooks.dependencyArray
local useDispatch = Hooks.RoactRodux.useDispatch
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience
local usePreferredInput = Responsive.usePreferredInput
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local SharedFlags = require(Parent.SharedFlags)
local FFlagDesktopGameJoinCardGamepadSupport = SharedFlags.FFlagDesktopGameJoinCardGamepadSupport
local FFlagConsoleOpenGameJoinCard = SharedFlags.FFlagConsoleOpenGameJoinCard
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local FFlagEnableOnScreenAPIIntegration = SharedFlags.FFlagEnableOnScreenAPIIntegration
local FFlagSocialCarouselInGamePlayIcon = SharedFlags.FFlagSocialCarouselInGamePlayIcon
local FFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local FFlagSocialPlayIarcRatingLogo = SharedFlags.FFlagSocialPlayIarcRatingLogo
local FFlagJoinUserCTAsIxpEnabled = SharedFlags.FFlagJoinUserCTAsIxpEnabled
local FStringJoinUserCTAsIxpLayer = SharedFlags.FStringJoinUserCTAsIxpLayer
local FFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard
local FFlagGameJoinCardSourceAttribution = SharedFlags.FFlagGameJoinCardSourceAttribution
local IXPServiceWrapper = if not FFlagJoinUserCTAsIxpEnabled then
    nil
else
    require(Parent.IXPServiceWrapper).IXPServiceWrapper
local FFlagGameJoinCardChatEntryPoint = require(GameJoinCard.Flags.FFlagGameJoinCardChatEntryPoint)
local useIsRouteOnScreen = if not FFlagEnableOnScreenAPIIntegration then
    nil
else
    require(Parent.RobloxAppNavigation).useIsRouteOnScreen
local getPlatformFriendsService = require(GameJoinCard.Utils.getPlatformFriendsService)
local AnalyticsConstants = require(script.Parent.Parent.Parent.Analytics.AnalyticsConstants)
local GameJoinCardButtonAction = AnalyticsConstants.GameJoinCardButtonAction
local GameJoinCardSurface = AnalyticsConstants.GameJoinCardSurface
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local useGameJoinCardAnalytics = require(script.Parent.Parent.Parent.Analytics.useGameJoinCardAnalytics)
local useAgeCheckUpsellAnalytics = require(script.Parent.Parent.Parent.Analytics.useAgeCheckUpsellAnalytics)
local useAgeCheckCompletionLogger = useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local useAgeCheckPressLogger = useAgeCheckUpsellAnalytics.useAgeCheckPressLogger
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

return function(a1)
    -- Line: 149
    -- upvalues: useDispatch (val), useNavigation (val), FFlagEnableOnScreenAPIIntegration (val)
    -- upvalues: useIsRouteOnScreen (val), useNavigationFocus (val), React (val), FFlagCoplayHistoryGameJoinCard (val)
    -- upvalues: resolveGameJoinCardUniverse (val), useExperienceDetails (val), UniverseSource (val), getRbxThumb (val)
    -- upvalues: ThumbnailType (val), ThumbnailSize (val), ContentProvider (val), FFlagSocialPlayIarcRatingLogo (val)
    -- upvalues: FFlagSocialCarouselInGamePlayIcon (val), useJoinUserInExperience (val)
    -- upvalues: FFlagGameJoinCardSourceAttribution (val), useAgeCheckCompletionLogger (val)
    -- upvalues: useAgeCheckPressLogger (val), FFlagJoinabilityCTARefactor (val), useJoinUserActions (val)
    -- upvalues: useLocalization (val), Actions (val), useLogActionsResolveTime (val), GameJoinCardSurface (val)
    -- upvalues: DataStatus (val), containsAction (val), UserCtaAction (val), HttpService (val)
    -- upvalues: FFlagJoinUserCTAsIxpEnabled (val), IXPServiceWrapper (val), FStringJoinUserCTAsIxpLayer (val)
    -- upvalues: useGameJoinCardAnalytics (val), dependencyArray (val), usePreferredInput (val)
    -- upvalues: FFlagDesktopGameJoinCardGamepadSupport (val), useDeviceType (val), Responsive (val)
    -- upvalues: RobloxAppEnums (val), getPlatformFriendsService (val), useAppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FFlagConsoleOpenGameJoinCard (val), useRoactService (val)
    -- upvalues: AppEventIngestService (val), AppSessionService (val), AppGuiService (val), useAppPolicy (val)
    -- upvalues: gamePlayIntent (val), PeopleListInHomePage (val), SetGamePlaySession (val), SessionType (val)
    -- upvalues: gameDetailReferral (val), OpenGameDetails (val), viewEDPsourceValues (val)
    -- upvalues: GameJoinCardButtonAction (val), viewProfileSourceValues (val), FFlagEnableSplitPane (val)
    -- upvalues: AppPage (val), FFlagGameJoinCardChatEntryPoint (val), EnteredChatFromEntryPoint (val)
    -- upvalues: ChatEntryPointNames (val), NotificationType (val), DesktopGameJoinCard (val)
    -- upvalues: GamepadJoinFocusBehavior (val)
    -- types: a1: table
    local experienceUtilities, u291, v1, v2, v3, v4, v5, v6, v7, v8
    local u907 = useDispatch()
    local u911 = useNavigation()
    local u1166 = if not FFlagEnableOnScreenAPIIntegration then
        useNavigationFocus() ~= false
    else
        useIsRouteOnScreen()
    local v9, v10 = React.useState(nil)
    local u947 = v9
    local u20 = v10
    local layoutOrder = a1.layoutOrder
    local playerName = a1.playerName
    local platformName = a1.platformName
    local presence = a1.presence
    local universeId = tostring(presence.universeId)
    local source = nil

    if FFlagCoplayHistoryGameJoinCard then
        local v11 = resolveGameJoinCardUniverse(a1.isCoplayInviteCard, a1.universeId, presence.userPresenceType, presence.universeId)
        universeId = v11.universeId
        source = v11.source
    end

    local lastLocation = presence.lastLocation
    local isLoading = nil
    local rootPlaceId = if not FFlagCoplayHistoryGameJoinCard then nil else presence.rootPlaceId

    if FFlagCoplayHistoryGameJoinCard then
        local v12 = useExperienceDetails(if source ~= UniverseSource.Coplay then nil else universeId)

        if source == UniverseSource.Coplay then
            lastLocation = v12.name or ""
            isLoading = v12.isLoading
            rootPlaceId = v12.rootPlaceId
        end
    end

    local v13 = {universeId}
    local u1142 = React.useMemo(
        function()
            -- Line: 186
            -- upvalues: getRbxThumb (upval), ThumbnailType (upval), universeId (ref), ThumbnailSize (upval)
            return getRbxThumb(ThumbnailType.GameIcon, universeId, ThumbnailSize.Small)
        end,
        v13
    )
    local v14, u77 = React.useState(Enum.AssetFetchStatus.None)
    local v15 = {u1142}

    React.useEffect(
        function() -- Line: 190; upvalues: u77 (val), ContentProvider (upval), u1142 (val)
            u77(ContentProvider:GetAssetFetchStatus(u1142))
        end,
        v15
    )

    v15 = {u1142}
    React.useEffect(
        function() -- Line: 193; upvalues: ContentProvider (upval), u1142 (val), u77 (val)
            local u8 = (ContentProvider:GetAssetFetchStatusChangedSignal(u1142)):Connect(u77)
            return function() -- Line: 196; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        v15
    )

    local joinSource = if not FFlagSocialPlayIarcRatingLogo then nil else a1.joinSource

    if not FFlagSocialPlayIarcRatingLogo then
        v1 = nil
    else
        v2 = {joinSource}
        v1 = React.useMemo(
            function() -- Line: 203; upvalues: joinSource (val)
                if joinSource == nil then
                    return nil
                end

                return {context = joinSource.surface, subpage = joinSource.subpage}
            end,
            v2
        )
    end

    if not FFlagSocialCarouselInGamePlayIcon or not a1.experienceUtilities then
        local userId = a1.userId
        v3 = {
            isHomePageCarousel = if not FFlagSocialPlayIarcRatingLogo then true else joinSource == nil,
            analyticProps = v1,
        }
        v3.joinAttemptOrigin = if not FFlagGameJoinCardSourceAttribution then
            nil
        else
            if joinSource == nil then nil else joinSource.surface
        v3.homepageCarouselAbsolutePosition = a1.homepageCarouselAbsolutePosition
        v3.presence = a1.presence
        v3.onAgeCheckCompletion = useAgeCheckCompletionLogger(universeId)
        experienceUtilities = useJoinUserInExperience(userId, v3)
    else
        experienceUtilities = a1.experienceUtilities
    end

    v2 = useAgeCheckPressLogger({
        userId = a1.userId,
        universeId = universeId,
        absolutePosition = a1.homepageCarouselAbsolutePosition,
        joinGameCardId = u947,
        joinAgeCheckUpsellFlow = experienceUtilities.joinAgeCheckUpsellFlow,
    })
    v3 = nil
    local v16 = nil
    local v17 = nil

    if FFlagJoinabilityCTARefactor then
        local v18
        local v19 = ("%*:%*:%*:%*:%*"):format(tostring(presence.userPresenceType), tostring(presence.universeId), tostring(presence.placeId), tostring(presence.rootPlaceId), (tostring(experienceUtilities.ageCheckRequired)))
        local userId_2 = a1.userId
        v5 = false

        if a1.isOpen == true then
            v5 = u1166
        end

        v18, v4 = useJoinUserActions(userId_2, v5, v19)
        v3 = v18
        v16 = v4
        v17 = useLocalization(Actions.TextKeys)
    end

    v4 = false

    if a1.isOpen == true then
        v4 = u1166
    end

    useLogActionsResolveTime(if not FFlagJoinabilityCTARefactor then nil else v16, v4, GameJoinCardSurface.Desktop)

    if not FFlagJoinabilityCTARefactor then
        u291 = experienceUtilities.ageCheckRequired == true
    else
        u291 = false

        if v16 == DataStatus.Ready then
            u291 = containsAction(v3, UserCtaAction.UnlockExperience)
        end
    end

    local u295 = React.useRef(false)
    local v20 = if not FFlagCoplayHistoryGameJoinCard then nil else universeId

    React.useEffect(
        function()
            -- Line: 259
            -- upvalues: a1 (val), u1166 (val), u295 (val), HttpService (upval), u20 (ref)
            -- upvalues: FFlagJoinUserCTAsIxpEnabled (upval), IXPServiceWrapper (upval)
            -- upvalues: FStringJoinUserCTAsIxpLayer (upval), FFlagCoplayHistoryGameJoinCard (upval), universeId (ref)
            -- upvalues: useGameJoinCardAnalytics (upval)
            local v1 = false

            if a1.isOpen == true then
                v1 = u1166
            end

            if v1 and not u295.current then
                local v2 = HttpService:GenerateGUID(false)
                u20(v2)

                if FFlagJoinUserCTAsIxpEnabled then
                    IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringJoinUserCTAsIxpLayer)
                end

                local universeId_2 = if not FFlagCoplayHistoryGameJoinCard then
                    a1.presence.universeId
                else
                    universeId
                local logGameJoinCardPageLoaded = useGameJoinCardAnalytics.logGameJoinCardPageLoaded
                local v3 = {friendId = a1.userId}
                v3.universeId = if universeId_2 == nil then
                    nil
                else
                    if tostring(universeId_2) == "" then nil else tostring(universeId_2)
                v3.absolutePosition = a1.homepageCarouselAbsolutePosition
                v3.joinGameCardId = v2

                logGameJoinCardPageLoaded(v3)
            end

            u295.current = v1
        end,
        dependencyArray(a1.isOpen, u1166, a1.userId, a1.presence, a1.homepageCarouselAbsolutePosition, v20)
    )

    React.useEffect(
        function() -- Line: 290; upvalues: a1 (val), u1166 (val)
            if a1.isOpen and not u1166 then
                a1.onClose()
            end
        end,
        dependencyArray(u1166, a1)
    )

    React.useEffect(
        function()
            -- Line: 297
            -- upvalues: a1 (val), u1166 (val), u291 (val), useGameJoinCardAnalytics (upval), universeId (ref)
            local isOpen = a1.isOpen and u1166

            if isOpen and u291 then
                useGameJoinCardAnalytics.logJoinCardAgeCheckUpsellImpression({universeId = if universeId == "" then nil else universeId})
            end
        end,
        dependencyArray(a1.isOpen, u1166, u291, universeId)
    )

    v4 = true

    if universeId ~= "" then
        v4 = true

        if lastLocation ~= nil then
            v4 = true

            if lastLocation ~= "" then
                v4 = v14 == Enum.AssetFetchStatus.Loading
            end
        end
    end

    if FFlagCoplayHistoryGameJoinCard and source == UniverseSource.Coplay then
        v5 = true

        if universeId ~= "" then
            v5 = true

            if isLoading ~= true then
                v5 = v14 == Enum.AssetFetchStatus.Loading
            end
        end

        v4 = v5
    end

    v5 = usePreferredInput()
    local v21 = if not FFlagDesktopGameJoinCardGamepadSupport then nil else useDeviceType()
    local v22 = false

    if v5 == Responsive.Input.Directional then
        v22 = not (FFlagDesktopGameJoinCardGamepadSupport
            and v21 == RobloxAppEnums.DeviceType.Desktop)
    end

    local isConsole = if a1.isConsole == nil then v22 else a1.isConsole
    local platformProfileId = a1.platformProfileId
    v20 = {platformProfileId}
    local v23 = React.useCallback(
        function() -- Line: 326; upvalues: getPlatformFriendsService (upval), platformProfileId (val)
            if getPlatformFriendsService ~= nil and platformProfileId ~= nil and platformProfileId ~= "" then
                getPlatformFriendsService:ShowProfile(platformProfileId)
            end
        end,
        v20
    )
    v20 = {isAutoFocusRoot = false, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp}
    local v24 = false

    if a1.isFocused == true then
        v24 = u1166
    end

    v20.isFocusable = v24
    local u506 = useAppFocusRoot(v20)
    local u1418 = React.useRef(nil)
    local u520 = not (FFlagDesktopGameJoinCardGamepadSupport and not isConsole)

    if u520 then
        u520 = not (FFlagConsoleOpenGameJoinCard and isConsole)
    end

    local useCallback_2 = React.useCallback
    local v25 = {u506, a1.onCardGuiObjectChanged, u520}
    local v26 = useCallback_2(
        function(a1_2) -- Line: 344; upvalues: u1418 (val), u506 (val), u520 (val), a1 (val)
            u1418.current = a1_2

            if u506 and u520 then
                u506(a1_2)
            end

            if a1.onCardGuiObjectChanged then
                a1.onCardGuiObjectChanged(a1_2)
            end
        end,
        v25
    )
    local u845 = useRoactService(AppEventIngestService)
    local u903 = useRoactService(AppSessionService)
    local u996 = useRoactService(AppGuiService)
    local v27 = useAppPolicy(function(a1) -- Line: 358
        return a1.getCanUsePlatformChat()
    end)
    local v28 = nil
    local v29 = false

    if FFlagJoinabilityCTARefactor then
        v29 = v16 == DataStatus.NotReady
        local v30 = {}

        if v16 == DataStatus.Ready and v17 ~= nil then
            v6 = Actions.resolveJoinCardActions(
                v3,
                {
                    localized = v17,
                    userId = a1.userId,
                    telemetry = {
                        universeId = if universeId == "" then nil else universeId,
                        absolutePosition = a1.homepageCarouselAbsolutePosition,
                        joinGameCardId = u947,
                    },
                    presence = {
                        placeId = if presence.placeId == nil then nil else tostring(presence.placeId),
                        rootPlaceId = if presence.rootPlaceId == nil then nil else tostring(presence.rootPlaceId),
                    },
                    experience = {
                        isLoading = v4,
                        isInExperience = experienceUtilities.isInExperience,
                        joinExperience = experienceUtilities.joinExperience,
                        playExperience = experienceUtilities.playExperience,
                    },
                    eventIngest = u845,
                    dispatch = u907,
                    guiService = u996,
                    navigation = u911,
                    joinAgeCheckUpsellFlow = experienceUtilities.joinAgeCheckUpsellFlow,
                }
            )
            v7 = nil
            v8 = nil

            for i, j in v6, v7, v8 do
                if j.id ~= UserCtaAction.Chat or v27 then
                    table.insert(v30, j)
                end
            end
        end

        v28 = v30
    end

    local u850 = React.useCallback(
        function()
            -- Line: 401
            -- upvalues: a1 (val), presence (val), gamePlayIntent (upval), u845 (val), PeopleListInHomePage (upval)
            -- upvalues: HttpService (upval)
            local userId = a1.userId

            if userId == "" then
                return
            end

            local v1 = if presence.placeId == nil or tostring(presence.placeId) == "" then
                ""
            else
                tostring(presence.placeId)
            local v2 = tonumber(presence.rootPlaceId)

            if v1 ~= "" and v2 ~= nil then
                gamePlayIntent(
                    u845,
                    PeopleListInHomePage,
                    {
                        placeId = v1,
                        rootPlaceId = v2,
                        friendId = userId,
                        joinAttemptId = HttpService:GenerateGUID(false),
                    }
                )
            end
        end,
        dependencyArray(a1.userId, presence)
    )
    local v31 = if not FFlagCoplayHistoryGameJoinCard then nil else rootPlaceId
    local u935 = React.useCallback(
        function()
            -- Line: 422
            -- upvalues: universeId (ref), FFlagCoplayHistoryGameJoinCard (upval), rootPlaceId (ref), presence (val)
            -- upvalues: a1 (val), u903 (val), SetGamePlaySession (upval), SessionType (upval)
            -- upvalues: gameDetailReferral (upval), u845 (val), u907 (val), OpenGameDetails (upval), u911 (val)
            if universeId == "" then
                return
            end

            local rootPlaceId_2 = if not FFlagCoplayHistoryGameJoinCard then
                presence.rootPlaceId
            else
                rootPlaceId
            local v1 = if rootPlaceId_2 == nil then
                universeId
            else
                if tostring(rootPlaceId_2) == "" then universeId else tostring(rootPlaceId_2)
            local v2 = a1.homepageCarouselAbsolutePosition or 0

            if u903 then
                SetGamePlaySession(u903, SessionType.StructuralIdentifier.GameDetailSource, false)
            end

            gameDetailReferral(
                u845,
                "home",
                {
                    ad = "no",
                    pg = "home",
                    rowOnPage = 1,
                    tis = 1,
                    friendId = a1.userId,
                    pid = v1,
                    pos = v2,
                    sortPos = a1.layoutOrder,
                    universeId = universeId,
                }
            )

            u907(OpenGameDetails(universeId, u911))
        end,
        dependencyArray(u907, u911, universeId, presence, a1.homepageCarouselAbsolutePosition, a1.layoutOrder, a1.userId, v31)
    )
    v6 = React.useCallback(
        function(a1_2)
            -- Line: 460
            -- upvalues: universeId (ref), a1 (val), u947 (ref), viewEDPsourceValues (upval)
            -- upvalues: useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval), u935 (val)
            if universeId == "" then
                return
            end

            if a1.userId ~= "" then
                local v1 = {
                    friendId = a1.userId,
                    universeId = if universeId == "" then nil else universeId,
                    absolutePosition = a1.homepageCarouselAbsolutePosition,
                    joinGameCardId = u947,
                }

                if a1_2 == viewEDPsourceValues.Thumbnail then
                    useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.ViewExperienceDetailsFromThumbnail, v1)
                elseif a1_2 == viewEDPsourceValues.Title then
                    useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.ViewExperienceDetailsFromTitle, v1)
                end
            end

            u935()
        end,
        dependencyArray(u935, universeId, a1.userId, a1.homepageCarouselAbsolutePosition, u947)
    )
    v7 = React.useCallback(
        function()
            -- Line: 495
            -- upvalues: a1 (val), useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval), universeId (ref)
            -- upvalues: u947 (ref), u850 (val), experienceUtilities (val)
            if a1.userId ~= "" then
                useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
                    GameJoinCardButtonAction.JoinGame,
                    {
                        friendId = a1.userId,
                        universeId = if universeId == "" then nil else universeId,
                        absolutePosition = a1.homepageCarouselAbsolutePosition,
                        joinGameCardId = u947,
                    }
                )
            end

            u850()
            experienceUtilities.joinExperience()
            a1.onClose()
        end,
        dependencyArray(u850, experienceUtilities.joinExperience, a1.userId, universeId, a1.homepageCarouselAbsolutePosition, a1.onClose, u947)
    )
    v8 = React.useCallback(
        function(a1_2)
            -- Line: 520
            -- upvalues: a1 (val), universeId (ref), u947 (ref), viewProfileSourceValues (upval)
            -- upvalues: useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval)
            -- upvalues: FFlagEnableSplitPane (upval), u911 (val), AppPage (upval)
            if a1.userId ~= "" then
                local v1 = {
                    friendId = a1.userId,
                    universeId = if universeId == "" then nil else universeId,
                    absolutePosition = a1.homepageCarouselAbsolutePosition,
                    joinGameCardId = u947,
                }

                if a1_2 == viewProfileSourceValues.UserTile then
                    useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.OpenProfileFromUserTile, v1)
                elseif a1_2 == viewProfileSourceValues.ViewProfileButton then
                    useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.OpenProfileFromViewProfile, v1)
                end
            end

            ;(if not FFlagEnableSplitPane then u911.navigate else u911.push)(
                AppPage.ProfilePlatform,
                {detail = a1.userId}
            )

            a1.onClose()
        end,
        dependencyArray(u911, a1.userId, universeId, a1.homepageCarouselAbsolutePosition, a1.onClose, u947)
    )
    local v32 = React.useCallback(
        function()
            -- Line: 557
            -- upvalues: a1 (val), useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval), universeId (ref)
            -- upvalues: u947 (ref), FFlagGameJoinCardChatEntryPoint (upval), u907 (val)
            -- upvalues: EnteredChatFromEntryPoint (upval), ChatEntryPointNames (upval), u996 (val)
            -- upvalues: NotificationType (upval)
            if a1.userId == "" then
                return
            end

            useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
                GameJoinCardButtonAction.Chat,
                {
                    friendId = a1.userId,
                    universeId = if universeId == "" then nil else universeId,
                    absolutePosition = a1.homepageCarouselAbsolutePosition,
                    joinGameCardId = u947,
                }
            )

            if FFlagGameJoinCardChatEntryPoint then
                u907(EnteredChatFromEntryPoint(ChatEntryPointNames.GameJoinCard))
            end

            u996:BroadcastNotification(a1.userId, NotificationType.LAUNCH_CONVERSATION)
            a1.onClose()
        end,
        dependencyArray(a1.userId, universeId, a1.homepageCarouselAbsolutePosition, u996, a1.onClose, u947, u907)
    )
    local createElement = React.createElement
    local v33 = {layoutOrder = layoutOrder, playerName = playerName, experienceName = lastLocation}
    v33.universeId = if not FFlagSocialPlayIarcRatingLogo then nil else universeId
    v33.gameIconUrl = u1142
    v33.isLoading = v4
    v33.onJoin = v7
    v33.onViewExperienceDetails = v6
    v33.anchorRef = a1.anchorRef
    v33.isOpen = a1.isOpen and u1166
    v33.onClose = a1.onClose
    v33.isConsole = isConsole
    v33.consolePlatformLabel = platformName
    v33.focusRootRef = v26
    v33.ageCheckRequired = experienceUtilities.ageCheckRequired
    v33.onAgeCheckPressed = v2
    v33.onPlatformProfilePressed = if not isConsole then nil else v23
    v33.onChat = if isConsole then nil else if not v27 then nil else v32
    v33.onViewProfile = if isConsole then nil else v8
    v33.actions = if not FFlagJoinabilityCTARefactor then {} else v28
    v33.areActionsLoading = if not FFlagJoinabilityCTARefactor then nil else v29
    v33.isCoplayInviteCard = if not FFlagCoplayHistoryGameJoinCard then
        nil
    else
        source == UniverseSource.Coplay
    local v34 = createElement(DesktopGameJoinCard, v33)

    if a1.showGamepadJoinFocus then
        return (React.createElement(
            React.Fragment,
            nil,
            {
                GamepadJoinFocus = React.createElement(
                    GamepadJoinFocusBehavior,
                    {tileRef = a1.anchorRef, cardRef = u1418, joinExperience = v7}
                ),
                Card = v34,
            }
        ))
    end

    return v34
end