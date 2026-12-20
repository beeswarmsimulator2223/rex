-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialContextToasts.SocialContextToasts.SocialContextToastDispatcher
-- Decompile time: 35.03 ms

local SocialContextToasts = script:FindFirstAncestor("SocialContextToasts")
local Parent = SocialContextToasts.Parent
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Promise = require(Parent.Promise)
local UsersGetPresence = require(Parent.UserLib).Requests.UsersGetPresence
local UserProfiles = require(Parent.UserProfiles)
local getCombinedNameFromId = UserProfiles.Selectors.getCombinedNameFromId
local PostSendExperienceInvite = require(Parent.GameInvite).PostSendExperienceInvite
local JoinExperience = require(Parent.NotificationsCommon).JoinExperience
local SocialContextToastDiagKeys = require(SocialContextToasts.Enums.SocialContextToastDiagKeys)
local SetToastContent = require(SocialContextToasts.Actions.SetToastContent)
local SetConfirmationModal = require(SocialContextToasts.Actions.SetConfirmationModal)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ToastTypes = require(SocialContextToasts.Enums.ToastTypes)
local SocialContextToastAnalyticsActionTypes = require(SocialContextToasts.Enums.SocialContextToastAnalyticsActionTypes)
local SocialContextToastEvents = require(SocialContextToasts.SocialContextToastEvents)
local useOneToOnePartyNudgeStartPartyRejected = require(Parent.SquadsCore.Hooks).useOneToOnePartyNudgeStartPartyRejected
local DEPRECATED_FriendsGetFriendStatuses = require(Parent.Http).Requests.DEPRECATED_FriendsGetFriendStatuses
local GetFFlagEnableReferredPlayerJoinRemoteEvent = require(Parent.SharedFlags).GetFFlagEnableReferredPlayerJoinRemoteEvent
local GetFFlagEnableReferredPlayerJoinRemoteEventForAll = require(Parent.SharedFlags).GetFFlagEnableReferredPlayerJoinRemoteEventForAll
local GetFIntMaxReferredPlayerJoinToasts = require(Parent.SharedFlags).GetFIntMaxReferredPlayerJoinToasts
local FFlagEnablePartyNudgeAfterJoin = require(Parent.SharedFlags).FFlagEnablePartyNudgeAfterJoin
local FFlagShowFriendJoinedYouToastForNonReferredJoins = require(Parent.SharedFlags).FFlagShowFriendJoinedYouToastForNonReferredJoins
local u101 = game:DefineFastInt("SocialContextToastDelay", 10)
local u105 = nil

if GetFFlagEnableReferredPlayerJoinRemoteEvent() then
    function u105() -- Line: 56; upvalues: GetFFlagEnableReferredPlayerJoinRemoteEventForAll (val)
        if GetFFlagEnableReferredPlayerJoinRemoteEventForAll() then
            return true
        end

        return false
    end
end

local function getNames(a1, a2)
    -- Line: 65
    -- upvalues: Promise (val), FFlagUserProfilePlatformProfile (val), UserProfiles (val), getCombinedNameFromId (val)
    local v1
    local u2 = {}
    local v2 = #a2

    for i = 1, v2 do
        v1 = a2[i]
        u2[i] = (tostring(v1))
    end

    return Promise.new(function(a1_2, a2_2)
        -- Line: 70
        -- upvalues: a1 (val), FFlagUserProfilePlatformProfile (upval), UserProfiles (upval), u2 (val), a2 (val)
        -- upvalues: getCombinedNameFromId (upval)
        local v1 = {}
        local userProfilesBasicNamesByUserIds = if not FFlagUserProfilePlatformProfile then
            UserProfiles.Queries.userProfilesAllNamesByUserIds
        else
            UserProfiles.Queries.userProfilesBasicNamesByUserIds
        v1.query = userProfilesBasicNamesByUserIds
        v1.variables = {userIds = u2}

        ;(a1:query(v1)):andThen(function(a1)
            -- Line: 80
            -- upvalues: a2 (upval), getCombinedNameFromId (upval), a1_2 (val)
            local v1 = {}
            local v2 = #a2

            for i = 1, v2 do
                table.insert(
                    v1,
                    {
                        userId = a2[i],
                        name = getCombinedNameFromId(a1.data, a2[i]),
                    }
                )
            end

            a1_2(v1)
        end)
    end)
