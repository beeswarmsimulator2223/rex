-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Tiles.UserTile.UserTileContainer
-- Decompile time: 151.64 ms

local IXPService = game:GetService("IXPService")
local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local GameJoinCard = require(Parent.GameJoinCard)
local PlayerContextualMenu = require(Parent.PlayerContextualMenu)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local DataStatus = require(Parent.DataHydration).DataStatus
local UserProfiles = require(Parent.UserProfiles)
local SocialCommon = require(Parent.SocialCommon)
local useJoinUserInExperience = require(Parent.SocialExperienceJoin).useJoinUserInExperience
local Enums = require(Parent.FriendsNetworking).Enums
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local FFlagSocialCarouselUseProfileStore = require(Parent.SharedFlags).FFlagSocialCarouselUseProfileStore
local FFlagSocialCarouselInGameTitleMarquee = require(Parent.SharedFlags).FFlagSocialCarouselInGameTitleMarquee
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local FFlagMobileGameJoinCardVideo = require(Parent.SharedFlags).FFlagMobileGameJoinCardVideo
local FFlagSocialCarouselBuildPresence = require(Parent.SharedFlags).FFlagSocialCarouselBuildPresence
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local u84 = UserProfiles.Stores.UserProfileStore.get()
local PresenceTypes = SocialCommon.Enums.PresenceTypes
local Enums_2 = require(Parent.SocialLuaAnalytics).Analytics.Enums
local Enums_3 = require(SocialCarousel.Common.Enums)
local Localization = require(Parent.Localization)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local usePreferredInput = Responsive.usePreferredInput
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useDeviceType = require(Parent.RobloxAppHooks).useDeviceType
local useNavigation = require(Parent.Navigation).useNavigation
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local View = Foundation.View
local AppPage = RobloxAppEnums.AppPage
local useLocalization = Localization.Hooks.useLocalization
local Tile = Enums_3.Tile
local UserTile = require(script.Parent.UserTile)
local UserTileEventHandlers = require(Parent.UserTile).UserTileEventHandlers
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local Constants = require(SocialCarousel.Common.Constants)
local TILE_CLICK_TARGETS = Constants.ANALYTICS.TILE_CLICK_TARGETS
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local useBuildCard = require(script.Parent.useBuildCard)
local useJoinCardSurface = GameJoinCard.useJoinCardSurface
local usePlayerNameWithPlatform = GameJoinCard.usePlayerNameWithPlatform
local JoinCardSurface = GameJoinCard.JoinCardSurface
local DesktopGameJoinCardContainer = GameJoinCard.DesktopGameJoinCardContainer
local useAgeCheckCompletionLogger = GameJoinCard.Analytics.useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local useGameJoinCardNavigation = GameJoinCard.useGameJoinCardNavigation
local GameJoinCardTTI = GameJoinCard.Telemetry.GameJoinCardTTI
local u170 = game:DefineFastString("SocialCarouselVendorImagePath", "rbxasset://textures/ui/Shell/Icons/PlatformLogo.png")
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local FFlagSocialCarouselEnableUserSeenEvents = require(SocialCarousel.Flags.FFlagSocialCarouselEnableUserSeenEvents)
local FFlagSocialCarouselUseConsolePolicyForCta = require(Parent.SharedFlags).FFlagSocialCarouselUseConsolePolicyForCta
local FFlagSocialPlayIarcRatingLogo = require(Parent.SharedFlags).FFlagSocialPlayIarcRatingLogo
local FFlagSocialCarouselShowPlusBadge = require(SocialCarousel.Flags.FFlagSocialCarouselShowPlusBadge)
local FFlagSocialCarouselInGamePlayIcon = require(Parent.SharedFlags).FFlagSocialCarouselInGamePlayIcon
local DiscoveryAnalytics = if not FFlagSocialCarouselInGamePlayIcon then
    nil
else
    require(Parent.DiscoveryAnalytics)
