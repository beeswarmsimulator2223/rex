-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Components.PlayerContextualMenuContainer
-- Decompile time: 34.89 ms

local HttpService = game:GetService("HttpService")
local PlayerContextualMenu = script:FindFirstAncestor("PlayerContextualMenu")
local Parent = PlayerContextualMenu.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UserProfiles = require(Parent.UserProfiles)
local Url = require(Parent.Http).Url
local RoactRodux = require(Parent.RoactUtils).Hooks.RoactRodux
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ToastRodux = require(Parent.ToastRodux)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Navigation = require(Parent.Navigation)
local getCurrentRouteState = Navigation.getCurrentRouteState
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local AppSessionService = require(Parent.RoactServiceTags).AppSessionService
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local Dash = require(Parent.Dash)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local u75 = (require(Parent.Loggers)).Logger:new(script.Name)
local SharedFlags = require(Parent.SharedFlags)
local getFFlagAppChatPCMFixBlocking = SharedFlags.getFFlagAppChatPCMFixBlocking
local FFlagSocialPlayIarcRatingLogo = SharedFlags.FFlagSocialPlayIarcRatingLogo
local FFlagExperienceGuidelinesRatingDisplayStore = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local RecommendationContextType = require(Parent.FriendsRodux).config({keyPath = "PlayerContextualMenu.Friends"}).Enums.RecommendationContextType
local SocialCommon = require(Parent.SocialCommon)
local useRecommendationContextualInfoDisplay = SocialCommon.Hooks.useRecommendationContextualInfoDisplay
local useGetFullRatingIcon = if not FFlagSocialPlayIarcRatingLogo then
    nil
else
    if not FFlagExperienceGuidelinesRatingDisplayStore then
        nil
    else
        SocialCommon.Hooks.useGetFullRatingIcon

require(script.Parent.Types)

local getPresenceIcon = require(script.Parent.getPresenceIcon)
local getPresenceText = require(script.Parent.getPresenceText)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useDesignTokens = require(Parent.Style).useDesignTokens
local Analytics = require(PlayerContextualMenu.Analytics)
local setupFireEvent = Analytics.setupFireEvent
local EventNames = Analytics.EventNames
local AnalyticsService = Analytics.AnalyticsService
local Blocking = require(PlayerContextualMenu.Http.Blocking)
local PlayerContextualMenuComponent = require(PlayerContextualMenu.Components.PlayerContextualMenuComponent)
local useHttpRequest = require(script.Parent.HttpRequest.useHttpRequest)
local Enums = require(Parent.FriendsNetworking).Enums
local u167 = require(Parent.DataHydration).Friends.FriendsStore.get()
local FFlagUserProfileConsoleUseNewReportFlow = require(PlayerContextualMenu.Flags.FFlagUserProfileConsoleUseNewReportFlow)
local CloseCentralOverlay = nil
local u184 = nil
local u189 = nil

if FFlagUserProfileConsoleUseNewReportFlow then
    CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
    u184 = require(Parent.GenericAbuseReporting.AbuseVector)
    u189 = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
end

local u195 = game:DefineFastString("PlayerContextualMenuVendorImagePath", "rbxasset://textures/ui/Shell/Icons/PlatformLogo.png")
local FFlagUserBlockingApiPlayerContextMenuEnabled = require(PlayerContextualMenu.Flags.FFlagUserBlockingApiPlayerContextMenuEnabled)
local FFlagSkipBlockModal = require(Parent.SharedFlags).FFlagSkipBlockModal
local PlatformFriendsService = if not game:GetEngineFeature("PlatformFriendsService") then
    nil
else
    if not game:GetEngineFeature("PlatformFriendsProfile") then
        nil
    else
        game:GetService("PlatformFriendsService")

local function NO_OPT_CALLBACK() -- Line: 108
end

local function launchGameWithAnalytics(a1, a2, a3, a4, a5)
    -- Line: 110
    -- upvalues: SetGamePlaySession (val), SessionType (val), EventNames (val), HttpService (val)
    -- upvalues: DiscoveryAnalytics (val), AnalyticsService (val), ExperienceService (val)
    -- types: a2: string, a3: string, a5: userdata
    SetGamePlaySession(a5, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)

    a1(
        EventNames.JoinExperience,
        {profileUserId = a3}
    )

    local v1 = HttpService:GenerateGUID(false)
    DiscoveryAnalytics.Events.gamePlayIntent(
        AnalyticsService.EventStream,
        DiscoveryAnalytics.Constants.Context.PlayerContextualMenu,
        {
            friendId = a3,
            pageName = a2,
            placeId = if not a4 then nil else a4.locationPlaceId,
            rootPlaceId = if not a4 then nil else a4.locationRootPlaceId,
            joinAttemptId = v1,
        }
    )

    ExperienceService:LaunchExperience(
        {userId = a3, joinAttemptId = v1},
        "PlayerContextualMenu"
    )