end

local function sortFriendsList(a1, a2, a3) -- Line: 93; upvalues: Cryo (val)
    if not a3 then
        return a1
    end

    local v1 = Cryo.List.removeValue(a1, a2)
    table.insert(v1, 1, a2)

    return v1
end

local function showYouJoinedFriendsToast(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 103
    -- upvalues: SetToastContent (val), SocialContextToastDiagKeys (val), SocialContextToastEvents (val)
    -- upvalues: ToastTypes (val), SocialContextToastAnalyticsActionTypes (val), Cryo (val), getNames (val)
    if #a4 == 0 then
        return a2(SetToastContent(nil))
    end

    a1.analytics.Diag:reportCounter(SocialContextToastDiagKeys.YouJoinedFriends, 1)

    SocialContextToastEvents(
        a1.eventIngest,
        {
            toastType = ToastTypes.YouJoinedFriends,
            friendId = table.concat(a4, ","),
            universeId = a6,
            placeId = a7,
            actionType = SocialContextToastAnalyticsActionTypes.Shown,
        }
    )

    if a3 > 0 and a5 then
        a4 = Cryo.List.removeValue(a4, a3)
        table.insert(a4, 1, a3)
    end

    return (getNames(a1.apolloClient, a4)):andThen(function(a1)
        -- Line: 128
        -- upvalues: a2 (val), SetToastContent (upval), ToastTypes (upval)
        a2(
            SetToastContent({toastType = ToastTypes.YouJoinedFriends, userList = a1})
        )
    end)
end

local function handleFollowedPlayerDisconnected(a1, a2, a3, a4, a5, a6)
    -- Line: 136
    -- upvalues: UsersGetPresence (val), SocialContextToastDiagKeys (val), SocialContextToastEvents (val)
    -- upvalues: ToastTypes (val), SocialContextToastAnalyticsActionTypes (val), getNames (val), SetToastContent (val)
    -- upvalues: SetConfirmationModal (val), JoinExperience (val), PostSendExperienceInvite (val)
    -- types: a3: number
    local analytics = a1.analytics
    ;(UsersGetPresence(
        a1.networking,
        {a3}
    )):andThen(
        function(a1_2)
            -- Line: 139
            -- upvalues: a5 (val), analytics (val), SocialContextToastDiagKeys (upval), SocialContextToastEvents (upval)
            -- upvalues: a1 (val), ToastTypes (upval), a3 (val), a6 (val)
            -- upvalues: SocialContextToastAnalyticsActionTypes (upval), getNames (upval), a2 (val)
            -- upvalues: SetToastContent (upval), SetConfirmationModal (upval), JoinExperience (upval)
            -- upvalues: PostSendExperienceInvite (upval)
            if a1_2.responseBody
                and a1_2.responseBody.userPresences
                and #a1_2.responseBody.userPresences ~= 0 then
                local u9 = a1_2.responseBody.userPresences[1]
                local universeId = u9.universeId

                if (tostring(universeId)) == tostring(a5) then
                    analytics.Diag:reportCounter(SocialContextToastDiagKeys.FollowedFriendInOtherPlace, 1)

                    SocialContextToastEvents(
                        a1.eventIngest,
                        {
                            toastType = ToastTypes.FriendInNonRootPlace,
                            friendId = tostring(a3),
                            universeId = a5,
                            placeId = a6,
                            actionType = SocialContextToastAnalyticsActionTypes.Shown,
                        }
                    )

                    return (getNames(
                        a1.apolloClient,
                        {a3}
                    )):andThen(function(a1)
                        -- Line: 162
                        -- upvalues: a2 (upval), SetToastContent (upval), ToastTypes (upval), a3 (upval)
                        if #a1 == 0 then
                            return
                        end

                        a2(
                            SetToastContent({
                                toastType = ToastTypes.FriendInNonRootPlace,
                                joinerUserId = a3,
                                joinerName = a1[1].name,
                            })
                        )
                    end)
                end

                if universeId == nil then
                    analytics.Diag:reportCounter(SocialContextToastDiagKeys.FollowedFriendNotInGame, 1)

                    SocialContextToastEvents(
                        a1.eventIngest,
                        {
                            toastType = ToastTypes.InviteBack,
                            friendId = tostring(a3),
                            universeId = a5,
                            placeId = a6,
                            actionType = SocialContextToastAnalyticsActionTypes.Shown,
                        }
                    )

                    local function onInviteBackButtonClick()
                        -- Line: 232
                        -- upvalues: analytics (upval), SocialContextToastDiagKeys (upval)
                        -- upvalues: SocialContextToastEvents (upval), a1 (upval), ToastTypes (upval), a3 (upval)
                        -- upvalues: a5 (upval), a6 (upval), SocialContextToastAnalyticsActionTypes (upval)
                        -- upvalues: PostSendExperienceInvite (upval), a2 (upval), SetToastContent (upval)
                        analytics.Diag:reportCounter(SocialContextToastDiagKeys.InviteBackButtonClicked, 1)

                        SocialContextToastEvents(
                            a1.eventIngest,
                            {
                                toastType = ToastTypes.InviteBack,
                                friendId = tostring(a3),
                                universeId = a5,
                                placeId = a6,
                                actionType = SocialContextToastAnalyticsActionTypes.ButtonClicked,
                            }
                        )

                        ;(PostSendExperienceInvite(a1.networking, tostring(a3), tostring(a6), "SocialContextToast")):andThen(
                            function(a1)
                                -- Line: 246
                                -- upvalues: a2 (upval), SetToastContent (upval), ToastTypes (upval)
                                a2(
                                    SetToastContent({toastType = ToastTypes.InviteSuccess})
                                )
                            end,
                            function(a1)
                                -- Line: 250
                                -- upvalues: a2 (upval), SetToastContent (upval), ToastTypes (upval)
                                a2(
                                    SetToastContent({toastType = ToastTypes.InviteFailure})
                                )
                            end
                        )
                    end

                    return (getNames(
                        a1.apolloClient,
                        {a3}
                    )):andThen(function(a1)
                        -- Line: 258
                        -- upvalues: a2 (upval), SetToastContent (upval), ToastTypes (upval), a3 (upval)
                        -- upvalues: onInviteBackButtonClick (val)
                        -- types: a1: table
                        if #a1 == 0 then
                            return
                        end

                        a2(
                            SetToastContent({
                                toastType = ToastTypes.InviteBack,
                                joinerUserId = a3,
                                joinerName = a1[1].name,
                                onActivated = onInviteBackButtonClick,
                            })
                        )
                    end)
                end

                analytics.Diag:reportCounter(SocialContextToastDiagKeys.FollowedFriendInOtherUniverse, 1)

                SocialContextToastEvents(
                    a1.eventIngest,
                    {
                        toastType = ToastTypes.FollowYourFriend,
                        friendId = tostring(a3),
                        universeId = a5,
                        placeId = a6,
                        actionType = SocialContextToastAnalyticsActionTypes.Shown,
                    }
                )

                local function closeCallback(a1_2)
                    -- Line: 181
                    -- upvalues: a2 (upval), SetConfirmationModal (upval), analytics (upval)
                    -- upvalues: SocialContextToastDiagKeys (upval), SocialContextToastEvents (upval), a1 (upval)
                    -- upvalues: a3 (upval), a5 (upval), a6 (upval), SocialContextToastAnalyticsActionTypes (upval)
                    -- upvalues: u9 (val), JoinExperience (upval)
                    if not a1_2 then
                        a2(SetConfirmationModal(false))
                        return
                    end

                    analytics.Diag:reportCounter(SocialContextToastDiagKeys.ConfirmLeaveGameButtonClicked, 1)

                    SocialContextToastEvents(
                        a1.eventIngest,
                        {
                            toastType = "LeaveGameConfirmationModal",
                            friendId = tostring(a3),
                            universeId = a5,
                            placeId = a6,
                            actionType = SocialContextToastAnalyticsActionTypes.ButtonClicked,
                        }
                    )

                    local v1 = string.format("roblox://userid=%s&placeid=%s", tostring(a3), u9.placeId)
                    JoinExperience(v1, true)
                end

                local function onJoinFriendButtonClick()
                    -- Line: 199
                    -- upvalues: analytics (upval), SocialContextToastDiagKeys (upval), SocialContextToastEvents (upval)
                    -- upvalues: a1 (upval), ToastTypes (upval), a3 (upval), a5 (upval), a6 (upval)
                    -- upvalues: SocialContextToastAnalyticsActionTypes (upval), a2 (upval)
                    -- upvalues: SetConfirmationModal (upval), closeCallback (val)
                    analytics.Diag:reportCounter(SocialContextToastDiagKeys.JoinFriendButtonClicked, 1)

                    SocialContextToastEvents(
                        a1.eventIngest,
                        {
                            toastType = ToastTypes.FollowYourFriend,
                            friendId = tostring(a3),
                            universeId = a5,
                            placeId = a6,
                            actionType = SocialContextToastAnalyticsActionTypes.ButtonClicked,
                        }
                    )

                    a2(SetConfirmationModal(true, closeCallback))
                end

                return (getNames(
                    a1.apolloClient,
                    {a3}
                )):andThen(function(a1)
                    -- Line: 211
                    -- upvalues: a2 (upval), SetToastContent (upval), ToastTypes (upval), a3 (upval), u9 (val)
                    -- upvalues: onJoinFriendButtonClick (val)
                    if #a1 == 0 then
                        return
                    end

                    a2(
                        SetToastContent({
                            toastType = ToastTypes.FollowYourFriend,
                            joinerUserId = a3,
                            joinerName = a1[1].name,
                            experienceName = u9.lastLocation,
                            onActivated = onJoinFriendButtonClick,
                        })
                    )
                end)
            end
        end,
        function(a1) -- Line: 271; upvalues: analytics (val), SocialContextToastDiagKeys (upval)
            analytics.Diag:reportCounter(SocialContextToastDiagKeys.ErrorFetchingPresence, 1)
        end
    )
end

function SocialContextToastDispatcher(a1)
    -- Line: 277
    -- upvalues: React (val), GetFFlagEnableReferredPlayerJoinRemoteEvent (val), useDispatch (val)
    -- upvalues: DEPRECATED_FriendsGetFriendStatuses (val), handleFollowedPlayerDisconnected (val)
    -- upvalues: showYouJoinedFriendsToast (val), SocialContextToastDiagKeys (val), SocialContextToastEvents (val)
    -- upvalues: ToastTypes (val), SocialContextToastAnalyticsActionTypes (val), getNames (val), SetToastContent (val)
    -- upvalues: FFlagEnablePartyNudgeAfterJoin (val), useOneToOnePartyNudgeStartPartyRejected (val)
    -- upvalues: GetFIntMaxReferredPlayerJoinToasts (val), FFlagShowFriendJoinedYouToastForNonReferredJoins (val)
    -- upvalues: u101 (val), u105 (ref)
    -- types: a1: table
    local v1
    local services = a1.services
    local analytics = services.analytics
    local playersService = services.playersService
    local u6 = React.createRef()
    local networking = services.networking
    local u11 = React.useRef(nil)
    local u15 = React.useRef(nil)
    local u22 = if not GetFFlagEnableReferredPlayerJoinRemoteEvent() then nil else React.useRef(nil)
    local u29 = if not GetFFlagEnableReferredPlayerJoinRemoteEvent() then nil else React.useRef(0)
    local u31 = useDispatch()

    local function showToastOnJoin()
        -- Line: 296
        -- upvalues: playersService (val), DEPRECATED_FriendsGetFriendStatuses (upval), networking (val)
        -- upvalues: handleFollowedPlayerDisconnected (upval), services (val), u31 (val), a1 (val)
        -- upvalues: showYouJoinedFriendsToast (upval)
        local FollowUserId = playersService.LocalPlayer.FollowUserId
        local u3 = false
        local u4 = {}
        local v1 = {}

        for k, v in pairs(playersService:GetPlayers()) do
            table.insert(v1, v.UserId)
        end

        ;(DEPRECATED_FriendsGetFriendStatuses(networking, v1)):andThen(function(a1_2)
            -- Line: 308
            -- upvalues: FollowUserId (val), u3 (ref), u4 (val), handleFollowedPlayerDisconnected (upval)
            -- upvalues: services (upval), u31 (upval), a1 (upval), showYouJoinedFriendsToast (upval)
            if a1_2 and a1_2.responseBody and a1_2.responseBody.data then
                local id

                for k, v in pairs(a1_2.responseBody.data) do
                    id = v.id

                    if id == FollowUserId then
                        u3 = true
                    end

                    if v.status == "Friends" then
                        table.insert(u4, id)
                    end
                end

                if FollowUserId > 0 and not u3 then
                    return handleFollowedPlayerDisconnected(services, u31, FollowUserId, u4, a1.gameId, a1.placeId)
                end

                return showYouJoinedFriendsToast(services, u31, FollowUserId, u4, u3, a1.gameId, a1.placeId)
            end
        end)
    end

    local function onPlayerAdded(a1_2)
        -- Line: 344
        -- upvalues: playersService (val), analytics (val), SocialContextToastDiagKeys (upval)
        -- upvalues: SocialContextToastEvents (upval), services (val), ToastTypes (upval), a1 (val)
        -- upvalues: SocialContextToastAnalyticsActionTypes (upval), getNames (upval), u31 (val)
        -- upvalues: SetToastContent (upval)
        local LocalPlayer = playersService.LocalPlayer

        if a1_2.FollowUserId == LocalPlayer.UserId then
            local success, err = pcall(function() -- Line: 347; upvalues: LocalPlayer (val), a1_2 (val)
                return LocalPlayer:IsFriendsWithAsync(a1_2.UserId)
            end)

            if success and err then
                analytics.Diag:reportCounter(SocialContextToastDiagKeys.YouWereFollowed, 1)

                SocialContextToastEvents(
                    services.eventIngest,
                    {
                        toastType = ToastTypes.FriendJoinedYou,
                        friendId = tostring(a1_2.UserId),
                        universeId = a1.gameId,
                        placeId = a1.placeId,
                        actionType = SocialContextToastAnalyticsActionTypes.Shown,
                    }
                )

                local v1 = {a1_2.UserId}
                ;(getNames(services.apolloClient, v1)):andThen(function(a1)
                    -- Line: 362
                    -- upvalues: a1_2 (val), u31 (upval), SetToastContent (upval), ToastTypes (upval)
                    local name = a1[1].name

                    if name == nil then
                        name = a1_2.DisplayName
                    end

                    u31(
                        SetToastContent({
                            toastType = ToastTypes.FriendJoinedYou,
                            joinerUserId = a1_2.UserId,
                            joinerName = name,
                        })
                    )
                end)
            end
        end
    end

    if FFlagEnablePartyNudgeAfterJoin then
        useOneToOnePartyNudgeStartPartyRejected(function(a1)
            -- Line: 380
            -- upvalues: playersService (val), onPlayerAdded (val)
            if a1 and a1.inviterId then
                local PlayerByUserId = playersService:GetPlayerByUserId(a1.inviterId)

                if PlayerByUserId then
                    onPlayerAdded(PlayerByUserId)
                end
            end
        end)
    end

    local u66 = nil

    if GetFFlagEnableReferredPlayerJoinRemoteEvent() then
        v1 = {if not FFlagShowFriendJoinedYouToastForNonReferredJoins then nil else u31}
        u66 = React.useCallback(
            function(a1)
                -- Line: 392
                -- upvalues: u29 (val), GetFIntMaxReferredPlayerJoinToasts (upval), u31 (val), SetToastContent (upval)
                -- upvalues: ToastTypes (upval)
                -- types: a1: userdata
                local current = u29.current

                if GetFIntMaxReferredPlayerJoinToasts() <= current then
                    return
                end

                u29.current = u29.current + 1
                u31(
                    SetToastContent({
                        toastType = ToastTypes.InviteeJoinedYou,
                        joinerUserId = a1.UserId,
                        joinerName = a1.DisplayName,
                    })
                )
            end,
            v1
        )
    end

    local useEffect = React.useEffect
    v1 = {}
    local v2 = u66
    local referredPlayerJoinRemoteEvent = services.referredPlayerJoinRemoteEvent
    local showFriendJoinedPlayerToastRemoteEvent = if not FFlagEnablePartyNudgeAfterJoin then
        nil
    else
        services.showFriendJoinedPlayerToastRemoteEvent
    local showPlayerJoinedFriendsToastRemoteEvent = if not FFlagEnablePartyNudgeAfterJoin then
        nil
    else
        services.showPlayerJoinedFriendsToastRemoteEvent
    v1[1] = playersService
    v1[2] = v2
    v1[3] = referredPlayerJoinRemoteEvent
    v1[4] = showFriendJoinedPlayerToastRemoteEvent
    v1[5] = showPlayerJoinedFriendsToastRemoteEvent

    useEffect(
        function()
            -- Line: 407
            -- upvalues: FFlagEnablePartyNudgeAfterJoin (upval), services (val), u15 (val), u101 (upval), u6 (val)
            -- upvalues: playersService (val), showToastOnJoin (val)
            -- upvalues: FFlagShowFriendJoinedYouToastForNonReferredJoins (upval), u11 (val), onPlayerAdded (val)
            -- upvalues: GetFFlagEnableReferredPlayerJoinRemoteEvent (upval), u105 (upval), u22 (val), u66 (ref)
            local u4 = true

            if FFlagEnablePartyNudgeAfterJoin and services.showPlayerJoinedFriendsToastRemoteEvent then
                u4 = false
                u15.current = services.showPlayerJoinedFriendsToastRemoteEvent.OnClientEvent:Connect(function()
                    -- Line: 412
                    -- upvalues: u4 (ref)
                    u4 = true
                end)
            end

            task.delay(
                u101,
                function()
                    -- Line: 420
                    -- upvalues: u6 (upval), playersService (upval), u4 (ref), showToastOnJoin (upval)
                    -- upvalues: FFlagEnablePartyNudgeAfterJoin (upval)
                    -- upvalues: FFlagShowFriendJoinedYouToastForNonReferredJoins (upval), services (upval), u11 (upval)
                    -- upvalues: onPlayerAdded (upval), GetFFlagEnableReferredPlayerJoinRemoteEvent (upval)
                    -- upvalues: u105 (upval), u22 (upval), u66 (upval)
                    if not u6.current then
                        local v1

                        if #playersService:GetPlayers() > 0 and u4 then
                            showToastOnJoin()
                        end

                        if FFlagEnablePartyNudgeAfterJoin then
                            if services.showFriendJoinedPlayerToastRemoteEvent then
                                v1 = onPlayerAdded
                                u11.current = services.showFriendJoinedPlayerToastRemoteEvent.OnClientEvent:Connect(v1)
                            end
                        elseif not FFlagShowFriendJoinedYouToastForNonReferredJoins then
                            v1 = onPlayerAdded
                            u11.current = playersService.PlayerAdded:Connect(v1)
                        elseif services.showFriendJoinedPlayerToastRemoteEvent then
                            v1 = onPlayerAdded
                            u11.current = services.showFriendJoinedPlayerToastRemoteEvent.OnClientEvent:Connect(v1)
                        end

                        if GetFFlagEnableReferredPlayerJoinRemoteEvent()
                            and services.referredPlayerJoinRemoteEvent
                            and u105() then
                            v1 = u66
                            u22.current = services.referredPlayerJoinRemoteEvent.OnClientEvent:Connect(v1)
                        end
                    end
                end
            )

            return function()
                -- Line: 447
                -- upvalues: u6 (upval), u11 (upval), FFlagEnablePartyNudgeAfterJoin (upval), u15 (upval)
                -- upvalues: GetFFlagEnableReferredPlayerJoinRemoteEvent (upval), u22 (upval)
                u6.current = true

                if u11.current then
                    u11.current:disconnect()
                end

                if FFlagEnablePartyNudgeAfterJoin and u15.current then
                    u15.current:disconnect()
                end

                if GetFFlagEnableReferredPlayerJoinRemoteEvent() and u22.current then
                    u22.current:disconnect()
                end
            end
        end,
        v1
    )
end

return SocialContextToastDispatcher