local HttpService = if not FFlagSocialCarouselInGamePlayIcon then nil else game:GetService("HttpService")
local FFlagConsoleOpenMobileGameJoinCard = require(Parent.SharedFlags).FFlagConsoleOpenMobileGameJoinCard
local FFlagConsoleOpenGameJoinCard = require(Parent.SharedFlags).FFlagConsoleOpenGameJoinCard
local FFlagShowRequestsInCarouselForAllUsers = require(Parent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers
local FFlagMobileGameJoinCardGamepadSupport = require(Parent.SharedFlags).FFlagMobileGameJoinCardGamepadSupport
local FFlagDesktopGameJoinCardGamepadSupport = require(Parent.SharedFlags).FFlagDesktopGameJoinCardGamepadSupport
local FFlagCoplayHistoryGameJoinCard = require(Parent.SharedFlags).FFlagCoplayHistoryGameJoinCard
local useFriendCoplayHistory = if not FFlagCoplayHistoryGameJoinCard then
    nil
else
    require(SocialCarousel.Hooks.useFriendCoplayHistory)
local u244 = game:DefineFastString("SocialViewFriendSortInGameFriendsLayer", "Social.ViewFriendSortInGameFriends")

local function u245(a1) -- Line: 120; upvalues: FFlagShowRequestsInCarouselForAllUsers (val), Tile (val)
    if FFlagShowRequestsInCarouselForAllUsers and a1.tileType == Tile.FriendRequest then
        return Enum.FriendStatus.FriendRequestReceived
    end

    if a1.tileType ~= Tile.Recommendation or a1.isFriendWithUser then
        return Enum.FriendStatus.Friend
    end

    if a1.hasIncomingFriendRequest then
        return Enum.FriendStatus.FriendRequestReceived
    end

    if a1.hasPendingFriendRequest then
        return Enum.FriendStatus.FriendRequestSent
    end

    return Enum.FriendStatus.NotFriend
end

local function v1(a1, a2) -- Line: 140; upvalues: DataStatus (val)
    local v1 = true

    if a1 == nil then
        v1 = true

        if a2 ~= DataStatus.Ready then
            v1 = a2 == DataStatus.Failed
        end
    end

    return v1
end

local function v2(a1, a2, a3) -- Line: 146; types: a2: boolean?
    if a2 and a3 then
        local v1 = table.clone(a1)
        v1.presence = a3

        return v1
    end

    return a1
end

return function(a1)
    -- Line: 156
    -- upvalues: React (val), useDispatch (val), useNavigation (val), FFlagSocialPlayIarcRatingLogo (val)
    -- upvalues: useJoinCardSurface (val), JoinCardSurface (val), FFlagMobileGameJoinCardGamepadSupport (val)
    -- upvalues: FFlagDesktopGameJoinCardGamepadSupport (val), useDeviceType (val), usePreferredInput (val)
    -- upvalues: Responsive (val), FFlagSocialCarouselUseConsolePolicyForCta (val), useAppPolicy (val)
    -- upvalues: RobloxAppEnums (val), FFlagConsoleOpenMobileGameJoinCard (val), FFlagConsoleOpenGameJoinCard (val)
    -- upvalues: useSocialCarouselContext (val), useSocialCarouselAnalytics (val), useLocalization (val)
    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (val), FFlagCoplayHistoryGameJoinCard (val), Tile (val)
    -- upvalues: useGetPresenceByUserId (val), DataStatus (val), PresenceTypes (val), SocialCommon (val)
    -- upvalues: usePlayerNameWithPlatform (val), FFlagSocialCarouselUseProfileStore (val), u84 (val)
    -- upvalues: FFlagUserProfilePlatformProfile (val), Signals (val), SignalsReact (val), UserProfiles (val)
    -- upvalues: FFlagSocialCarouselShowPlusBadge (val), FFlagSocialCarouselBuildPresence (val), useBuildCard (val)
    -- upvalues: FFlagSocialCarouselInGameTitleMarquee (val), FFlagEnableSplitPane (val), AppPage (val), Enums_2 (val)
    -- upvalues: FFlagSocialCarouselInGamePlayIcon (val), useFriendCoplayHistory (val), useJoinUserInExperience (val)
    -- upvalues: useAgeCheckCompletionLogger (val), TILE_CLICK_TARGETS (val), DiscoveryAnalytics (val)
    -- upvalues: HttpService (val), PlayerContextualMenu (val), u245 (val), Enums (val), IXPService (val), u244 (val)
    -- upvalues: GameJoinCardTTI (val), FFlagMobileGameJoinCardVideo (val), FocusNavigationEventNameEnum (val)
    -- upvalues: Constants (val), FFlagSocialCarouselEnableUserSeenEvents (val), useGameJoinCardNavigation (val)
    -- upvalues: UserTile (val), Cryo (val), Foundation (val), u170 (val), View (val)
    -- upvalues: DesktopGameJoinCardContainer (val), UserTileEventHandlers (val)
    -- types: a1: table
    local PersonPlus, combinedName, contextualInfo, createElement, createElement_2, createElement_3, createElement_4,
        eventIngest, friendRequestLabel, icon, id, id_2, id_4, index, index_2, isConsoleCard, isDirectionalInput,
        isInBuild, isJoinCardVideoEnabled, isLoading, isPhoneOrTablet, item_3, item_4, item_5, join, joinExperience,
        joinSheetUserIdRef, mostFrequentUniverseId, navigate, platformName, platformProfileId, playedWithLabel,
        popover, preferredInput, presence_2, push, setOpenGameJoinCardUserId, suggestedLabel, text, u1253, u1399,
        u140, u1403, u1501, u159, u1635, u187, u1974, u198, u222, u235, u25, u263, u284, u31, u328, u388, u389, u4,
        u477, u580, u6, u600, u663, u690, u8, useCallback, useCallback_2, useCallback_6, useEffect, useEffect_3,
        useEffect_4, useEffect_5, useMemo, useMemo_10, useMemo_2, useMemo_3, useMemo_7, useMemo_8, useMemo_9,
        userPressed, userSeen, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19,
        v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41,
        v42, v43, v44, v45, v46, v47, v48, v49, videoPlaybackContext
    local dispatch = 0

    while true do
        if dispatch < 150 then
            if dispatch < 75 then
                if dispatch < 37 then
                    if dispatch < 18 then
                        if dispatch < 9 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    if dispatch < 1 then
                                        u4 = React.useRef(nil)
                                        u6 = useDispatch()
                                        u8 = useNavigation()
                                        dispatch = if not FFlagSocialPlayIarcRatingLogo then 8 else 1
                                    else
                                        v1 = useJoinCardSurface()
                                        preferredInput = v1.preferredInput
                                        isDirectionalInput = v1.isDirectionalInput
                                        isPhoneOrTablet = v1.isPhoneOrTablet
                                        dispatch = if v1.surface == JoinCardSurface.ConsoleMenu then
                                            3
                                        else
                                            2
                                    end
                                else
                                    u25 = not (dispatch < 3)
                                    dispatch = 4
                                end
                            elseif dispatch < 6 then
                                if dispatch < 5 then
                                    dispatch = if v1.surface == JoinCardSurface.MobileSheet then
                                        6
                                    else
                                        5
                                else
                                    u31 = false
                                    dispatch = 7
                                end
                            elseif dispatch < 7 then
                                u31 = true
                                dispatch = 7
                            elseif dispatch < 8 then
                                isConsoleCard = v1.isConsoleCard
                                dispatch = 48
                            else
                                dispatch = if FFlagMobileGameJoinCardGamepadSupport then 10 else 9
                            end
                        elseif dispatch < 13 then
                            if dispatch < 11 then
                                if dispatch < 10 then
                                    dispatch = if not FFlagDesktopGameJoinCardGamepadSupport then 11 else 10
                                else
                                    v1 = useDeviceType()
                                    dispatch = 12
                                end
                            elseif dispatch < 12 then
                                v1 = nil
                                dispatch = 12
                            else
                                preferredInput = usePreferredInput()
                                dispatch = if preferredInput == Responsive.Input.Directional then
                                    14
                                else
                                    13
                            end
                        elseif dispatch < 15 then
                            v2 = not (dispatch < 14)
                            dispatch = 15
                        elseif dispatch < 16 then
                            u25 = v2
                            dispatch = if FFlagSocialCarouselUseConsolePolicyForCta then 17 else 16
                        elseif dispatch < 17 then
                            dispatch = if not FFlagMobileGameJoinCardGamepadSupport then 18 else 17
                        else
                            u25 = useAppPolicy(function(a1) -- Line: 195
                                return a1.getUseConsoleGameJoinCard()
                            end)
                            dispatch = 18
                        end
                    elseif dispatch < 27 then
                        if dispatch < 22 then
                            if dispatch < 20 then
                                dispatch = if dispatch < 19 then
                                    if not FFlagDesktopGameJoinCardGamepadSupport then 21 else 19
                                else
                                    if v1 ~= RobloxAppEnums.DeviceType.Desktop then 21 else 20
                            elseif dispatch < 21 then
                                u25 = false
                                dispatch = 21
                            else
                                dispatch = if preferredInput == Responsive.Input.Directional then
                                    23
                                else
                                    22
                            end
                        elseif dispatch < 24 then
                            isDirectionalInput = not (dispatch < 23)
                            dispatch = 24
                        elseif dispatch < 25 then
                            v3 = true
                            dispatch = if v1 == RobloxAppEnums.DeviceType.Phone then 28 else 25
                        elseif dispatch < 26 then
                            dispatch = if v1 == RobloxAppEnums.DeviceType.Tablet then 27 else 26
                        else
                            v3 = false
                            dispatch = 28
                        end
                    elseif dispatch < 32 then
                        if dispatch < 29 then
                            if dispatch < 28 then
                                v3 = true
                                dispatch = 28
                            else
                                isPhoneOrTablet = v3
                                dispatch = if not FFlagMobileGameJoinCardGamepadSupport then 34 else 29
                            end
                        elseif dispatch < 30 then
                            v3 = isPhoneOrTablet
                            dispatch = if v3 then 37 else 30
                        elseif dispatch < 31 then
                            dispatch = if preferredInput == Responsive.Input.Touch then 32 else 31
                        else
                            v3 = false
                            dispatch = 33
                        end
                    elseif dispatch < 34 then
                        if dispatch < 33 then
                            v3 = true
                            dispatch = 33
                        else
                            dispatch = 37
                        end
                    elseif dispatch < 35 then
                        dispatch = if preferredInput == Responsive.Input.Touch then 36 else 35
                    else
                        v3 = not (dispatch < 36)
                        dispatch = 37
                    end
                elseif dispatch < 56 then
                    if dispatch < 46 then
                        if dispatch < 41 then
                            if dispatch < 39 then
                                if dispatch < 38 then
                                    dispatch = if v3 then 39 else 38
                                else
                                    v3 = FFlagConsoleOpenMobileGameJoinCard and u25
                                    dispatch = 39
                                end
                            elseif dispatch < 40 then
                                u31 = v3
                                dispatch = if not FFlagDesktopGameJoinCardGamepadSupport then 45 else 40
                            else
                                v3 = v2
                                dispatch = if not v3 then 44 else 41
                            end
                        elseif dispatch < 43 then
                            if dispatch < 42 then
                                dispatch = if v1 ~= RobloxAppEnums.DeviceType.Desktop then 43 else 42
                            else
                                v3 = false
                                dispatch = 44
                            end
                        elseif dispatch < 44 then
                            v3 = true
                            dispatch = 44
                        else
                            isConsoleCard = if dispatch < 45 then v3 else v2
                            dispatch = 46
                        end
                    elseif dispatch < 51 then
                        if dispatch < 48 then
                            if dispatch < 47 then
                                dispatch = if not FFlagConsoleOpenGameJoinCard then 48 else 47
                            else
                                isConsoleCard = u25
                                dispatch = 48
                            end
                        elseif dispatch < 49 then
                            u140 = useSocialCarouselContext()
                            v2 = useSocialCarouselAnalytics()
                            userPressed = v2.userPressed
                            userSeen = v2.userSeen
                            v4 = useLocalization
                            v5 = {suggestedLabel = "Feature.Friends.Label.Suggested"}
                            dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 50 else 49
                        else
                            v6 = if dispatch < 50 then "Feature.Friends.Label.FriendRequest" else nil
                            dispatch = 51
                        end
                    elseif dispatch < 53 then
                        if dispatch < 52 then
                            v5.friendRequestLabel = v6
                            dispatch = if not FFlagCoplayHistoryGameJoinCard then 53 else 52
                        else
                            v6 = "Feature.GameJoin.Label.PlayedWith"
                            dispatch = 54
                        end
                    elseif dispatch < 54 then
                        v6 = nil
                        dispatch = 54
                    elseif dispatch < 55 then
                        v5.playedWithLabel = v6
                        u159 = v4(v5)
                        u187 = nil
                        u198 = nil
                        v7 = nil
                        dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 62 else 55
                    else
                        dispatch = if a1.item.tileType == Tile.FriendRequest then 57 else 56
                    end
                elseif dispatch < 65 then
                    if dispatch < 60 then
                        if dispatch < 58 then
                            u187 = not (dispatch < 57)
                            dispatch = 58
                        elseif dispatch < 59 then
                            v8 = useGetPresenceByUserId
                            dispatch = if not u187 then 60 else 59
                        else
                            id_2 = a1.item.id
                            dispatch = 61
                        end
                    elseif dispatch < 62 then
                        if dispatch < 61 then
                            id_2 = nil
                            dispatch = 61
                        else
                            v8, v9 = v8(id_2)
                            u198 = v8
                            v7 = v9
                            dispatch = 62
                        end
                    elseif dispatch < 63 then
                        useMemo = React.useMemo
                        v10 = {a1.item, u187, u198}
                        v8 = useMemo(
                            function()
                                -- Line: 244
                                -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), a1 (val), u187 (ref)
                                -- upvalues: u198 (ref)
                                if not FFlagShowRequestsInCarouselForAllUsers then
                                    return a1.item
                                end

                                local item = a1.item
                                local v1 = u198

                                if u187 and v1 then
                                    local v2 = table.clone(item)
                                    v2.presence = v1

                                    return v2
                                end

                                return item
                            end,
                            v10
                        )
                        u222 = true
                        dispatch = if u198 ~= nil then 67 else 63
                    elseif dispatch < 64 then
                        u222 = true
                        dispatch = if v7 == DataStatus.Ready then 67 else 64
                    else
                        dispatch = if v7 == DataStatus.Failed then 66 else 65
                    end
                elseif dispatch < 70 then
                    if dispatch < 67 then
                        u222 = not (dispatch < 66)
                        dispatch = 67
                    elseif dispatch < 68 then
                        useMemo_2 = React.useMemo
                        v11 = {a1.item, u187, u198, u222}
                        u235 = useMemo_2(
                            function()
                                -- Line: 250
                                -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), u187 (ref), u222 (val)
                                -- upvalues: a1 (val), u198 (ref), PresenceTypes (upval)
                                if FFlagShowRequestsInCarouselForAllUsers and u187 and u222 then
                                    local v1 = table.clone(a1.item)
                                    v1.presence = u198 or {userPresenceType = PresenceTypes.Offline}

                                    return v1
                                end

                                return a1.item
                            end,
                            v11
                        )
                        dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 69 else 68
                    else
                        dispatch = if dispatch < 69 then
                            if u187 then 73 else 69
                        else
                            if not a1.item.presence then 73 else 70
                    end
                elseif dispatch < 72 then
                    if dispatch < 71 then
                        dispatch = if not FFlagSocialPlayIarcRatingLogo then 72 else 71
                    else
                        u263 = SocialCommon.Utils.toSubjectPresence(a1.item.presence)
                        dispatch = 74
                    end
                elseif dispatch < 73 then
                    u263 = {
                        locationString = a1.item.presence.lastLocation,
                        locationPlaceId = a1.item.presence.placeId,
                        locationRootPlaceId = a1.item.presence.rootPlaceId,
                        locationUniverseId = a1.item.presence.universeId,
                        status = a1.item.presence.userPresenceType,
                    }
                    dispatch = 74
                elseif dispatch < 74 then
                    u263 = nil
                    dispatch = 74
                else
                    dispatch = if not FFlagSocialPlayIarcRatingLogo then 76 else 75
                end
            elseif dispatch < 112 then
                if dispatch < 93 then
                    if dispatch < 84 then
                        if dispatch < 79 then
                            if dispatch < 77 then
                                if dispatch < 76 then
                                    v12 = usePlayerNameWithPlatform(a1.item.id)
                                    combinedName = v12.combinedName
                                    platformName = v12.platformName
                                    platformProfileId = v12.platformProfileId
                                    dispatch = 79
                                else
                                    dispatch = if not FFlagSocialCarouselUseProfileStore then 78 else 77
                                end
                            else
                                if dispatch < 78 then
                                    useMemo_3 = React.useMemo
                                    v14 = {a1.item.id}
                                    u284 = useMemo_3(
                                        function()
                                            -- Line: 283
                                            -- upvalues: u84 (upval), a1 (val), FFlagUserProfilePlatformProfile (upval)
                                            return u84.fetchNamesByUserIds(
                                                {a1.item.id},
                                                nil,
                                                FFlagUserProfilePlatformProfile
                                            )
                                        end,
                                        v14
                                    )
                                    v15 = {u284}
                                    v13 = React.useMemo(
                                        function() -- Line: 287; upvalues: Signals (upval), u284 (val)
                                            return Signals.createComputed(function(a1)
                                                -- Line: 288
                                                -- upvalues: u284 (upval)
                                                local v1 = u284(a1)
                                                local data = v1 and v1.data and v1.data[1]

                                                if data and data.names then
                                                    return (data.names.getCombinedName(a1))
                                                end

                                                return nil
                                            end)
                                        end,
                                        v15
                                    )
                                    v16 = {u284}
                                    v14 = React.useMemo(
                                        function() -- Line: 295; upvalues: Signals (upval), u284 (val)
                                            return Signals.createComputed(function(a1)
                                                -- Line: 296
                                                -- upvalues: u284 (upval)
                                                local v1 = u284(a1)
                                                local data = v1 and v1.data and v1.data[1]

                                                if data and data.names then
                                                    return (data.names.getPlatformName(a1))
                                                end

                                                return nil
                                            end)
                                        end,
                                        v16
                                    )
                                    combinedName = SignalsReact.useSignalState(v13)
                                    platformName = SignalsReact.useSignalState(v14)
                                    v17 = {u284}
                                    platformProfileId = SignalsReact.useSignalState(
                                        (React.useMemo(
                                            function() -- Line: 306; upvalues: Signals (upval), u284 (val)
                                                return Signals.createComputed(function(a1)
                                                    -- Line: 307
                                                    -- upvalues: u284 (upval)
                                                    local v1 = u284(a1)
                                                    local data = v1 and v1.data and v1.data[1]

                                                    if data then
                                                        return (data.getPlatformProfileId(a1))
                                                    end

                                                    return nil
                                                end)
                                            end,
                                            v17
                                        ))
                                    )
                                else
                                    u328 = UserProfiles.Hooks.useUserProfilesFetch({
                                        userIds = {a1.item.id},
                                        query = UserProfiles.Queries.userProfilesDisplayUserPlatformNamesByUserIds,
                                    })
                                    useMemo_7 = React.useMemo
                                    v15 = {u328.data}
                                    combinedName = useMemo_7(
                                        function() -- Line: 326; upvalues: u328 (val), UserProfiles (upval), a1 (val)
                                            if not u328.data then
                                                return nil
                                            end

                                            return UserProfiles.Selectors.getCombinedNameFromId(u328.data, a1.item.id)
                                        end,
                                        v15
                                    )
                                    useMemo_8 = React.useMemo
                                    v15 = {u328.data}
                                    platformName = useMemo_8(
                                        function() -- Line: 334; upvalues: u328 (val), UserProfiles (upval), a1 (val)
                                            if not u328.data then
                                                return nil
                                            end

                                            return UserProfiles.Selectors.getPlatformNameFromId(u328.data, a1.item.id)
                                        end,
                                        v15
                                    )
                                    useMemo_9 = React.useMemo
                                    v15 = {u328.data, a1.item.id}
                                    platformProfileId = useMemo_9(
                                        function() -- Line: 342; upvalues: u328 (val), UserProfiles (upval), a1 (val)
                                            if not u328.data then
                                                return nil
                                            end

                                            return UserProfiles.Selectors.getPlatformProfileIdFromId(u328.data, a1.item.id)
                                        end,
                                        v15
                                    )
                                end

                                dispatch = 79
                            end
                        elseif dispatch < 81 then
                            if dispatch < 80 then
                                v12 = nil
                                dispatch = if not FFlagSocialCarouselShowPlusBadge then 81 else 80
                            else
                                v12 = UserProfiles.Hooks.useIsRobloxSubscriber(a1.item.id)
                                dispatch = 81
                            end
                        elseif dispatch < 82 then
                            v15, v16 = React.useState(false)
                            u388 = v15
                            u389 = v16
                            setOpenGameJoinCardUserId = u140.setOpenGameJoinCardUserId
                            dispatch = if not setOpenGameJoinCardUserId then 86 else 82
                        elseif dispatch < 83 then
                            dispatch = if u140.openGameJoinCardUserId == a1.item.id then
                                84
                            else
                                83
                        else
                            u388 = false
                            dispatch = 85
                        end
                    elseif dispatch < 88 then
                        if dispatch < 86 then
                            if dispatch < 85 then
                                u388 = true
                                dispatch = 85
                            else
                                function u389(a1_2) -- Line: 362; upvalues: setOpenGameJoinCardUserId (val), a1 (val)
                                    if a1_2 then
                                        setOpenGameJoinCardUserId(a1.item.id)
                                        return
                                    end

                                    setOpenGameJoinCardUserId(function(a1_2)
                                        -- Line: 366
                                        -- upvalues: a1 (upval)
                                        -- types: a1_2: string?
                                        if a1_2 == a1.item.id then
                                            return nil
                                        end

                                        return a1_2
                                    end)
                                end

                                dispatch = 86
                            end
                        elseif dispatch < 87 then
                            dispatch = if not FFlagSocialCarouselBuildPresence then 88 else 87
                        else
                            u477 = useBuildCard({
                                userId = a1.item.id,
                                playerName = combinedName or "",
                                presence = a1.item.presence,
                                preferredInput = preferredInput,
                                isPhoneOrTablet = isPhoneOrTablet,
                                anchorRef = u4,
                            })
                            dispatch = 89
                        end
                    elseif dispatch < 90 then
                        if dispatch < 89 then
                            u477 = nil
                            dispatch = 89
                        else
                            dispatch = if not FFlagMobileGameJoinCardGamepadSupport then 91 else 90
                        end
                    elseif dispatch < 91 then
                        v17 = u31
                        dispatch = 92
                    elseif dispatch < 92 then
                        v17 = nil
                        dispatch = 92
                    else
                        dispatch = if FFlagMobileGameJoinCardGamepadSupport then 94 else 93
                    end
                elseif dispatch < 102 then
                    if dispatch < 97 then
                        if dispatch < 95 then
                            if dispatch < 94 then
                                dispatch = if not FFlagDesktopGameJoinCardGamepadSupport then 95 else 94
                            else
                                v18 = u25
                                dispatch = 96
                            end
                        elseif dispatch < 96 then
                            v18 = nil
                            dispatch = 96
                        else
                            dispatch = if not FFlagSocialCarouselInGameTitleMarquee then 98 else 97
                        end
                    elseif dispatch < 99 then
                        joinSheetUserIdRef = if dispatch < 98 then u140.joinSheetUserIdRef else nil
                        dispatch = 99
                    elseif dispatch < 100 then
                        u580 = nil
                        dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 101 else 100
                    elseif dispatch < 101 then
                        useCallback = React.useCallback
                        v19 = {u8, a1.item.id}
                        u580 = useCallback(
                            function()
                                -- Line: 400
                                -- upvalues: FFlagEnableSplitPane (upval), u8 (val), AppPage (upval), a1 (val)
                                -- upvalues: Enums_2 (upval)
                                (if not FFlagEnableSplitPane then u8.navigate else u8.push)(
                                    AppPage.ProfilePlatform,
                                    {
                                        detail = a1.item.id,
                                        extraProps = {source = Enums_2.Sources.HomePageFriendsCarousel},
                                    }
                                )
                            end,
                            v19
                        )
                        dispatch = 101
                    else
                        u600 = FFlagSocialCarouselInGamePlayIcon
                        dispatch = if not u600 then 108 else 102
                    end
                elseif dispatch < 107 then
                    if dispatch < 104 then
                        if dispatch < 103 then
                            u600 = false
                            dispatch = if a1.item.onActivated ~= nil then 108 else 103
                        else
                            u600 = false
                            dispatch = if a1.item.tileType ~= Tile.Friend then 108 else 104
                        end
                    elseif dispatch < 105 then
                        u600 = false
                        dispatch = if a1.item.presence == nil then 108 else 105
                    elseif dispatch < 106 then
                        dispatch = if a1.item.presence.userPresenceType
                            == PresenceTypes.InGame then
                            107
                        else
                            106
                    else
                        u600 = false
                        dispatch = 108
                    end
                elseif dispatch < 109 then
                    if dispatch < 108 then
                        u600 = true
                        dispatch = 108
                    else
                        mostFrequentUniverseId = nil
                        u663 = nil
                        dispatch = if not FFlagCoplayHistoryGameJoinCard then 126 else 109
                    end
                elseif dispatch < 110 then
                    v20 = not u25
                    dispatch = if v20 then 112 else 110
                elseif dispatch < 111 then
                    v20 = FFlagConsoleOpenGameJoinCard
                    dispatch = if v20 then 112 else 111
                else
                    v20 = FFlagConsoleOpenMobileGameJoinCard and u31
                    dispatch = 112
                end
            elseif dispatch < 131 then
                if dispatch < 121 then
                    if dispatch < 116 then
                        if dispatch < 114 then
                            if dispatch < 113 then
                                v21 = v20
                                dispatch = if not v21 then 120 else 113
                            else
                                v21 = false
                                dispatch = if a1.item.onActivated ~= nil then 120 else 114
                            end
                        elseif dispatch < 115 then
                            v21 = false
                            dispatch = if a1.item.tileType ~= Tile.Friend then 120 else 115
                        else
                            v21 = false
                            dispatch = if a1.item.presence == nil then 120 else 116
                        end
                    elseif dispatch < 118 then
                        if dispatch < 117 then
                            v21 = false
                            dispatch = if a1.item.presence.userPresenceType
                                ~= PresenceTypes.Online then
                                120
                            else
                                117
                        else
                            isInBuild = FFlagSocialCarouselBuildPresence
                            dispatch = if not isInBuild then 119 else 118
                        end
                    elseif dispatch < 119 then
                        isInBuild = u477.isInBuild
                        dispatch = 119
                    elseif dispatch < 120 then
                        v21 = not isInBuild
                        dispatch = 120
                    else
                        v22 = useFriendCoplayHistory(a1.item.id, v21)
                        dispatch = if not v21 then 122 else 121
                    end
                elseif dispatch < 126 then
                    if dispatch < 123 then
                        mostFrequentUniverseId = if dispatch < 122 then v22.mostFrequentUniverseId else nil
                        dispatch = 123
                    elseif dispatch < 124 then
                        dispatch = if mostFrequentUniverseId ~= nil then 125 else 124
                    else
                        u663 = not (dispatch < 125)
                        dispatch = 126
                    end
                elseif dispatch < 128 then
                    if dispatch < 127 then
                        dispatch = if not FFlagSocialCarouselInGamePlayIcon then 131 else 127
                    else
                        v20 = useJoinUserInExperience
                        id_4 = a1.item.id
                        v22 = {
                            isHomePageCarousel = true,
                            homepageCarouselAbsolutePosition = a1.index,
                            presence = a1.item.presence,
                        }
                        v23 = useAgeCheckCompletionLogger
                        dispatch = if not a1.item.presence then 129 else 128
                    end
                elseif dispatch < 129 then
                    v24 = tostring(a1.item.presence.universeId)
                    dispatch = 130
                elseif dispatch < 130 then
                    v24 = ""
                    dispatch = 130
                else
                    v22.onAgeCheckCompletion = v23(v24)
                    u690 = v20(id_4, v22)
                    dispatch = 132
                end
            elseif dispatch < 140 then
                if dispatch < 135 then
                    if dispatch < 133 then
                        if dispatch < 132 then
                            u690 = nil
                            dispatch = 132
                        else
                            useCallback_2 = React.useCallback
                            v23 = {}
                            item_3 = a1.item
                            v25 = u388
                            dispatch = if not FFlagSocialCarouselInGamePlayIcon then 134 else 133
                        end
                    else
                        v26 = if dispatch < 134 then u600 else nil
                        dispatch = 135
                    end
                elseif dispatch < 137 then
                    if dispatch < 136 then
                        dispatch = if not FFlagSocialCarouselInGamePlayIcon then 137 else 136
                    else
                        joinExperience = u690.joinExperience
                        dispatch = 138
                    end
                elseif dispatch < 138 then
                    joinExperience = nil
                    dispatch = 138
                elseif dispatch < 139 then
                    dispatch = if not FFlagSocialCarouselInGamePlayIcon then 140 else 139
                else
                    isLoading = u690.isLoading
                    dispatch = 141
                end
            elseif dispatch < 145 then
                if dispatch < 142 then
                    if dispatch < 141 then
                        isLoading = nil
                        dispatch = 141
                    else
                        dispatch = if not FFlagSocialCarouselInGamePlayIcon then 143 else 142
                    end
                elseif dispatch < 143 then
                    eventIngest = u140.eventIngest
                    dispatch = 144
                elseif dispatch < 144 then
                    eventIngest = nil
                    dispatch = 144
                else
                    dispatch = if not FFlagSocialCarouselInGameTitleMarquee then 146 else 145
                end
            elseif dispatch < 147 then
                v31 = if dispatch < 146 then joinSheetUserIdRef else nil
                dispatch = 147
            elseif dispatch < 148 then
                v32 = FFlagSocialCarouselBuildPresence and u477
                dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 149 else 148
            else
                v33 = if dispatch < 149 then u187 else nil
                dispatch = 150
            end
        elseif dispatch < 225 then
            if dispatch < 187 then
                if dispatch < 168 then
                    if dispatch < 159 then
                        if dispatch < 154 then
                            if dispatch < 152 then
                                if dispatch < 151 then
                                    dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 152 else 151
                                else
                                    v34 = u580
                                    dispatch = 153
                                end
                            elseif dispatch < 153 then
                                v34 = nil
                                dispatch = 153
                            else
                                dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 155 else 154
                            end
                        elseif dispatch < 156 then
                            v35 = if dispatch < 155 then u8 else nil
                            dispatch = 156
                        elseif dispatch < 157 then
                            v23[1] = item_3
                            v23[2] = v25
                            v23[3] = v26
                            v23[4] = joinExperience
                            v23[5] = isLoading
                            v23[6] = eventIngest
                            v23[7] = v17
                            v23[8] = v18
                            v23[9] = v31
                            v23[10] = v32
                            v23[11] = v33
                            v23[12] = v34
                            v23[13] = v35
                            v23[14] = u235
                            v23[15] = u6
                            v23[16] = userPressed
                            v24 = u25
                            index = a1.index
                            v26 = u31
                            dispatch = if not FFlagMobileGameJoinCardVideo then 158 else 157
                        else
                            isJoinCardVideoEnabled = if dispatch < 158 then
                                u140.isJoinCardVideoEnabled
                            else
                                nil
                            dispatch = 159
                        end
                    elseif dispatch < 163 then
                        if dispatch < 161 then
                            if dispatch < 160 then
                                dispatch = if not FFlagMobileGameJoinCardVideo then 161 else 160
                            else
                                videoPlaybackContext = u140.videoPlaybackContext
                                dispatch = 162
                            end
                        elseif dispatch < 162 then
                            videoPlaybackContext = nil
                            dispatch = 162
                        else
                            dispatch = if not FFlagCoplayHistoryGameJoinCard then 164 else 163
                        end
                    elseif dispatch < 165 then
                        v29 = if dispatch < 164 then u663 else nil
                        dispatch = 165
                    elseif dispatch < 166 then
                        dispatch = if not FFlagCoplayHistoryGameJoinCard then 167 else 166
                    else
                        v30 = if dispatch < 167 then mostFrequentUniverseId else nil
                        dispatch = 168
                    end
                elseif dispatch < 177 then
                    if dispatch < 172 then
                        if dispatch < 170 then
                            if dispatch < 169 then
                                v23[17] = v24
                                v23[18] = index
                                v23[19] = v26
                                v23[20] = u263
                                v23[21] = isJoinCardVideoEnabled
                                v23[22] = videoPlaybackContext
                                v23[23] = v29
                                v23[24] = v30
                                u1253 = useCallback_2(
                                    function(a1_2, a2)
                                        -- Line: 446
                                        -- upvalues: FFlagSocialCarouselInGamePlayIcon (upval), u600 (val), u690 (val)
                                        -- upvalues: TILE_CLICK_TARGETS (upval), a1 (val), DiscoveryAnalytics (upval)
                                        -- upvalues: u140 (val), HttpService (upval), userPressed (val), u235 (val)
                                        -- upvalues: PresenceTypes (upval), u25 (ref)
                                        -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), u187 (ref)
                                        -- upvalues: u580 (ref), FFlagConsoleOpenMobileGameJoinCard (upval), u31 (ref)
                                        -- upvalues: FFlagConsoleOpenGameJoinCard (upval), u6 (val)
                                        -- upvalues: PlayerContextualMenu (upval), u263 (val), u245 (upval)
                                        -- upvalues: Enums (upval), IXPService (upval), u244 (upval)
                                        -- upvalues: GameJoinCardTTI (upval), joinSheetUserIdRef (val), u8 (val)
                                        -- upvalues: AppPage (upval), FFlagMobileGameJoinCardVideo (upval), u389 (ref)
                                        -- upvalues: u388 (ref), FFlagSocialCarouselBuildPresence (upval), u477 (val)
                                        -- upvalues: FFlagCoplayHistoryGameJoinCard (upval), u663 (ref)
                                        -- upvalues: mostFrequentUniverseId (ref), FFlagEnableSplitPane (upval)
                                        -- upvalues: Enums_2 (upval)
                                        -- types: a2: string?
                                        local GameJoinCard, GameJoinCard_2, isJoinCardVideoEnabled,
                                            isJoinCardVideoEnabled_2, navigate, navigate_2, presence, push, v1, v2,
                                            v3, v4, v5, videoPlaybackContext, videoPlaybackContext_2
                                        local dispatch = 0

                                        while true do
                                            if dispatch < 36 then
                                                if dispatch < 18 then
                                                    if dispatch < 9 then
                                                        if dispatch < 4 then
                                                            dispatch = if dispatch < 2 then
                                                                if dispatch < 1 then
                                                                    if not FFlagSocialCarouselInGamePlayIcon then
                                                                        15
                                                                    else
                                                                        1
                                                                else
                                                                    if not u600 then 15 else 2
                                                            else
                                                                if dispatch < 3 then
                                                                    if u690.isLoading then 15 else 3
                                                                else
                                                                    if a2
                                                                        ~= TILE_CLICK_TARGETS.PLAY_ICON then
                                                                        15
                                                                    else
                                                                        4
                                                        elseif dispatch < 6 then
                                                            if dispatch < 5 then
                                                                presence = a1.item.presence
                                                                dispatch = if not presence then 7 else 5
                                                            else
                                                                dispatch = if presence.placeId == nil then
                                                                    7
                                                                else
                                                                    6
                                                            end
                                                        elseif dispatch < 7 then
                                                            v2 = tostring(presence.placeId)
                                                            dispatch = 8
                                                        elseif dispatch < 8 then
                                                            v2 = ""
                                                            dispatch = 8
                                                        else
                                                            dispatch = if not presence then 10 else 9
                                                        end
                                                    elseif dispatch < 13 then
                                                        if not (dispatch < 11) then
                                                            dispatch = if dispatch < 12 then
                                                                if v2 == "" then 14 else 12
                                                            else
                                                                if v3 == nil then 14 else 13
                                                        else
                                                            v3 = if dispatch < 10 then
                                                                tonumber(presence.rootPlaceId)
                                                            else
                                                                nil
                                                            dispatch = 11
                                                        end
                                                    elseif dispatch < 15 then
                                                        if not (dispatch < 14) then
                                                            userPressed(
                                                                u235,
                                                                {absolutePosition = a1.index, tileClickTarget = a2}
                                                            )

                                                            u690.joinExperience()

                                                            return
                                                        end

                                                        DiscoveryAnalytics.Events.gamePlayIntent(
                                                            u140.eventIngest,
                                                            DiscoveryAnalytics.Constants.Context.PeopleListInHomePage,
                                                            {placeId = v2, rootPlaceId = v3, friendId = a1.item.id, joinAttemptId = HttpService:GenerateGUID(false)}
                                                        )

                                                        dispatch = 14
                                                    elseif dispatch < 16 then
                                                        dispatch = if not a1.item.onActivated then
                                                            17
                                                        else
                                                            16
                                                    elseif dispatch < 17 then
                                                        a1.item.onActivated(a1.item)

                                                        dispatch = 68
                                                    else
                                                        v1 = false
                                                        dispatch = if a1.item.presence == nil then
                                                            21
                                                        else
                                                            18
                                                    end
                                                elseif dispatch < 27 then
                                                    if dispatch < 22 then
                                                        if dispatch < 20 then
                                                            if dispatch < 19 then
                                                                dispatch = if a1.item.presence.userPresenceType
                                                                    == PresenceTypes.InGame then
                                                                    20
                                                                else
                                                                    19
                                                            else
                                                                v1 = false
                                                                dispatch = 21
                                                            end
                                                        elseif dispatch < 21 then
                                                            v1 = true
                                                            dispatch = 21
                                                        else
                                                            v2 = u25 and v1
                                                            dispatch = if not FFlagShowRequestsInCarouselForAllUsers then
                                                                25
                                                            else
                                                                22
                                                        end
                                                    elseif dispatch < 24 then
                                                        dispatch = if dispatch < 23 then
                                                            if not u187 then 25 else 23
                                                        else
                                                            if not u580 then 25 else 24
                                                    elseif dispatch < 25 then
                                                        u580()

                                                        dispatch = 68
                                                    else
                                                        dispatch = if dispatch < 26 then
                                                            if not v2 then 31 else 26
                                                        else
                                                            if not FFlagConsoleOpenMobileGameJoinCard then
                                                                29
                                                            else
                                                                27
                                                    end
                                                elseif dispatch < 31 then
                                                    if dispatch < 29 then
                                                        dispatch = if dispatch < 28 then
                                                            if not u31 then 29 else 28
                                                        else
                                                            if v1 then 31 else 29
                                                    elseif dispatch < 30 then
                                                        dispatch = if FFlagConsoleOpenGameJoinCard then 31 else 30
                                                    else
                                                        u6(
                                                            PlayerContextualMenu.openPlayerContextualMenu({subjectUserId = a1.item.id, subjectPresence = u263, robloxFriendshipStatus = u245(a1.item), friendshipOriginSourceType = Enums.FriendshipOriginSourceType.FriendRecommendations.rawValue()})
                                                        )

                                                        dispatch = 68
                                                    end
                                                elseif dispatch < 33 then
                                                    dispatch = if dispatch < 32 then
                                                        if not a1.item.presence then 44 else 32
                                                    else
                                                        if a1.item.presence.userPresenceType
                                                            ~= PresenceTypes.InGame then
                                                            44
                                                        else
                                                            33
                                                elseif dispatch < 34 then
                                                    IXPService:LogFlagLinkedUserLayerExposure(u244)

                                                    dispatch = if not u31 then 43 else 34
                                                elseif dispatch < 35 then
                                                    GameJoinCardTTI.trackMobileCardClickStart()

                                                    dispatch = if joinSheetUserIdRef == nil then 36 else 35
                                                else
                                                    joinSheetUserIdRef.current = a1.item.id
                                                    dispatch = 36
                                                end
                                            elseif dispatch < 54 then
                                                if dispatch < 45 then
                                                    if dispatch < 40 then
                                                        if dispatch < 38 then
                                                            if dispatch < 37 then
                                                                navigate = u8.navigate
                                                                GameJoinCard = AppPage.GameJoinCard
                                                                v5 = {userId = a1.item.id, homepageCarouselAbsolutePosition = a1.index}
                                                                dispatch = if not FFlagMobileGameJoinCardVideo then
                                                                    38
                                                                else
                                                                    37
                                                            else
                                                                isJoinCardVideoEnabled = u140.isJoinCardVideoEnabled
                                                                dispatch = 39
                                                            end
                                                        elseif dispatch < 39 then
                                                            isJoinCardVideoEnabled = nil
                                                            dispatch = 39
                                                        else
                                                            v5.isBannerVideoEnabled = isJoinCardVideoEnabled
                                                            dispatch = if not FFlagMobileGameJoinCardVideo then
                                                                41
                                                            else
                                                                40
                                                        end
                                                    elseif dispatch < 42 then
                                                        videoPlaybackContext = if dispatch < 41 then
                                                            u140.videoPlaybackContext
                                                        else
                                                            nil
                                                        dispatch = 42
                                                    elseif dispatch < 43 then
                                                        v5.videoPlaybackContext = videoPlaybackContext
                                                        navigate(GameJoinCard, v5)

                                                        dispatch = 68
                                                    elseif dispatch < 44 then
                                                        u389(not u388)

                                                        dispatch = 68
                                                    else
                                                        dispatch = if not FFlagSocialCarouselBuildPresence then
                                                            48
                                                        else
                                                            45
                                                    end
                                                elseif dispatch < 49 then
                                                    if dispatch < 47 then
                                                        dispatch = if dispatch < 46 then
                                                            if not u477.isInBuild then 48 else 46
                                                        else
                                                            if not u477.canOpen then 48 else 47
                                                    elseif dispatch < 48 then
                                                        u477.onActivated()

                                                        dispatch = 68
                                                    else
                                                        dispatch = if not FFlagCoplayHistoryGameJoinCard then
                                                            61
                                                        else
                                                            49
                                                    end
                                                elseif dispatch < 51 then
                                                    dispatch = if dispatch < 50 then
                                                        if not u663 then 61 else 50
                                                    else
                                                        if not u31 then 60 else 51
                                                elseif dispatch < 52 then
                                                    GameJoinCardTTI.trackMobileCardClickStart()

                                                    dispatch = if joinSheetUserIdRef == nil then 53 else 52
                                                elseif dispatch < 53 then
                                                    joinSheetUserIdRef.current = a1.item.id
                                                    dispatch = 53
                                                else
                                                    navigate_2 = u8.navigate
                                                    GameJoinCard_2 = AppPage.GameJoinCard
                                                    v5 = {isCoplayInviteCard = true, userId = a1.item.id, homepageCarouselAbsolutePosition = a1.index, universeId = mostFrequentUniverseId}
                                                    dispatch = if not FFlagMobileGameJoinCardVideo then 55 else 54
                                                end
                                            elseif dispatch < 63 then
                                                if dispatch < 58 then
                                                    if dispatch < 56 then
                                                        isJoinCardVideoEnabled_2 = if dispatch < 55 then
                                                            u140.isJoinCardVideoEnabled
                                                        else
                                                            nil
                                                        dispatch = 56
                                                    elseif dispatch < 57 then
                                                        v5.isBannerVideoEnabled = isJoinCardVideoEnabled_2
                                                        dispatch = if not FFlagMobileGameJoinCardVideo then
                                                            58
                                                        else
                                                            57
                                                    else
                                                        videoPlaybackContext_2 = u140.videoPlaybackContext
                                                        dispatch = 59
                                                    end
                                                elseif dispatch < 60 then
                                                    if dispatch < 59 then
                                                        videoPlaybackContext_2 = nil
                                                        dispatch = 59
                                                    else
                                                        v5.videoPlaybackContext = videoPlaybackContext_2
                                                        navigate_2(GameJoinCard_2, v5)

                                                        dispatch = 68
                                                    end
                                                elseif dispatch < 61 then
                                                    u389(not u388)

                                                    dispatch = 68
                                                else
                                                    dispatch = if dispatch < 62 then
                                                        if not FFlagShowRequestsInCarouselForAllUsers then
                                                            64
                                                        else
                                                            62
                                                    else
                                                        if not u580 then 64 else 63
                                                end
                                            elseif dispatch < 68 then
                                                if dispatch < 65 then
                                                    if dispatch < 64 then
                                                        u580()

                                                        dispatch = 68
                                                    else
                                                        dispatch = if not FFlagEnableSplitPane then 66 else 65
                                                    end
                                                elseif dispatch < 66 then
                                                    push = u8.push
                                                    dispatch = 67
                                                elseif dispatch < 67 then
                                                    push = u8.navigate
                                                    dispatch = 67
                                                else
                                                    push(
                                                        AppPage.ProfilePlatform,
                                                        {detail = a1.item.id, extraProps = {source = Enums_2.Sources.HomePageFriendsCarousel}}
                                                    )

                                                    dispatch = 68
                                                end
                                            elseif dispatch < 70 then
                                                if dispatch < 69 then
                                                    v1 = userPressed
                                                    v2 = u235
                                                    v3 = {absolutePosition = a1.index}
                                                    dispatch = if not FFlagSocialCarouselInGamePlayIcon then
                                                        71
                                                    else
                                                        69
                                                else
                                                    dispatch = if not u600 then 71 else 70
                                                end
                                            else
                                                if dispatch < 71 then
                                                    v4 = a2
                                                else
                                                    if not (dispatch < 72) then
                                                        v3.tileClickTarget = v4
                                                        v1(v2, v3)

                                                        return
                                                    end

                                                    v4 = nil
                                                end

                                                dispatch = 72
                                            end
                                        end
                                    end,
                                    v23
                                )
                                dispatch = if not FFlagSocialCarouselInGamePlayIcon then 170 else 169
                            else
                                v24 = {u1253}
                                v22 = React.useCallback(
                                    function() -- Line: 589; upvalues: u1253 (val), TILE_CLICK_TARGETS (upval)
                                        u1253(nil, TILE_CLICK_TARGETS.AVATAR)
                                    end,
                                    v24
                                )
                                dispatch = 171
                            end
                        elseif dispatch < 171 then
                            v22 = u1253
                            dispatch = 171
                        else
                            dispatch = if not FFlagSocialCarouselInGamePlayIcon then 173 else 172
                        end
                    elseif dispatch < 174 then
                        if dispatch < 173 then
                            v25 = {u1253}
                            v23 = React.useCallback(
                                function() -- Line: 594; upvalues: u1253 (val), TILE_CLICK_TARGETS (upval)
                                    u1253(nil, TILE_CLICK_TARGETS.TILE_TEXT)
                                end,
                                v25
                            )
                        else
                            v23 = nil
                        end

                        dispatch = 174
                    elseif dispatch < 175 then
                        dispatch = if not FFlagSocialCarouselInGamePlayIcon then 176 else 175
                    else
                        if dispatch < 176 then
                            v26 = {u1253}
                            v24 = React.useCallback(
                                function() -- Line: 599; upvalues: u1253 (val), TILE_CLICK_TARGETS (upval)
                                    u1253(nil, TILE_CLICK_TARGETS.PLAY_ICON)
                                end,
                                v26
                            )
                        else
                            v24 = nil
                        end

                        dispatch = 177
                    end
                elseif dispatch < 182 then
                    if dispatch < 179 then
                        if dispatch < 178 then
                            useMemo_10 = React.useMemo
                            v27 = {}
                            item_4 = a1.item
                            v28 = u187
                            friendRequestLabel = u159.friendRequestLabel
                            suggestedLabel = u159.suggestedLabel
                            dispatch = if not FFlagCoplayHistoryGameJoinCard then 179 else 178
                        else
                            v31 = u663
                            dispatch = 180
                        end
                    elseif dispatch < 180 then
                        v31 = nil
                        dispatch = 180
                    elseif dispatch < 181 then
                        dispatch = if not FFlagCoplayHistoryGameJoinCard then 182 else 181
                    else
                        playedWithLabel = u159.playedWithLabel
                        dispatch = 183
                    end
                elseif dispatch < 184 then
                    if dispatch < 183 then
                        playedWithLabel = nil
                        dispatch = 183
                    else
                        v27[1] = item_4
                        v27[2] = v28
                        v27[3] = friendRequestLabel
                        v27[4] = suggestedLabel
                        v27[5] = v31
                        v27[6] = playedWithLabel
                        v25 = useMemo_10(
                            function()
                                -- Line: 605
                                -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), u187 (ref), u159 (val)
                                -- upvalues: a1 (val), Tile (upval), PresenceTypes (upval)
                                -- upvalues: FFlagCoplayHistoryGameJoinCard (upval), u663 (ref)
                                if FFlagShowRequestsInCarouselForAllUsers and u187 then
                                    return u159.friendRequestLabel
                                end

                                if a1.item.tileType == Tile.Recommendation then
                                    return u159.suggestedLabel
                                end

                                if a1.item.presence
                                    and a1.item.presence.userPresenceType == PresenceTypes.InGame then
                                    return a1.item.presence.lastLocation
                                end

                                if FFlagCoplayHistoryGameJoinCard and u663 then
                                    return u159.playedWithLabel
                                end

                                return nil
                            end,
                            v27
                        )
                        dispatch = if not FFlagSocialCarouselBuildPresence then 186 else 184
                    end
                elseif dispatch < 185 then
                    dispatch = if not u477.isInBuild then 186 else 185
                else
                    contextualInfo = if dispatch < 186 then u477.contextualInfo else nil
                    dispatch = 187
                end
            elseif dispatch < 206 then
                if dispatch < 196 then
                    if dispatch < 191 then
                        if dispatch < 189 then
                            if dispatch < 188 then
                                v28, v29 = React.useState(nil)
                                v27 = v28
                                u1399 = v29
                                u1403 = React.useRef(nil)
                                useCallback_6 = React.useCallback
                                v31 = {}
                                item_5 = a1.item
                                index_2 = a1.index
                                dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 189 else 188
                            else
                                v34 = u580
                                dispatch = 190
                            end
                        elseif dispatch < 190 then
                            v34 = nil
                            dispatch = 190
                        else
                            dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 192 else 191
                        end
                    elseif dispatch < 193 then
                        navigate = if dispatch < 192 then nil else u8.navigate
                        dispatch = 193
                    elseif dispatch < 194 then
                        dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 195 else 194
                    else
                        push = if dispatch < 195 then nil else u8.push
                        dispatch = 196
                    end
                elseif dispatch < 201 then
                    if dispatch < 198 then
                        if dispatch < 197 then
                            v31[1] = item_5
                            v31[2] = index_2
                            v31[3] = v34
                            v31[4] = navigate
                            v31[5] = push
                            v31[6] = userPressed
                            v31[7] = u235
                            u1501 = useCallback_6(
                                function()
                                    -- Line: 637
                                    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), u580 (ref)
                                    -- upvalues: FFlagEnableSplitPane (upval), u8 (val), AppPage (upval), a1 (val)
                                    -- upvalues: Enums_2 (upval), userPressed (val), u235 (val)
                                    if not FFlagShowRequestsInCarouselForAllUsers or not u580 then
                                        (if not FFlagEnableSplitPane then u8.navigate else u8.push)(
                                            AppPage.ProfilePlatform,
                                            {
                                                detail = a1.item.id,
                                                extraProps = {source = Enums_2.Sources.HomePageFriendsCarousel},
                                            }
                                        )
                                    else
                                        u580()
                                    end

                                    userPressed(
                                        u235,
                                        {absolutePosition = a1.index}
                                    )
                                end,
                                v31
                            )
                            v32 = {u1501}
                            v30 = React.useMemo(
                                function() -- Line: 664; upvalues: u1501 (val), FocusNavigationEventNameEnum (upval)
                                    return {
                                        {
                                            onActivated = u1501,
                                            focusEventName = FocusNavigationEventNameEnum.ViewProfile,
                                        },
                                        {
                                            onActivated = function() -- Line: 670
                                            end,
                                        },
                                    }
                                end,
                                v32
                            )
                            v33 = {u1399}
                            v31 = React.useCallback(
                                function(a1) -- Line: 674; upvalues: u1403 (val), u1399 (ref); types: a1: userdata?
                                    u1403.current = a1

                                    if u1399 then
                                        u1399(a1)
                                    end
                                end,
                                v33
                            )
                            useEffect = React.useEffect
                            v34 = {a1.index}

                            useEffect(
                                function() -- Line: 681; upvalues: u140 (val), u4 (val), a1 (val)
                                    if u140.unifiedLogging then
                                        u140.unifiedLogging.tagTileForImpressions(u4, a1.index)
                                    end
                                end,
                                v34
                            )

                            React.useEffect(
                                function()
                                    -- Line: 687
                                    -- upvalues: u140 (val), Constants (upval)
                                    -- upvalues: FFlagSocialCarouselEnableUserSeenEvents (upval)
                                    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), userSeen (val)
                                    -- upvalues: a1 (val)
                                    u140.onSuccessfulRender(Constants.ANALYTICS.UI_LOADING_EVENTS.CAROUSEL_FRIEND)

                                    if FFlagSocialCarouselEnableUserSeenEvents
                                        and not FFlagShowRequestsInCarouselForAllUsers then
                                        userSeen(
                                            a1.item,
                                            {absolutePosition = a1.index}
                                        )
                                    end
                                end,
                                {}
                            )

                            u1635 = React.useRef(nil)
                            useEffect_3 = React.useEffect
                            v35 = {
                                u235,
                                u187,
                                u222,
                                userSeen,
                                a1.item.id,
                                a1.index,
                            }

                            useEffect_3(
                                function()
                                    -- Line: 698
                                    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval)
                                    -- upvalues: FFlagSocialCarouselEnableUserSeenEvents (upval), u187 (ref), u222 (val)
                                    -- upvalues: u1635 (val), a1 (val), userSeen (val), u235 (val)
                                    if FFlagShowRequestsInCarouselForAllUsers
                                        and FFlagSocialCarouselEnableUserSeenEvents then
                                        if not u187 then
                                            if u1635.current ~= a1.item.id then
                                                u1635.current = a1.item.id
                                                userSeen(
                                                    u235,
                                                    {absolutePosition = a1.index}
                                                )
                                            end
                                        elseif u222 and u1635.current ~= a1.item.id then
                                            u1635.current = a1.item.id
                                            userSeen(
                                                u235,
                                                {absolutePosition = a1.index}
                                            )
                                        end
                                    end
                                end,
                                v35
                            )

                            dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 198 else 197
                        else
                            useEffect_4 = React.useEffect
                            v35 = {
                                a1.item.id,
                                a1.index,
                                u235,
                                a1.onTileContentChanged,
                            }

                            useEffect_4(
                                function() -- Line: 723; upvalues: a1 (val), u235 (val)
                                    if a1.onTileContentChanged then
                                        a1.onTileContentChanged(a1.item.id, a1.index, u235)
                                    end
                                end,
                                v35
                            )

                            dispatch = 199
                        end
                    elseif dispatch < 199 then
                        useEffect_5 = React.useEffect
                        v35 = {a1.item.id, a1.index}

                        useEffect_5(
                            function() -- Line: 736; upvalues: a1 (val)
                                if a1.onTileContentChanged then
                                    a1.onTileContentChanged(a1.item.id, a1.index)
                                end
                            end,
                            v35
                        )

                        dispatch = 199
                    elseif dispatch < 200 then
                        id = a1.item.id
                        v37 = {id, setOpenGameJoinCardUserId}
                        v33 = React.useCallback(
                            function() -- Line: 750; upvalues: setOpenGameJoinCardUserId (val), id (val), u389 (ref)
                                if setOpenGameJoinCardUserId then
                                    setOpenGameJoinCardUserId(function(a1)
                                        -- Line: 752
                                        -- upvalues: id (upval)
                                        -- types: a1: string?
                                        if a1 == id then
                                            return nil
                                        end

                                        return a1
                                    end)
                                    return
                                end

                                if u389 then
                                    u389(false)
                                end
                            end,
                            v37
                        )
                        v35 = isConsoleCard
                        dispatch = if not v35 then 201 else 200
                    else
                        v35 = not FFlagConsoleOpenGameJoinCard
                        dispatch = 201
                    end
                elseif dispatch < 203 then
                    dispatch = if dispatch < 202 then
                        if not FFlagConsoleOpenGameJoinCard then 204 else 202
                    else
                        if not isConsoleCard then 204 else 203
                elseif dispatch < 204 then
                    v36 = nil
                    dispatch = 208
                else
                    dispatch = if dispatch < 205 then
                        if not FFlagDesktopGameJoinCardGamepadSupport then 207 else 205
                    else
                        if isConsoleCard then 207 else 206
                end
            elseif dispatch < 215 then
                if dispatch < 210 then
                    if dispatch < 208 then
                        v36 = if dispatch < 207 then nil else v27
                        dispatch = 208
                    elseif dispatch < 209 then
                        v37 = useGameJoinCardNavigation(v36, v35, u4)
                        presence_2 = a1.item.presence
                        v38 = presence_2
                        dispatch = if not v38 then 212 else 209
                    else
                        dispatch = if presence_2.userPresenceType == PresenceTypes.InGame then
                            211
                        else
                            210
                    end
                elseif dispatch < 212 then
                    v38 = not (dispatch < 211)
                    dispatch = 212
                elseif dispatch < 213 then
                    dispatch = if u388 then 214 else 213
                elseif dispatch < 214 then
                    v39 = v37
                    dispatch = if not v39 then 220 else 214
                else
                    dispatch = if v38 then 217 else 215
                end
            elseif dispatch < 220 then
                if dispatch < 217 then
                    if dispatch < 216 then
                        v39 = FFlagCoplayHistoryGameJoinCard
                        dispatch = if not v39 then 220 else 216
                    else
                        v39 = u663
                        dispatch = if not v39 then 220 else 217
                    end
                elseif dispatch < 218 then
                    dispatch = if u263 ~= nil then 219 else 218
                else
                    v39 = not (dispatch < 219)
                    dispatch = 220
                end
            elseif dispatch < 222 then
                if dispatch < 221 then
                    v40 = v38
                    dispatch = if not v40 then 223 else 221
                else
                    v40 = isConsoleCard
                    dispatch = if not v40 then 223 else 222
                end
            elseif dispatch < 223 then
                v40 = v39
                dispatch = 223
            elseif dispatch < 224 then
                dispatch = if not FFlagCoplayHistoryGameJoinCard then 225 else 224
            else
                u1974 = v39 and v38
                dispatch = 226
            end
        elseif dispatch < 262 then
            if dispatch < 243 then
                if dispatch < 234 then
                    if dispatch < 229 then
                        if dispatch < 227 then
                            if dispatch < 226 then
                                u1974 = v39
                                dispatch = 226
                            else
                                v43 = {u1974}
                                React.useEffect(
                                    function() -- Line: 779; upvalues: u1974 (val), IXPService (upval), u244 (upval)
                                        if u1974 then
                                            IXPService:LogFlagLinkedUserLayerExposure(u244)
                                        end
                                    end,
                                    v43
                                )

                                createElement = React.createElement
                                v42 = UserTile
                                join = Cryo.Dictionary.join
                                v44 = a1
                                v45 = {}
                                dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 228 else 227
                            end
                        else
                            v46 = if dispatch < 228 then v8 else nil
                            dispatch = 229
                        end
                    elseif dispatch < 231 then
                        if dispatch < 230 then
                            v45.item = v46
                            v45.itemSize = UDim2.fromScale(1, 1)
                            v45.onActivated = v22
                            dispatch = if a1.item.tileType ~= Tile.Recommendation then
                                231
                            else
                                230
                        else
                            v46 = platformName
                            dispatch = 232
                        end
                    elseif dispatch < 232 then
                        v46 = combinedName
                        dispatch = 232
                    elseif dispatch < 233 then
                        v45.name = v46
                        v45.contextualText = v25
                        dispatch = if not FFlagShowRequestsInCarouselForAllUsers then 235 else 233
                    else
                        dispatch = if not u187 then 235 else 234
                    end
                elseif dispatch < 238 then
                    if dispatch < 236 then
                        PersonPlus = if dispatch < 235 then
                            Foundation.Enums.IconName.PersonPlus
                        else
                            nil
                        dispatch = 236
                    elseif dispatch < 237 then
                        v45.overlayIcon = PersonPlus
                        dispatch = if not FFlagSocialCarouselBuildPresence then 239 else 237
                    else
                        dispatch = if not contextualInfo then 239 else 238
                    end
                elseif dispatch < 240 then
                    text = if dispatch < 239 then contextualInfo.text else nil
                    dispatch = 240
                elseif dispatch < 241 then
                    v45.contextualInfo = text
                    dispatch = if not FFlagSocialCarouselBuildPresence then 243 else 241
                elseif dispatch < 242 then
                    dispatch = if not contextualInfo then 243 else 242
                else
                    icon = contextualInfo.icon
                    dispatch = 244
                end
            elseif dispatch < 252 then
                if dispatch < 247 then
                    if dispatch < 245 then
                        if dispatch < 244 then
                            icon = nil
                            dispatch = 244
                        else
                            v45.contextualInfoIcon = icon
                            v45.tileRef = u4
                            dispatch = if a1.item.tileType ~= Tile.Recommendation then
                                246
                            else
                                245
                        end
                    else
                        v46 = if dispatch < 246 then u170 else nil
                        dispatch = 247
                    end
                elseif dispatch < 249 then
                    if dispatch < 248 then
                        v45.titleIcon = v46
                        dispatch = if not FFlagSocialCarouselShowPlusBadge then 249 else 248
                    else
                        v46 = v12
                        dispatch = 250
                    end
                elseif dispatch < 250 then
                    v46 = nil
                    dispatch = 250
                elseif dispatch < 251 then
                    v45.isRobloxSubscriber = v46
                    dispatch = if not FFlagSocialCarouselInGamePlayIcon then 252 else 251
                else
                    v46 = u600
                    dispatch = 253
                end
            elseif dispatch < 257 then
                if dispatch < 254 then
                    if dispatch < 253 then
                        v46 = nil
                        dispatch = 253
                    else
                        v45.showPlayIcon = v46
                        dispatch = if not FFlagSocialCarouselInGamePlayIcon then 256 else 254
                    end
                elseif dispatch < 255 then
                    dispatch = if not u600 then 256 else 255
                else
                    v46 = if dispatch < 256 then v24 else nil
                    dispatch = 257
                end
            elseif dispatch < 259 then
                if dispatch < 258 then
                    v45.onPlayIconActivated = v46
                    dispatch = if not FFlagSocialCarouselInGamePlayIcon then 260 else 258
                else
                    dispatch = if not u600 then 260 else 259
                end
            elseif dispatch < 260 then
                v46 = v23
                dispatch = 261
            elseif dispatch < 261 then
                v46 = nil
                dispatch = 261
            else
                v45.onTextActivated = v46
                v41 = createElement(v42, join(v44, v45))
                createElement_2 = React.createElement
                v43 = View
                v44 = {
                    BackgroundTransparency = 1,
                    Size = a1.itemSize,
                    LayoutOrder = a1.index,
                    ref = u4,
                }
                v44.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
                v45 = {UserTile = v41}
                dispatch = if not FFlagSocialCarouselBuildPresence then 264 else 262
            end
        elseif dispatch < 281 then
            if dispatch < 271 then
                if dispatch < 266 then
                    if not (dispatch < 264) then
                        dispatch = if dispatch < 265 then
                            if not u263 then 288 else 265
                        else
                            if not presence_2 then 288 else 266
                    elseif dispatch < 263 then
                        dispatch = if not u477.isInBuild then 264 else 263
                    else
                        v46 = nil
                        dispatch = 289
                    end
                elseif dispatch < 268 then
                    if dispatch < 267 then
                        createElement_3 = React.createElement
                        v47 = DesktopGameJoinCardContainer
                        v48 = {
                            layoutOrder = 1,
                            playerName = combinedName or "",
                            platformName = platformName or "",
                            platformProfileId = platformProfileId,
                        }
                        dispatch = if not FFlagCoplayHistoryGameJoinCard then 270 else 267
                    else
                        dispatch = if not v39 then 270 else 268
                    end
                elseif dispatch < 269 then
                    dispatch = if mostFrequentUniverseId == nil then 270 else 269
                else
                    v49 = if dispatch < 270 then
                        mostFrequentUniverseId
                    else
                        tostring(presence_2.universeId)
                    dispatch = 271
                end
            elseif dispatch < 276 then
                if dispatch < 273 then
                    if dispatch < 272 then
                        v48.universeId = v49
                        v48.experienceName = presence_2.lastLocation
                        v48.userId = a1.item.id
                        v48.presence = presence_2
                        v48.anchorRef = u4
                        dispatch = if v39 == true then 273 else 272
                    else
                        v49 = false
                        dispatch = 274
                    end
                elseif dispatch < 274 then
                    v49 = true
                    dispatch = 274
                elseif dispatch < 275 then
                    v48.isOpen = v49
                    v48.onClose = v33
                    v48.homepageCarouselAbsolutePosition = a1.index
                    dispatch = if v40 == true then 276 else 275
                else
                    v49 = false
                    dispatch = 277
                end
            elseif dispatch < 278 then
                if dispatch < 277 then
                    v49 = true
                    dispatch = 277
                else
                    v48.showGamepadJoinFocus = v49
                    v48.onCardGuiObjectChanged = v31
                    v48.isFocused = v37
                    v48.isConsole = isConsoleCard
                    dispatch = if not FFlagSocialCarouselInGamePlayIcon then 279 else 278
                end
            elseif dispatch < 279 then
                v49 = u690
                dispatch = 280
            elseif dispatch < 280 then
                v49 = nil
                dispatch = 280
            else
                v48.experienceUtilities = v49
                dispatch = if not FFlagCoplayHistoryGameJoinCard then 286 else 281
            end
        elseif dispatch < 290 then
            if dispatch < 285 then
                if dispatch < 283 then
                    if dispatch < 282 then
                        v49 = false
                        dispatch = if v39 ~= true then 287 else 282
                    else
                        dispatch = if u663 == true then 284 else 283
                    end
                else
                    v49 = not (dispatch < 284)
                    dispatch = 285
                end
            elseif dispatch < 287 then
                if not (dispatch < 286) then
                    v49 = nil
                end

                dispatch = 287
            elseif dispatch < 288 then
                v48.isCoplayInviteCard = v49
                v46 = createElement_3(v47, v48)
                dispatch = 289
            elseif dispatch < 289 then
                v46 = nil
                dispatch = 289
            else
                v45.GameJoinCardPopover = v46
                dispatch = if not FFlagSocialCarouselBuildPresence then 291 else 290
            end
        elseif dispatch < 295 then
            if dispatch < 292 then
                popover = if dispatch < 291 then u477.popover else nil
                dispatch = 292
            elseif dispatch < 293 then
                v45.BuildJoinCardPopover = popover
                createElement_4 = React.createElement
                v47 = UserTileEventHandlers
                v48 = {tileRef = u4}
                dispatch = if not isDirectionalInput then 294 else 293
            else
                v49 = if dispatch < 294 then v30 else nil
                dispatch = 295
            end
        elseif dispatch < 297 then
            if dispatch < 296 then
                v48.buttons = v49

                function v48.onTileActivated() -- Line: 853
                end

                v45.TileEventHandlers = createElement_4(v47, v48)
                dispatch = if not isDirectionalInput then 298 else 296
            else
                dispatch = if not v27 then 298 else 297
            end
        else
            if dispatch < 298 then
                v46 = React.createElement(
                    UserTileEventHandlers,
                    {
                        tileRef = u1403,
                        buttons = v30,
                        onTileActivated = function() -- Line: 859
                        end,
                    }
                )
            else
                if not (dispatch < 299) then
                    v45.CardEventHandlers = v46
                    return (createElement_2(v43, v44, v45))
                end

                v46 = nil
            end

            dispatch = 299
        end
    end
end