end

local u255 = {enableExperienceCTAs = true}
u255.width = UDim.new(0, 400)
local u260 = {
    AcceptConnection = "Feature.Friends.Action.AcceptFriend",
    AddConnection = "Feature.Profile.Label.AddFriend",
    IgnoreConnectionRequest = "Feature.AddFriends.Action.IgnoreFriendRequest",
    RemoveConnection = "Feature.Friends.Action.Unfriend",
    Block = "Feature.Friends.Action.Block",
    Unblock = "Feature.Friends.Action.Unblock",
    Chat = "CommonUI.Features.Label.Chat",
    Join = "Feature.Chat.Drawer.Join",
    PendingRequest = "Feature.Friends.Action.PendingRequest",
    Report = "Feature.Catalog.Action.Report",
    ViewDetails = "Feature.Profile.Label.ViewDetails",
    ViewPlatformProfile = "Feature.Friends.Action.ViewPlatformProfile",
    ConnectionAdded = "Feature.Friends.Action.FriendAdded",
    ConnectionRequestSent = "Feature.Friends.Action.FriendRequestSent",
    ConnectionRemoved = "Feature.Friends.Action.FriendRemoved",
    FriendRequestIgnored = "Feature.AddFriends.Action.RequestIgnored",
    SomethingIsWrong = "Feature.Toast.NetworkingError.SomethingIsWrong",
    UserBlocked = "Feature.Profile.Action.UserBlocked",
}

return function(a1)
    -- Line: 200
    -- upvalues: Cryo (val), u255 (val), RoactRodux (val), RobloxAppHooks (val), Navigation (val)
    -- upvalues: AppSessionService (val), FFlagSocialPlayIarcRatingLogo (val), useLocalization (val), u260 (val)
    -- upvalues: ToastRodux (val), React (val), setupFireEvent (val), AnalyticsService (val), useHttpRequest (val)
    -- upvalues: Url (val), getFFlagAppChatPCMFixBlocking (val), FFlagUserBlockingApiPlayerContextMenuEnabled (val)
    -- upvalues: Blocking (val), u75 (val), useDesignTokens (val), UserProfiles (val), PlatformFriendsService (val)
    -- upvalues: RecommendationContextType (val), getPresenceIcon (val), getPresenceText (val)
    -- upvalues: useRecommendationContextualInfoDisplay (val), RobloxAppEnums (val), useGetFullRatingIcon (val)
    -- upvalues: EventNames (val), SetGamePlaySession (val), SessionType (val), DiscoveryAnalytics (val)
    -- upvalues: getCurrentRouteState (val), AppPage (val), Button (val), ButtonType (val)
    -- upvalues: launchGameWithAnalytics (val), FFlagUserProfileConsoleUseNewReportFlow (val), u189 (ref), u184 (ref)
    -- upvalues: CloseCentralOverlay (ref), FFlagSkipBlockModal (val), u167 (val), Images (val), u195 (val)
    -- upvalues: NO_OPT_CALLBACK (val), Dash (val), PlayerContextualMenuComponent (val)
    local u407, v1, v2
    local u6 = Cryo.Dictionary.union(u255, a1)
    local u9 = RoactRodux.useDispatch()
    local u12 = RobloxAppHooks.useLocalUserId()
    local u15 = Navigation.useNavigation()
    local u19 = RobloxAppHooks.useRoactService(AppSessionService)
    local v3 = if not FFlagSocialPlayIarcRatingLogo then nil else RobloxAppHooks.useDeviceType()
    local u27 = useLocalization(u260)
    local u28 = {isLocalized = true, toastMessage = u27.SomethingIsWrong}
    u28.toastType = ToastRodux.Enums.ToastType.NetworkingError
    local v4 = {u12}
    local u40 = React.useMemo(
        function() -- Line: 217; upvalues: setupFireEvent (upval), AnalyticsService (upval), u12 (val)
            return setupFireEvent({analytics = AnalyticsService, infoForAllEvents = {uid = u12}})
        end,
        v4
    )
    local u42 = useHttpRequest()
    local u46, u47 = React.useState({status = "NotStarted", isPlayable = false})
    local useEffect = React.useEffect
    local v5 = {(tostring(u6.subjectPresence))}

    useEffect(
        function() -- Line: 233; upvalues: u6 (val), u47 (val), u42 (val), Url (upval)
            if u6.subjectPresence and u6.subjectPresence.locationUniverseId then
                u47({status = "Fetching", isPlayable = false})

                ;((u42(Url.GAME_URL .. "v1/games/multiget-playability-status?universeIds=" .. u6.subjectPresence.locationUniverseId, "GET")):andThen(function(a1)
                    -- Line: 245
                    -- upvalues: u47 (upval)
                    if a1.responseBody and a1.responseBody[1] then
                        u47({status = "Finished", isPlayable = a1.responseBody[1].isPlayable})
                    end
                end)):catch(function(a1) -- Line: 253; upvalues: u47 (upval)
                    u47({status = "Failed", isPlayable = false})
                end)
            end
        end,
        v5
    )

    local u64 = nil

    if getFFlagAppChatPCMFixBlocking() then
        u64 = RoactRodux.useSelector(function(a1)
            -- Line: 265
            -- upvalues: FFlagUserBlockingApiPlayerContextMenuEnabled (upval), u6 (val)
            local isBlockedByMe = if not FFlagUserBlockingApiPlayerContextMenuEnabled then
                a1.PlayerContextualMenu.IsBlockedByMe
            else
                a1.PlayerContextualMenu.UserBlocking.isBlockedByMe
            return isBlockedByMe[u6.subjectUserId] == nil
        end)
        local useEffect_2 = React.useEffect
        local v6 = {u64, u9, u6.subjectUserId}

        useEffect_2(
            function() -- Line: 273; upvalues: u64 (ref), u9 (val), Blocking (upval), u6 (val), u75 (upval)
                if u64 then
                    (u9(
                        Blocking.IsBlockedById.API({userId = u6.subjectUserId})
                    ):andThen(function() -- Line: 278
                    end)):catch(function() -- Line: 279; upvalues: u75 (upval)
                        u75:warning("Failed to check if subject user is blocked")
                    end)
                end
            end,
            v6
        )
    end

    local u76 = useDesignTokens(function(a1) -- Line: 286
        return {
            iconEmphasis = a1.Color.Content.Emphasis,
            onlinePresence = a1.Color.System.Success,
            joinEventButtonHeight = a1.Size.Size_1200,
        }
    end)
    local u87 = UserProfiles.Hooks.useUserProfilesFetch({
        userIds = {u6.subjectUserId},
        query = UserProfiles.Queries.userProfilesDisplayUserPlatformNamesByUserIds,
    })
    local u99 = ""
    local u106 = ""
    local u113 = ""
    local u121 = ""

    if u87.data then
        u99 = UserProfiles.Selectors.getUsernameFromId(u87.data, u6.subjectUserId)
        u106 = UserProfiles.Selectors.getDisplayNameFromId(u87.data, u6.subjectUserId)
        u113 = UserProfiles.Selectors.getPlatformNameFromId(u87.data, u6.subjectUserId)

        if PlatformFriendsService then
            u121 = UserProfiles.Selectors.getPlatformProfileIdFromId(u87.data, u6.subjectUserId)
        end
    end

    local u124 = if not u113 then false else u113 ~= ""

    if u6.recommendationContext == RecommendationContextType.Contacts then
        u106 = u6.contactName or ""
    end

    local icon, u147 = getPresenceIcon(u6.subjectPresence, u76)

    if u6.robloxFriendshipStatus ~= Enum.FriendStatus.Friend then
        icon = nil
        u147 = nil
    end

    local text = if u6.robloxFriendshipStatus ~= Enum.FriendStatus.Friend then
        nil
    else
        getPresenceText(u6.subjectPresence)

    if u6.recommendationContext then
        local v7 = useRecommendationContextualInfoDisplay({
            contextType = u6.recommendationContext,
            mutualFriendsCount = u6.mutualFriendsCount,
        })
        text = v7.text
        icon = v7.icon
    end

    local u205 = nil
    local u206 = nil

    if FFlagSocialPlayIarcRatingLogo then
        local v8 = v3 == RobloxAppEnums.DeviceType.Console
        local v9 = false

        if u6.subjectPresence ~= nil then
            v9 = u6.subjectPresence.status == "InGame"
        end

        v1 = useGetFullRatingIcon

        if v1 ~= nil then
            local v10
            v10, v2 = v1(if not v8 then nil else if not v9 then nil else if not u6.subjectPresence then nil else u6.subjectPresence.locationUniverseId)
            u205 = v10
            u206 = v2
        end

        if not v8 or not v9 then
            u205 = nil
            u206 = nil
        end
    end

    local useCallback = React.useCallback
    v1 = {
        u40,
        u6.subjectUserId,
        u6.closeCentralOverlayThunk,
        u6.subjectPresence,
        u15,
        u19,
    }
    local u292 = useCallback(
        function()
            -- Line: 357
            -- upvalues: u40 (val), EventNames (upval), u6 (val), u9 (val), u19 (val), SetGamePlaySession (upval)
            -- upvalues: SessionType (upval), DiscoveryAnalytics (upval), AnalyticsService (upval)
            -- upvalues: getCurrentRouteState (upval), u15 (val), AppPage (upval)
            u40(
                EventNames.ViewExperienceDetails,
                {profileUserId = u6.subjectUserId}
            )

            u9(u6.closeCentralOverlayThunk())

            if u6.subjectPresence and u6.subjectPresence.locationUniverseId then
                local v1 = tostring(u6.subjectPresence.locationUniverseId)

                if u19 then
                    SetGamePlaySession(u19, SessionType.StructuralIdentifier.GameDetailSource, false)
                end

                DiscoveryAnalytics.Events.gameDetailReferral(
                    AnalyticsService.EventStream,
                    DiscoveryAnalytics.Constants.Context.PlayerContextualMenu,
                    {
                        pg = getCurrentRouteState(u15).routeName,
                        universeId = v1,
                        pid = u6.subjectPresence.locationPlaceId,
                        friendId = u6.subjectUserId,
                    }
                )

                u15.navigate(
                    AppPage.ExperienceDetail,
                    {detail = v1}
                )
            end
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v11 = {}
    v2 = tostring(u6.subjectPresence)
    v11[1] = u46
    v11[2] = v2
    v11[3] = u6.enableExperienceCTAs
    local u342 = useMemo_2(
        function()
            -- Line: 395
            -- upvalues: u6 (val), u46 (val), React (upval), Button (upval), ButtonType (upval), u292 (val), u76 (val)
            -- upvalues: u27 (val)
            if not u6.enableExperienceCTAs then
                return function() -- Line: 420; upvalues: React (upval)
                    return React.createElement("Folder")
                end
            end

            if (if not u6.subjectPresence then false else u6.subjectPresence.status == "InGame")
                and not u46.isPlayable then
                return function()
                    -- Line: 403
                    -- upvalues: React (upval), Button (upval), ButtonType (upval), u292 (upval), u76 (upval)
                    -- upvalues: u27 (upval)
                    return React.createElement(
                        Button,
                        {
                            isLoading = false,
                            layoutOrder = 100,
                            buttonType = ButtonType.PrimarySystem,
                            onActivated = u292,
                            size = UDim2.new(1, 0, 0, u76.joinEventButtonHeight),
                            text = u27.ViewDetails,
                        }
                    )
                end
            end

            return nil
        end,
        v11
    )
    local Join = if u6.robloxFriendshipStatus ~= Enum.FriendStatus.Friend then
        nil
    else
        if not u6.subjectPresence then
            nil
        else
            if u6.subjectPresence.status ~= "InGame" then nil else u27.Join
    local useCallback_2 = React.useCallback
    v2 = {u40, u15, u6.subjectUserId, u6.subjectPresence, u19}
    local u367 = useCallback_2(
        function()
            -- Line: 438
            -- upvalues: launchGameWithAnalytics (upval), u40 (val), getCurrentRouteState (upval), u15 (val), u6 (val)
            -- upvalues: u19 (val)
            launchGameWithAnalytics(u40, getCurrentRouteState(u15).routeName, u6.subjectUserId, u6.subjectPresence, u19)
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v12 = {
        u9,
        u15,
        u6.subjectUserId,
        u6.closeCentralOverlayThunk,
        u6.onReportActivated,
    }
    local u379 = useCallback_3(
        function()
            -- Line: 448
            -- upvalues: u40 (val), EventNames (upval), u6 (val), u9 (val)
            -- upvalues: FFlagUserProfileConsoleUseNewReportFlow (upval), u189 (upval), u184 (upval)
            -- upvalues: CloseCentralOverlay (upval), u15 (val), AppPage (upval)
            u40(
                EventNames.ReportPlayer,
                {profileUserId = u6.subjectUserId}
            )

            if u6.onReportActivated then
                u6.onReportActivated()
                return
            end

            u9(u6.closeCentralOverlayThunk())

            if FFlagUserProfileConsoleUseNewReportFlow then
                u9(
                    u189({
                        abuseVector = u184.UserProfile,
                        targetId = u6.subjectUserId,
                        onClose = function() -- Line: 459; upvalues: u9 (upval), CloseCentralOverlay (upval)
                            u9(CloseCentralOverlay())
                        end,
                    })
                )
                return
            end

            u15.navigate(
                AppPage.ReportScreen,
                {
                    reportData = {
                        reportAbuseVector = "user",
                        context = "profile",
                        platform = "console",
                        assetId = u6.subjectUserId,
                    },
                }
            )
        end,
        v12
    )

    if not PlatformFriendsService then
        u407 = nil
    else
        local useCallback_4 = React.useCallback
        local v13 = {u121, u9, u15, u6.subjectUserId, u6.closeCentralOverlayThunk}
        u407 = useCallback_4(
            function()
                -- Line: 484
                -- upvalues: u40 (val), EventNames (upval), u6 (val), PlatformFriendsService (upval), u121 (ref)
                u40(
                    EventNames.ViewPlatformProfile,
                    {profileUserId = u6.subjectUserId}
                )

                PlatformFriendsService:ShowProfile(u121)
            end,
            v13
        )
    end

    local useCallback_5 = React.useCallback
    local v14 = {}
    local closeCentralOverlayThunk = u6.closeCentralOverlayThunk
    local subjectUserId = u6.subjectUserId
    local onBlockActivated = u6.onBlockActivated
    local skipBlockModal = if not FFlagSkipBlockModal then nil else u6.skipBlockModal
    v14[1] = u27
    v14[2] = u12
    v14[3] = u9
    v14[4] = closeCentralOverlayThunk
    v14[5] = subjectUserId
    v14[6] = onBlockActivated
    v14[7] = skipBlockModal
    local u474 = useCallback_5(
        function()
            -- Line: 492
            -- upvalues: u40 (val), EventNames (upval), u6 (val), FFlagSkipBlockModal (upval), u9 (val), u15 (val)
            -- upvalues: AppPage (upval), ToastRodux (upval), u27 (val), Blocking (upval), u12 (val), u28 (val)
            u40(
                EventNames.BlockPlayer,
                {profileUserId = u6.subjectUserId}
            )

            if FFlagSkipBlockModal and u6.skipBlockModal then
                ((u9(
                    (Blocking.BlockUserById.API({userId = u6.subjectUserId, currentUserId = u12}))
                )):andThen(function() -- Line: 518; upvalues: u9 (upval), ToastRodux (upval), u27 (upval), u6 (upval)
                    u9(
                        ToastRodux.Actions.SetCurrentToastMessage({
                            isLocalized = true,
                            toastMessage = u27.UserBlocked,
                            toastType = ToastRodux.Enums.ToastType.SuccessConfirmation,
                        })
                    )

                    u9(u6.closeCentralOverlayThunk())
                end)):catch(function(a1) -- Line: 526; upvalues: u9 (upval), ToastRodux (upval), u28 (upval)
                    u9(ToastRodux.Actions.SetCurrentToastMessage(u28))
                end)
                return
            end

            if u6.onBlockActivated then
                u6.onBlockActivated()
                return
            end

            u9(u6.closeCentralOverlayThunk())

            u15.push(
                AppPage.BlockingModal,
                {
                    navProps = {
                        userId = u6.subjectUserId,
                        onBlockSuccess = function() -- Line: 503; upvalues: u9 (upval), ToastRodux (upval), u27 (upval)
                            u9(
                                ToastRodux.Actions.SetCurrentToastMessage({
                                    isLocalized = true,
                                    toastMessage = u27.UserBlocked,
                                    toastType = ToastRodux.Enums.ToastType.SuccessConfirmation,
                                })
                            )
                        end,
                    },
                }
            )
        end,
        v14
    )
    local useCallback_6 = React.useCallback
    local v15 = {u12, u9, u6.closeCentralOverlayThunk, u6.subjectUserId}
    local u487 = useCallback_6(
        function()
            -- Line: 540
            -- upvalues: u9 (val), Blocking (upval), u6 (val), u12 (val), ToastRodux (upval), u28 (val)
            ((u9(
                (Blocking.UnblockUserById.API({userId = u6.subjectUserId, currentUserId = u12}))
            )):andThen(function() -- Line: 545; upvalues: u9 (upval), u6 (upval)
                u9(u6.closeCentralOverlayThunk())
            end)):catch(function(a1) -- Line: 548; upvalues: u9 (upval), ToastRodux (upval), u28 (upval)
                u9(ToastRodux.Actions.SetCurrentToastMessage(u28))
            end)
        end,
        v15
    )
    local useCallback_7 = React.useCallback
    local v16 = {u27, u12, u9, u6.subjectUserId, u6.closeCentralOverlayThunk}
    local u499 = useCallback_7(
        function()
            -- Line: 553
            -- upvalues: u40 (val), EventNames (upval), u6 (val), u167 (upval), u9 (val), ToastRodux (upval), u27 (val)
            -- upvalues: u28 (val)
            u40(
                EventNames.Unfriend,
                {profileUserId = u6.subjectUserId}
            )

            ;((u167.Unfriend(u6.subjectUserId)):andThen(function()
                -- Line: 558
                -- upvalues: u9 (upval), ToastRodux (upval), u27 (upval), u6 (upval)
                u9(
                    ToastRodux.Actions.SetCurrentToastMessage({
                        isLocalized = true,
                        toastMessage = u27.ConnectionRemoved,
                        toastType = ToastRodux.Enums.ToastType.SuccessConfirmation,
                    })
                )

                u9(u6.closeCentralOverlayThunk())
            end)):catch(function() -- Line: 566; upvalues: u9 (upval), ToastRodux (upval), u28 (upval)
                u9(ToastRodux.Actions.SetCurrentToastMessage(u28))
            end)
        end,
        v16
    )
    local useCallback_8 = React.useCallback
    local v17 = {
        u27,
        u12,
        u9,
        u6.closeCentralOverlayThunk,
        u6.subjectUserId,
        u6.recommendationContext,
        u6.contactId,
        u6.friendshipOriginSourceType,
    }
    local u512 = useCallback_8(
        function()
            -- Line: 572
            -- upvalues: u40 (val), EventNames (upval), u6 (val), RecommendationContextType (upval), u167 (upval)
            -- upvalues: u9 (val), ToastRodux (upval), u27 (val), u28 (val)
            u40(
                EventNames.RequestFriendship,
                {profileUserId = u6.subjectUserId}
            )

            local contactId = u6.contactId
            local v1 = false

            if u6.recommendationContext == RecommendationContextType.Contacts then
                v1 = contactId
            end

            local v2 = if not v1 then
                u167.RequestFriendship(u6.subjectUserId, u6.friendshipOriginSourceType)
            else
                u167.RequestFriendship(
                    contactId,
                    u6.friendshipOriginSourceType,
                    {isContact = true}
                )
            ;(v2:andThen(function() -- Line: 586; upvalues: u9 (upval), ToastRodux (upval), u27 (upval), u6 (upval)
                u9(
                    ToastRodux.Actions.SetCurrentToastMessage({
                        isLocalized = true,
                        toastMessage = u27.ConnectionRequestSent,
                        toastType = ToastRodux.Enums.ToastType.SuccessConfirmation,
                    })
                )

                u9(u6.closeCentralOverlayThunk())
            end)):catch(function() -- Line: 594; upvalues: u9 (upval), ToastRodux (upval), u28 (upval)
                u9(ToastRodux.Actions.SetCurrentToastMessage(u28))
            end)
        end,
        v17
    )
    local useCallback_9 = React.useCallback
    local v18 = {u27, u12, u9, u6.closeCentralOverlayThunk, u6.subjectUserId}
    local u522 = useCallback_9(
        function()
            -- Line: 610
            -- upvalues: u40 (val), EventNames (upval), u6 (val), u167 (upval), u9 (val), ToastRodux (upval), u27 (val)
            -- upvalues: u28 (val)
            u40(
                EventNames.AcceptFriendRequest,
                {profileUserId = u6.subjectUserId}
            )

            ;((u167.AcceptFriendRequest(u6.subjectUserId)):andThen(function()
                -- Line: 615
                -- upvalues: u9 (upval), ToastRodux (upval), u27 (upval), u6 (upval)
                u9(
                    ToastRodux.Actions.SetCurrentToastMessage({
                        isLocalized = true,
                        toastMessage = u27.ConnectionAdded,
                        toastType = ToastRodux.Enums.ToastType.SuccessConfirmation,
                    })
                )

                u9(u6.closeCentralOverlayThunk())
            end)):catch(function() -- Line: 623; upvalues: u9 (upval), ToastRodux (upval), u28 (upval)
                u9(ToastRodux.Actions.SetCurrentToastMessage(u28))
            end)
        end,
        v18
    )
    local useCallback_10 = React.useCallback
    local v19 = {u27, u12, u9, u6.closeCentralOverlayThunk, u6.subjectUserId}
    local u532 = useCallback_10(
        function()
            -- Line: 628
            -- upvalues: u40 (val), EventNames (upval), u6 (val), u167 (upval), u9 (val), ToastRodux (upval), u27 (val)
            -- upvalues: u28 (val)
            u40(
                EventNames.IgnoreFriendRequest,
                {profileUserId = u6.subjectUserId}
            )

            ;((u167.DeclineFriendRequest(u6.subjectUserId)):andThen(function()
                -- Line: 633
                -- upvalues: u9 (upval), ToastRodux (upval), u27 (upval), u6 (upval)
                u9(
                    ToastRodux.Actions.SetCurrentToastMessage({
                        isLocalized = true,
                        toastMessage = u27.FriendRequestIgnored,
                        toastType = ToastRodux.Enums.ToastType.SuccessConfirmation,
                    })
                )

                u9(u6.closeCentralOverlayThunk())
            end)):catch(function() -- Line: 641; upvalues: u9 (upval), ToastRodux (upval), u28 (upval)
                u9(ToastRodux.Actions.SetCurrentToastMessage(u28))
            end)
        end,
        v19
    )
    local u536 = RoactRodux.useSelector(function(a1)
        -- Line: 646
        -- upvalues: FFlagUserBlockingApiPlayerContextMenuEnabled (upval), u6 (val)
        local isBlockedByMe = if not FFlagUserBlockingApiPlayerContextMenuEnabled then
            a1.PlayerContextualMenu.IsBlockedByMe
        else
            a1.PlayerContextualMenu.UserBlocking.isBlockedByMe
        return isBlockedByMe[u6.subjectUserId] or false
    end)

    return (React.createElement(
        PlayerContextualMenuComponent,
        {
            headerProps = React.useMemo(
                function()
                    -- Line: 787
                    -- upvalues: u106 (ref), u87 (val), u6 (val), RecommendationContextType (upval), u99 (ref)
                    -- upvalues: u113 (ref), u124 (val), u195 (upval), text (ref), icon (ref), u147 (ref), Join (val)
                    -- upvalues: u367 (val), u342 (val), u205 (ref), u206 (ref)
                    local v1 = {displayNameItem = {labelText = u106, isLoading = u87.loading}}
                    local v2 = if u6.recommendationContext ~= RecommendationContextType.Contacts then
                        {labelText = "@" .. u99, isLoading = u87.loading}
                    else
                        nil
                    v1.userNameItem = v2

                    if u113 ~= "" then
                        v2 = {labelText = u113 or ""}
                        v2.icon = u124
                            and {
                                Image = u195,
                                ImageRectOffset = Vector2.zero,
                                ImageRectSize = Vector2.zero,
                            }
                            or nil
                        v2.isLoading = u87.loading
                    else
                        v2 = nil
                    end

                    v1.vendorNameItem = v2
                    v1.contextText = text
                    v1.contextIcon = icon
                    v1.contextIconColor = if not u147 then nil else u147.Color3
                    v1.contextIconTransparency = if not u147 then nil else u147.Transparency
                    v1.joinEventText = Join
                    v1.joinEventOnActivated = u367
                    v1.renderJoinEventButton = u342
                    v1.iarcRatingIcon = u205
                    v1.iarcRatingIconAspectRatio = u206

                    return v1
                end,
                {
                    u87,
                    u106,
                    u99,
                    u113,
                    u124,
                    icon,
                    text,
                    u147,
                    u342,
                    Join,
                    u367,
                    u6.recommendationContext,
                    u205,
                    u206,
                }
            ),
            buttonProps = React.useMemo(
                function()
                    -- Line: 655
                    -- upvalues: Images (upval), u27 (val), u379 (val), u195 (upval), u407 (val), u474 (val), u64 (ref)
                    -- upvalues: u487 (val), u499 (val), u512 (val), NO_OPT_CALLBACK (upval), u522 (val), u532 (val)
                    -- upvalues: u536 (val), u6 (val), getFFlagAppChatPCMFixBlocking (upval), Cryo (upval)
                    -- upvalues: PlatformFriendsService (upval), u121 (ref), Dash (upval)
                    local u0 = {}
                    u0.icon = Images["icons/actions/feedback"]
                    u0.text = u27.Report
                    u0.onActivated = u379
                    local v1 = {icon = u195, text = u27.ViewPlatformProfile, onActivated = u407}
                    local u11 = {}
                    u11.icon = Images["icons/actions/block"]
                    u11.text = u27.Block
                    u11.onActivated = u474
                    u11.disabled = u64
                    local u18 = {}
                    u18.icon = Images["icons/actions/block"]
                    u18.text = u27.Unblock
                    u18.onActivated = u487
                    local u24 = {}
                    u24.icon = Images["icons/actions/friends/friendRemove"]
                    u24.text = u27.RemoveConnection
                    u24.onActivated = u499
                    local u30 = {}
                    u30.icon = Images["icons/actions/friends/friendAdd"]
                    u30.text = u27.AddConnection
                    u30.onActivated = u512
                    local u36 = {}
                    u36.icon = Images["icons/actions/friends/friendpending"]
                    u36.text = u27.PendingRequest
                    u36.onActivated = NO_OPT_CALLBACK
                    local u42 = {}
                    u42.icon = Images["icons/actions/friends/friendpending"]
                    u42.text = u27.AcceptConnection
                    u42.onActivated = u522
                    local u48 = {}
                    u48.icon = Images["icons/actions/reject"]
                    u48.text = u27.IgnoreConnectionRequest
                    u48.onActivated = u532

                    local function makeCtas()
                        -- Line: 711
                        -- upvalues: u536 (upval), u18 (val), u11 (val), u6 (upval), u0 (val)
                        -- upvalues: getFFlagAppChatPCMFixBlocking (upval), u24 (val), u30 (val), u36 (val), u42 (val)
                        -- upvalues: u48 (val), Cryo (upval)
                        local v1 = if not u536 then u11 else u18
                        local v2 = if u6.robloxFriendshipStatus == Enum.FriendStatus.Friend then
                            {
                                u0,
                                if not getFFlagAppChatPCMFixBlocking() then u11 else v1,
                                u24,
                            }
                        else
                            if u6.robloxFriendshipStatus ~= Enum.FriendStatus.NotFriend then
                                if u6.robloxFriendshipStatus
                                    == Enum.FriendStatus.FriendRequestSent then
                                    {u36, u0, v1}
                                else
                                    if u6.robloxFriendshipStatus
                                        ~= Enum.FriendStatus.FriendRequestReceived then
                                        {u0, v1}
                                    else
                                        {u42, u48, u0, v1}
                            else
                                if not u6.contactId then {u30, u0, v1} else {u30}

                        if u6.additionalButtons then
                            v2 = Cryo.List.join(v2, u6.additionalButtons)
                        end

                        return v2
                    end

                    if PlatformFriendsService
                        and PlatformFriendsService:IsProfileEnabled()
                        and u121
                        and u121 ~= "" then
                        return Dash.append(
                            {v1},
                            (makeCtas())
                        )
                    end

                    return (makeCtas())
                end,
                Cryo.Dictionary.union(
                    if not PlatformFriendsService then
                        {
                            u6.robloxFriendshipStatus,
                            u536,
                            u6.contactId,
                            u6.additionalButtons,
                        }
                    else
                        {
                            u6.robloxFriendshipStatus,
                            u536,
                            u121,
                            u6.contactId,
                            u6.additionalButtons,
                        },
                    if not getFFlagAppChatPCMFixBlocking() then {} else {u64}
                )
            ),
            width = u6.width,
        }
    ))
end