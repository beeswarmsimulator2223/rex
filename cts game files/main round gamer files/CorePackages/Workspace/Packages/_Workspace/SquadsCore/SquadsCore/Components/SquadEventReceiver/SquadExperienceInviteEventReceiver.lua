-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadExperienceInviteEventReceiver
-- Decompile time: 65.66 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local MessageBusService = game:GetService("MessageBusService")
local SquadLocationEnum = require(SquadsCore.Enums.SquadLocationEnum)
local SquadToastActionsAndStates = require(SquadsCore.Enums.SquadToastActionsAndStates)
local SquadToastType = require(SquadsCore.Enums.SquadToastType)
local Logger = require(SquadsCore.Logger)
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local RoduxSquads = require(SquadsCore.RoduxSquads)
local serializeTable = require(SquadsCore.Utils.serializeTable)
local useCurrentSquadParentChannelId = require(SquadsCore.Hooks.useCurrentSquadParentChannelId)
local GetSquadExperienceInviteStore = require(SquadsCore.Stores.GetSquadExperienceInviteStore)
local Cryo = require(Parent.Cryo)
local ExperienceService_2 = require(Parent.ExperienceService)
local LocalStorageKey = require(Parent.LocalStorage).Enums.LocalStorageKey
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local SharedFlags = require(Parent.SharedFlags)
local SoundManager_2 = require(Parent.SoundManager)
local SquadCoordinationExperienceJoinExperimentation = require(Parent.SocialExperiments).SquadCoordinationExperienceJoinExperimentation
local ToastNotification = require(Parent.ToastNotification)
local ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol)
local LuauPolyfill = require(Parent.LuauPolyfill)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local GameParams = ExperienceService_2.GameParams
local ExperienceService = ExperienceService_2.ExperienceService
local clearInterval = LuauPolyfill.clearInterval
local setInterval = LuauPolyfill.setInterval
local ExperienceInviteState = RoduxSquads.Enums.ExperienceInviteState
local ExperienceInviteVoteType = RoduxSquads.Enums.ExperienceInviteVoteType
local ExperienceInviteType = RoduxSquads.Enums.ExperienceInviteType
local Sounds = SoundManager_2.Sounds
local SoundManager = SoundManager_2.SoundManager
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local EventNames = require(SquadsCore.Analytics.EventNames)
local LifecycleEvents = ToastNotification.LifecycleEvents
local NotificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local u140 = game:DefineFastInt("SquadExperienceInvitePollingIntervalSeconds", 4)
local u146 = game:DefineFastInt("SquadExperienceInviteTimeoutSeconds", 30)
local FFlagDebugSquadLogsEnabled = SharedFlags.FFlagDebugSquadLogsEnabled
local FFlagSquadLaunchExperienceMobileFix = SharedFlags.FFlagSquadLaunchExperienceMobileFix
local FFlagEnablePrivatePartyAcceptInvite = SharedFlags.FFlagEnablePrivatePartyAcceptInvite
local FFlagUseSignalsForSquadExperienceInvite = SharedFlags.FFlagUseSignalsForSquadExperienceInvite
local u156 = game:DefineFastFlag("EnableSquadExperienceInviteNotificationFix", false)
local FFlagPioneerHideOtherGameInvites = SharedFlags.FFlagPioneerHideOtherGameInvites
local PioneerInviteFilter = if not FFlagPioneerHideOtherGameInvites then
    nil
else
    require(Parent.PioneerInviteFilter)
local MessageId = MessageBusService:GetMessageId("ToastNotifications", "userActionOnToastNotification")

local function v1(a1) -- Line: 82; upvalues: FFlagDebugSquadLogsEnabled (val), HttpService (val)
    if FFlagDebugSquadLogsEnabled then
        return HttpService:JSONEncode(a1)
    end

    if a1.StatusCode then
        return a1.StatusCode
    end

    return -1
end

return function(a1)
    -- Line: 90
    -- upvalues: useDispatch (val), useLocalUserId (val), FFlagPioneerHideOtherGameInvites (val)
    -- upvalues: PioneerInviteFilter (val), React (val), SquadExternalContractContext (val), AppStorageService (val)
    -- upvalues: LocalStorageKey (val), ToastNotificationsProtocol (val), FFlagUseSignalsForSquadExperienceInvite (val)
    -- upvalues: useSignalState (val), GetSquadExperienceInviteStore (val), useSelector (val)
    -- upvalues: useCurrentSquadParentChannelId (val), ExperienceInviteVoteType (val), RoduxSquads (val)
    -- upvalues: NetworkingSquads (val), Logger (val), FFlagDebugSquadLogsEnabled (val), HttpService (val)
    -- upvalues: EventNames (val), Cryo (val), SquadCoordinationExperienceJoinExperimentation (val), u146 (val)
    -- upvalues: ExperienceInviteState (val), FFlagEnablePrivatePartyAcceptInvite (val), ExperienceInviteType (val)
    -- upvalues: SquadLocationEnum (val), FFlagSquadLaunchExperienceMobileFix (val), GameParams (val)
    -- upvalues: ExperienceService (val), u140 (val), setInterval (val), clearInterval (val), serializeTable (val)
    -- upvalues: SquadToastActionsAndStates (val), SquadToastType (val), RealtimeDelivery (val)
    -- upvalues: NotificationTypeEnum (val), u156 (val), MessageBusService (val), MessageId (val), LifecycleEvents (val)
    -- upvalues: SoundManager (val), Sounds (val)
    -- types: a1: table
    local experienceInviteId, gameInstanceId, inviterId, placeId, state
    local u2 = useDispatch()
    local u7 = tonumber((useLocalUserId())) or 0
    local u11 = FFlagPioneerHideOtherGameInvites

    if u11 then
        u11 = PioneerInviteFilter.isActive()
    end

    local u15 = React.useContext(SquadExternalContractContext)
    local u19, u20 = React.useState("")
    local v1 = {u20}

    React.useEffect(
        function() -- Line: 99; upvalues: AppStorageService (upval), LocalStorageKey (upval), u20 (val)
            local success, err = pcall(function()
                -- Line: 101
                -- upvalues: AppStorageService (upval), LocalStorageKey (upval)
                return AppStorageService:GetItem(LocalStorageKey.BrowserTrackerId)
            end)

            if success then
                u20(err)
            end

            local u12 = AppStorageService.ItemWasSet:Connect(function(a1, a2)
                -- Line: 108
                -- upvalues: LocalStorageKey (upval), u20 (upval)
                if a1 == LocalStorageKey.BrowserTrackerId then
                    u20(a2)
                end
            end)

            return function() -- Line: 113; upvalues: u12 (val)
                u12:Disconnect()
            end
        end,
        v1
    )

    local default = ToastNotificationsProtocol.ToastNotificationProtocol.default
    local u33 = React.useRef(false)
    v1 = React.useCallback(
        function(a1) -- Line: 121
            if a1.Squad and a1.Squad.Squad then
                return a1.Squad.Squad.currentExperienceInvite
            end

            return nil
        end,
        {}
    )
    local u48 = if not FFlagUseSignalsForSquadExperienceInvite then
        useSelector(v1)
    else
        useSignalState(GetSquadExperienceInviteStore(false).getCurrentExperienceInvite)
    local u50 = useCurrentSquadParentChannelId()
    local model = u48 and u48.model

    if not model then
        experienceInviteId = ""
    else
        experienceInviteId = model.experienceInviteId

        if not experienceInviteId then
            experienceInviteId = ""
        end
    end

    if not model then
        state = ""
    else
        state = model.state

        if not state then
            state = ""
        end
    end

    if not model then
        gameInstanceId = ""
    else
        gameInstanceId = model.experienceDetail.gameInstanceId

        if not gameInstanceId then
            gameInstanceId = ""
        end
    end

    if not model then
        placeId = 0
    else
        placeId = model.experienceDetail.placeId

        if not placeId then
            placeId = 0
        end
    end

    if not model then
        inviterId = 0
    else
        inviterId = model.inviterId

        if not inviterId then
            inviterId = 0
        end
    end

    local v2 = {u48, u7, u19}
    local u118, u119 = React.useMemo(
        function() -- Line: 143; upvalues: u48 (val), ExperienceInviteVoteType (upval), u7 (val), u19 (val)
            if u48 and u48.model then
                local v1

                for i, v in ipairs(u48.model.votes) do
                    if v.userId == u7 then
                        v1 = false

                        if v.voteIdentifier and v.voteIdentifier ~= "" then
                            v1 = v.voteIdentifier ~= u19
                        end

                        return v.voteType, v1
                    end
                end

                return ExperienceInviteVoteType.NoVote, false
            end

            if u48 and u48.notification.isInviter then
                return ExperienceInviteVoteType.Accept, false
            end

            return ExperienceInviteVoteType.Invalid, false
        end,
        v2
    )
    local v3 = {u2}
    local u162 = React.useCallback(
        function(a1, a2)
            -- Line: 170
            -- upvalues: default (val), FFlagUseSignalsForSquadExperienceInvite (upval)
            -- upvalues: GetSquadExperienceInviteStore (upval), u2 (val), RoduxSquads (upval), u33 (val)
            -- types: a1: string, a2: boolean
            if a2 then
                default:dismissNotification(a1)
            end

            if not FFlagUseSignalsForSquadExperienceInvite then
                u2(RoduxSquads.Actions.CurrentExperienceInviteDismissed(a1))
            else
                GetSquadExperienceInviteStore(false).currentExperienceInviteDismissed(a1)
            end

            u33.current = false
        end,
        v3
    )
    local v4 = {u2}
    local u168 = React.useCallback(
        function(a1, a2)
            -- Line: 185
            -- upvalues: u2 (val), NetworkingSquads (upval), Logger (upval), FFlagDebugSquadLogsEnabled (upval)
            -- upvalues: HttpService (upval)
            return (u2(
                (NetworkingSquads.GetExperienceInvite.API({experienceInviteId = a1, membershipEntityId = a2}))
            )):catch(function(a1_2)
                -- Line: 189
                -- upvalues: Logger (upval), FFlagDebugSquadLogsEnabled (upval), HttpService (upval), a1 (val), a2 (val)
                Logger:warning("Error getting experience invite. Error: {}, ExperienceInviteId: {}, MembershipEntityId: {}", if not FFlagDebugSquadLogsEnabled then if not a1_2.StatusCode then -1 else a1_2.StatusCode else HttpService:JSONEncode(a1_2), a1, a2)
            end)
        end,
        v4
    )
    local v5 = {u2, u19}
    local u198 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 198
            -- upvalues: u50 (val), u2 (val), NetworkingSquads (upval), u19 (val), u15 (val), EventNames (upval)
            -- upvalues: Cryo (upval), HttpService (upval), Logger (upval), FFlagDebugSquadLogsEnabled (upval)
            local u3 = {parentChannelId = u50, experienceInviteId = a1, voteType = a2}
            return ((u2(
                (NetworkingSquads.VoteForExperienceInvite.API({
                    experienceInviteId = a1,
                    membershipEntityId = a3,
                    voteIdentifier = u19,
                    voteType = a2,
                }))
            )):andThen(function() -- Line: 211; upvalues: u15 (upval), EventNames (upval), Cryo (upval), u3 (val)
                u15.fireSquadAnalytics(
                    EventNames.SquadVoteApiCall,
                    Cryo.Dictionary.union(
                        u3,
                        {isSuccess = true}
                    )
                )
            end)):catch(function(a1_2)
                -- Line: 219
                -- upvalues: HttpService (upval), u15 (upval), EventNames (upval), Cryo (upval), u3 (val)
                -- upvalues: Logger (upval), FFlagDebugSquadLogsEnabled (upval), a1 (val), a3 (val), a2 (val)
                local Body = a1_2.Body
                local success, err = pcall(function() -- Line: 221; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)
                local errorType = if not success then nil else err.errorType

                u15.fireSquadAnalytics(
                    EventNames.SquadVoteApiCall,
                    Cryo.Dictionary.union(
                        u3,
                        {
                            isSuccess = false,
                            errorMessage = errorType,
                            errorType = if not a1_2.StatusCode then nil else tostring(a1_2.StatusCode),
                        }
                    )
                )

                Logger:warning("Error voting for experience invite. Error: {}, ExperienceInviteId: {}, MembershipEntityId: {}, VoteType: {}", if not FFlagDebugSquadLogsEnabled then if not a1_2.StatusCode then -1 else a1_2.StatusCode else HttpService:JSONEncode(a1_2), a1, a3, a2)
            end)
        end,
        v5
    )
    local useCallback_4 = React.useCallback
    local v6 = {}
    local fireSquadAnalytics = if not SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
        nil
    else
        u15.fireSquadAnalytics
    v6[1] = gameInstanceId
    v6[2] = experienceInviteId
    v6[3] = inviterId
    v6[4] = placeId
    v6[5] = state
    v6[6] = u50
    v6[7] = fireSquadAnalytics
    local u249 = useCallback_4(
        function(a1)
            -- Line: 246
            -- upvalues: u15 (val), EventNames (upval), experienceInviteId (val), gameInstanceId (val), placeId (val)
            -- upvalues: inviterId (val), state (val), u50 (val)
            u15.fireSquadAnalytics(
                EventNames.SquadExperienceInviteStateChange,
                {
                    experienceInviteId = experienceInviteId,
                    invitationGameInstanceId = gameInstanceId,
                    invitationPlaceId = placeId,
                    inviterId = inviterId,
                    inviteState = state,
                    parentChannelId = u50,
                    joinAttemptId = a1,
                }
            )
        end,
        v6
    )
    local v7 = {u162, u48}

    React.useEffect(
        function() -- Line: 271; upvalues: u48 (val), u146 (upval), u162 (val)
            local u6 = nil

            if u48 then
                u6 = task.delay(
                    u146,
                    function() -- Line: 274; upvalues: u162 (upval), u48 (upval)
                        u162(u48.notification.notificationId, true)
                    end
                )
            end

            return function() -- Line: 278; upvalues: u6 (ref)
                if u6 then
                    task.cancel(u6)
                end
            end
        end,
        v7
    )

    local useEffect_3 = React.useEffect
    v7 = {}
    local squadLocation = u15.squadLocation
    local v8 = if not SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
        nil
    else
        u249
    v7[1] = squadLocation
    v7[2] = u48
    v7[3] = u162
    v7[4] = u118
    v7[5] = if not FFlagPioneerHideOtherGameInvites then nil else u7
    v7[6] = v8

    useEffect_3(
        function()
            -- Line: 286
            -- upvalues: u48 (val), u118 (val), ExperienceInviteVoteType (upval), u33 (val)
            -- upvalues: ExperienceInviteState (upval), u11 (val), u7 (val), PioneerInviteFilter (upval), u162 (val)
            -- upvalues: FFlagEnablePrivatePartyAcceptInvite (upval), ExperienceInviteType (upval), Logger (upval)
            -- upvalues: u15 (val), SquadLocationEnum (upval), FFlagSquadLaunchExperienceMobileFix (upval)
            -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), HttpService (upval), u249 (val)
            -- upvalues: GameParams (upval), ExperienceService (upval)
            if u48 and u118 == ExperienceInviteVoteType.Accept and not u33.current then
                local model = u48.model
                local notification = u48.notification

                if model and model.state == ExperienceInviteState.ReservationSuccessful then
                    if u11
                        and model.inviterId ~= u7
                        and not PioneerInviteFilter.isForCurrentGame({placeId = model.experienceDetail.placeId}) then
                        u162(notification.notificationId, true)
                        return
                    end

                    local gameInstanceId = model.experienceDetail.gameInstanceId
                    local placeId = model.experienceDetail.placeId

                    if not FFlagEnablePrivatePartyAcceptInvite
                        or u48.model.inviteType
                            ~= ExperienceInviteType.PlayWithPartyInPrivatePartyServer then
                        assert(gameInstanceId, "Game instance id should exist.")
                    end

                    u33.current = true
                    Logger:debug("Launching experience. GameInstanceId: {}, PlaceId: {}", gameInstanceId, placeId)

                    local u60 = task.delay(
                        1,
                        function()
                            -- Line: 322
                            -- upvalues: u162 (upval), notification (val), u15 (upval), SquadLocationEnum (upval)
                            -- upvalues: FFlagSquadLaunchExperienceMobileFix (upval)
                            -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), HttpService (upval)
                            -- upvalues: u249 (upval), GameParams (upval), placeId (val), gameInstanceId (val)
                            -- upvalues: FFlagEnablePrivatePartyAcceptInvite (upval), u48 (upval)
                            -- upvalues: ExperienceInviteType (upval), ExperienceService (upval)
                            u162(notification.notificationId, true)

                            if u15.squadLocation == SquadLocationEnum.InExperience
                                and FFlagSquadLaunchExperienceMobileFix then
                                game:Shutdown()
                            end

                            local v1 = "SquadExperienceInvite"

                            if u15.squadLocation == SquadLocationEnum.UniversalApp then
                                v1 = "SquadExperienceInviteFromUA"
                            elseif u15.squadLocation == SquadLocationEnum.InExperience then
                                v1 = "SquadExperienceInviteFromInExp"
                            end

                            local v2 = nil

                            if SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
                                v2 = HttpService:GenerateGUID(false)
                                u249(v2)
                            end

                            local v3 = GameParams.fromPlaceInstance(placeId, gameInstanceId)

                            if SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
                                v3.joinAttemptId = v2
                            end

                            if FFlagEnablePrivatePartyAcceptInvite
                                and u48.model.inviteType
                                    == ExperienceInviteType.PlayWithPartyInPrivatePartyServer then
                                v3.isPrivateParty = true
                            end

                            ExperienceService:LaunchExperience(v3, v1, nil)
                        end
                    )

                    return function() -- Line: 357; upvalues: u60 (val)
                        task.cancel(u60)
                    end
                end
            end
        end,
        v7
    )

    v7 = {u48, u168}
    React.useEffect(
        function()
            -- Line: 374
            -- upvalues: u140 (upval), u48 (val), ExperienceInviteState (upval), setInterval (upval), u168 (val)
            -- upvalues: clearInterval (upval)
            local v1 = u140
            local u20 = nil

            if u48 then
                if not u48.model
                    or u48.model.state == ExperienceInviteState.Active
                    or u48.model.state == ExperienceInviteState.Reserving then
                    u20 = setInterval(
                        function() -- Line: 385; upvalues: u168 (upval), u48 (upval)
                            u168(u48.notification.experienceInviteId, u48.notification.membershipEntityId)
                        end,
                        v1 * 1000
                    )
                end
            end

            return function() -- Line: 393; upvalues: u20 (ref), clearInterval (upval)
                if u20 then
                    clearInterval(u20)
                end
            end
        end,
        v7
    )

    local useEffect_5 = React.useEffect
    v7 = {u48, u162, a1.currentSquadId, u119}

    useEffect_5(
        function() -- Line: 402; upvalues: u48 (val), a1 (val), u119 (val), u162 (val)
            if u48 then
                if a1.currentSquadId ~= u48.notification.membershipEntityId or u119 then
                    u162(u48.notification.notificationId, true)
                end
            end
        end,
        v7
    )

    v7 = {state, u249}
    React.useEffect(
        function()
            -- Line: 413
            -- upvalues: ExperienceInviteState (upval), state (val)
            -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval), u249 (val)
            if ExperienceInviteState[state] then
                if not SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
                    u249()
                elseif ExperienceInviteState[state] ~= ExperienceInviteState.ReservationSuccessful then
                    u249()
                end
            end
        end,
        v7
    )

    local useEffect_7 = React.useEffect
    v7 = {}
    local fireSquadAnalytics_2 = u15.fireSquadAnalytics
    v7[1] = u48
    v7[2] = u50
    v7[3] = u162
    v7[4] = u7
    v7[5] = fireSquadAnalytics_2
    v7[6] = u118
    v7[7] = if not FFlagPioneerHideOtherGameInvites then nil else u11

    useEffect_7(
        function()
            -- Line: 431
            -- upvalues: u48 (val), Logger (upval), serializeTable (upval), u7 (val), ExperienceInviteState (upval)
            -- upvalues: default (val), u162 (val), FFlagPioneerHideOtherGameInvites (upval), u11 (val), u118 (val)
            -- upvalues: ExperienceInviteVoteType (upval), PioneerInviteFilter (upval), u15 (val), EventNames (upval)
            -- upvalues: u50 (val), SquadToastActionsAndStates (upval), SquadToastType (upval)
            if u48 and u48.model then
                Logger:debug("Current experience invite updated: {}", (serializeTable(u48.model)))

                local notificationId = u48.notification.notificationId
                local state = u48.model.state

                if u48.model.inviterId == u7 then
                    if state == ExperienceInviteState.Active then
                        if not (1 < u48.model.spotsTaken) then
                            return
                        end

                        default:updateNotification(notificationId, u48.model.spotsTaken .. "SpotsFilled")

                        return
                    end

                    if state ~= ExperienceInviteState.Reserving
                        and state ~= ExperienceInviteState.ReservationSuccessful then
                        u162(notificationId, true)

                        if state ~= ExperienceInviteState.Cancelled
                            and state ~= ExperienceInviteState.ReservationFailed then
                            Logger:warning("Invitee unexpected squad experience invite state: {}", state)
                            return
                        end

                        return
                    end

                    default:updateNotification(notificationId, "launching")

                    return
                end

                if FFlagPioneerHideOtherGameInvites
                    and u11
                    and u118 ~= ExperienceInviteVoteType.Accept
                    and not PioneerInviteFilter.isForCurrentGame({placeId = u48.model.experienceDetail.placeId}) then
                    u162(notificationId, true)
                    return
                end

                if state == ExperienceInviteState.Active then
                    if u118 ~= ExperienceInviteVoteType.Invalid
                        and u118 ~= ExperienceInviteVoteType.NoVote then
                        if u118 == ExperienceInviteVoteType.Accept then
                            default:updateNotification(notificationId, "waiting")
                            return
                        end

                        if u118 ~= ExperienceInviteVoteType.Decline
                            and u118 ~= ExperienceInviteVoteType.Dismiss then
                            return
                        end

                        u162(notificationId, true)

                        return
                    end

                    if not (u48.model.totalSpots <= u48.model.spotsTaken) then
                        return
                    end

                    u15.fireSquadAnalytics(
                        EventNames.SquadToastActions,
                        {
                            parentChannelId = u50,
                            experienceInviteId = u48.model.experienceInviteId,
                            toastAction = SquadToastActionsAndStates.ExpInvSlotsFull,
                            toastType = SquadToastType.ExperienceInvite,
                        }
                    )

                    default:updateNotification(notificationId, "slotsFull")

                    return
                end

                if state ~= ExperienceInviteState.Reserving
                    and state ~= ExperienceInviteState.ReservationSuccessful then
                    if state == ExperienceInviteState.Cancelled then
                        default:updateNotification(notificationId, "cancelled")
                        return
                    end

                    u162(notificationId, true)

                    if state ~= ExperienceInviteState.ReservationFailed then
                        Logger:warning("Inviter unexpected squad experience invite state: {}", state)
                    end

                    return
                end

                if u118 ~= ExperienceInviteVoteType.Invalid
                    and u118 ~= ExperienceInviteVoteType.NoVote then
                    if u118 == ExperienceInviteVoteType.Accept then
                        default:updateNotification(notificationId, "waiting")
                        return
                    end

                    if u118 ~= ExperienceInviteVoteType.Decline
                        and u118 ~= ExperienceInviteVoteType.Dismiss then
                        return
                    end

                    u162(notificationId, true)

                    return
                end

                u15.fireSquadAnalytics(
                    EventNames.SquadToastActions,
                    {
                        parentChannelId = u50,
                        experienceInviteId = u48.model.experienceInviteId,
                        toastAction = SquadToastActionsAndStates.ExpInvExpired,
                        toastType = SquadToastType.ExperienceInvite,
                    }
                )

                default:updateNotification(notificationId, "expired")
            end
        end,
        v7
    )

    local v9 = {u2}
    RealtimeDelivery.useRealtimeNamespace(
        "ExperienceInviteUpdate",
        function(a1)
            -- Line: 534
            -- upvalues: Logger (upval), serializeTable (upval), FFlagUseSignalsForSquadExperienceInvite (upval)
            -- upvalues: GetSquadExperienceInviteStore (upval), u2 (val), RoduxSquads (upval)
            Logger:debug("Experience invite RTN received. Detail: {}", (serializeTable(a1)))

            if FFlagUseSignalsForSquadExperienceInvite then
                GetSquadExperienceInviteStore(false).currentExperienceInviteUpdated(a1)
                return
            end

            u2(RoduxSquads.Actions.CurrentExperienceInviteUpdated(a1))
        end,
        v9
    )

    local useEffect_8 = React.useEffect
    v7 = {u48, u50, u162, u2, u15.fireSquadAnalytics, u118, u198}

    useEffect_8(
        function()
            -- Line: 550
            -- upvalues: default (val), u48 (val), u118 (val), ExperienceInviteVoteType (upval), u162 (val)
            -- upvalues: ExperienceInviteState (upval), u15 (val), EventNames (upval), u50 (val)
            -- upvalues: SquadToastActionsAndStates (upval), SquadToastType (upval), u198 (val)
            local u4 = default:listenToDismissNotification(function(a1)
                -- Line: 552
                -- upvalues: u48 (upval), u118 (upval), ExperienceInviteVoteType (upval), u162 (upval)
                -- upvalues: ExperienceInviteState (upval), u15 (upval), EventNames (upval), u50 (upval)
                -- upvalues: SquadToastActionsAndStates (upval), SquadToastType (upval), u198 (upval)
                if u48 and u48.notification.notificationId == a1.notificationId then
                    if u118 ~= ExperienceInviteVoteType.Accept then
                        u162(a1.notificationId, false)
                    end

                    if not u48.model or u48.model.state == ExperienceInviteState.Active then
                        if u118 == ExperienceInviteVoteType.Invalid
                            or u118 == ExperienceInviteVoteType.NoVote then
                            u15.fireSquadAnalytics(
                                EventNames.SquadToastActions,
                                {
                                    parentChannelId = u50,
                                    experienceInviteId = u48.notification.experienceInviteId,
                                    toastAction = SquadToastActionsAndStates.ExpInvDismiss,
                                    toastType = SquadToastType.ExperienceInvite,
                                }
                            )

                            u198(u48.notification.experienceInviteId, ExperienceInviteVoteType.Dismiss, u48.notification.membershipEntityId)
                        end
                    end
                end
            end)
            return function() -- Line: 593; upvalues: u4 (val)
                if u4 then
                    u4:Disconnect()
                end
            end
        end,
        v7
    )

    React.useEffect(
        function()
            -- Line: 610
            -- upvalues: default (val), u7 (val), NotificationTypeEnum (upval), HttpService (upval)
            -- upvalues: FFlagUseSignalsForSquadExperienceInvite (upval), GetSquadExperienceInviteStore (upval)
            -- upvalues: u2 (val), RoduxSquads (upval), u156 (upval), FFlagPioneerHideOtherGameInvites (upval)
            -- upvalues: u168 (val)
            local u4 = default:listenToDisplayNotification(function(a1)
                -- Line: 612
                -- upvalues: u7 (upval), NotificationTypeEnum (upval), HttpService (upval)
                -- upvalues: FFlagUseSignalsForSquadExperienceInvite (upval), GetSquadExperienceInviteStore (upval)
                -- upvalues: u2 (upval), RoduxSquads (upval), u156 (upval), FFlagPioneerHideOtherGameInvites (upval)
                -- upvalues: u168 (upval)
                if not a1 or u7 <= 0 then
                    return
                end

                if a1.notificationType == NotificationTypeEnum.SquadExperienceInvitation then
                    local v1 = HttpService:JSONDecode(a1.lifecycleData)

                    if not FFlagUseSignalsForSquadExperienceInvite then
                        u2(RoduxSquads.Actions.CurrentExperienceInviteReceived(v1.experienceInviteId, v1.membershipEntityId, a1.notificationId, v1.isInviter))
                    else
                        GetSquadExperienceInviteStore(false).currentExperienceInviteReceived(v1.experienceInviteId, v1.membershipEntityId, a1.notificationId, v1.isInviter)
                    end

                    if u156 or FFlagPioneerHideOtherGameInvites then
                        u168(v1.experienceInviteId, v1.membershipEntityId)
                    end
                end
            end)
            return function() -- Line: 647; upvalues: u4 (val)
                if u4 then
                    u4:Disconnect()
                end
            end
        end,
        {
            u7,
            if u156 then u168 else if not FFlagPioneerHideOtherGameInvites then nil else u168,
        }
    )

    v7 = {u48, u118, u198}
    React.useEffect(
        function()
            -- Line: 663
            -- upvalues: MessageBusService (upval), MessageId (upval), NotificationTypeEnum (upval), u48 (val)
            -- upvalues: HttpService (upval), FFlagUseSignalsForSquadExperienceInvite (upval)
            -- upvalues: GetSquadExperienceInviteStore (upval), u2 (val), RoduxSquads (upval), default (val)
            -- upvalues: ExperienceInviteState (upval), u118 (val), ExperienceInviteVoteType (upval)
            local u7 = MessageBusService:Subscribe(
                MessageId,
                function(a1)
                    -- Line: 666
                    -- upvalues: NotificationTypeEnum (upval), u48 (upval), HttpService (upval)
                    -- upvalues: FFlagUseSignalsForSquadExperienceInvite (upval), GetSquadExperienceInviteStore (upval)
                    -- upvalues: u2 (upval), RoduxSquads (upval), default (upval), ExperienceInviteState (upval)
                    -- upvalues: u118 (upval), ExperienceInviteVoteType (upval)
                    if a1.notificationType == NotificationTypeEnum.SquadExperienceInvitation
                        and a1.userActionType == "timerElapsed" then
                        if not u48 then
                            local v1 = HttpService:JSONDecode(a1.parameters)

                            if not FFlagUseSignalsForSquadExperienceInvite then
                                u2(RoduxSquads.Actions.CurrentExperienceInviteReceived(v1.experienceInviteId, v1.membershipEntityId, a1.notificationId, v1.isInviter))
                            else
                                GetSquadExperienceInviteStore(false).currentExperienceInviteReceived(v1.experienceInviteId, v1.membershipEntityId, a1.notificationId, v1.isInviter)
                            end

                            u2(function() -- Line: 690; upvalues: default (upval), a1 (val)
                                default:updateNotification(a1.notificationId, "expired")
                            end)

                            return
                        end

                        assert(u48, "Experience invite must exist to perform actions.")

                        if not u48.model or u48.model.state == ExperienceInviteState.Active then
                            if u118 == ExperienceInviteVoteType.Invalid
                                or u118 == ExperienceInviteVoteType.NoVote then
                                default:updateNotification(a1.notificationId, "expired")
                            end
                        end
                    end
                end,
                false,
                true
            )
            return function() -- Line: 720; upvalues: u7 (val)
                if u7 then
                    u7:Disconnect()
                end
            end
        end,
        v7
    )

    local useEffect_11 = React.useEffect
    v7 = {u48, u50, u2, u15.fireSquadAnalytics, u198}

    useEffect_11(
        function()
            -- Line: 728
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), HttpService (upval), u50 (val)
            -- upvalues: SquadToastType (upval), u48 (val), FFlagUseSignalsForSquadExperienceInvite (upval)
            -- upvalues: GetSquadExperienceInviteStore (upval), u2 (val), RoduxSquads (upval), u15 (val)
            -- upvalues: EventNames (upval), Cryo (upval), SquadToastActionsAndStates (upval), u198 (val)
            -- upvalues: ExperienceInviteVoteType (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.SquadExperienceInvitation,
                function(a1)
                    -- Line: 732
                    -- upvalues: HttpService (upval), u50 (upval), SquadToastType (upval), u48 (upval)
                    -- upvalues: FFlagUseSignalsForSquadExperienceInvite (upval), GetSquadExperienceInviteStore (upval)
                    -- upvalues: u2 (upval), RoduxSquads (upval), u15 (upval), EventNames (upval), Cryo (upval)
                    -- upvalues: SquadToastActionsAndStates (upval), u198 (upval), ExperienceInviteVoteType (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.visualItem
                        and a1.visualItem.actionEventParams then
                        local v1 = HttpService:JSONDecode(a1.visualItem.actionEventParams)
                        local v2 = {
                            parentChannelId = u50,
                            experienceInviteId = v1.experienceInviteId,
                            toastType = SquadToastType.ExperienceInvite,
                        }

                        if not u48 then
                            if not FFlagUseSignalsForSquadExperienceInvite then
                                u2(RoduxSquads.Actions.CurrentExperienceInviteReceived(v1.experienceInviteId, v1.membershipEntityId, a1.notificationData.id, v1.isInviter))
                            else
                                GetSquadExperienceInviteStore(false).currentExperienceInviteReceived(v1.experienceInviteId, v1.membershipEntityId, a1.notificationData.id, v1.isInviter)
                            end
                        end

                        if a1.visualItem.eventName == "GroupUpSquadExperience" then
                            u15.fireSquadAnalytics(
                                EventNames.SquadToastActions,
                                Cryo.Dictionary.union(
                                    v2,
                                    {toastAction = SquadToastActionsAndStates.ExpInvAccept}
                                )
                            )

                            u198(v1.experienceInviteId, ExperienceInviteVoteType.Accept, v1.membershipEntityId)

                            return
                        end

                        if a1.visualItem.eventName == "DismissSquadExperienceInvited" then
                            u15.fireSquadAnalytics(
                                EventNames.SquadToastActions,
                                Cryo.Dictionary.union(
                                    v2,
                                    {toastAction = SquadToastActionsAndStates.ExpInvDecline}
                                )
                            )

                            u198(v1.experienceInviteId, ExperienceInviteVoteType.Decline, v1.membershipEntityId)

                            return
                        end

                        if a1.visualItem.eventName == "CancelSquadExperienceSpotsFilled" then
                            u15.fireSquadAnalytics(
                                EventNames.SquadToastActions,
                                Cryo.Dictionary.union(
                                    v2,
                                    {toastAction = SquadToastActionsAndStates.ExpInvCancel}
                                )
                            )

                            u198(v1.experienceInviteId, ExperienceInviteVoteType.Cancel, v1.membershipEntityId)
                        end
                    end
                end
            )
            return function() -- Line: 809; upvalues: u9 (val)
                u9()
            end
        end,
        v7
    )

    local useEffect_12 = React.useEffect
    v7 = {u15.fireSquadAnalytics}

    useEffect_12(
        function()
            -- Line: 821
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), HttpService (upval), u15 (val)
            -- upvalues: EventNames (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.Display,
                NotificationTypeEnum.SquadExperienceInvitation,
                function(a1) -- Line: 825; upvalues: HttpService (upval), u15 (upval), EventNames (upval)
                    local state = a1
                        and a1.state
                            and a1.state.visualItems
                                and a1.state.visualItems.button
                                    and a1.state.visualItems.button[1]
                                        and a1.state.visualItems.button[1].actionEventParams

                    if state then
                        local experienceInviteId = (HttpService:JSONDecode(state)).experienceInviteId
                        u15.fireSquadAnalytics(
                            EventNames.SquadExperienceInviteImpression,
                            {
                                experienceInviteId = experienceInviteId,
                                notificationId = a1.id,
                                clientTimestamp = os.time(),
                            }
                        )
                    end
                end
            )
            return function() -- Line: 845; upvalues: u9 (val)
                u9()
            end
        end,
        v7
    )

    React.useEffect(
        function()
            -- Line: 851
            -- upvalues: SoundManager (upval), Sounds (upval), LifecycleEvents (upval), NotificationTypeEnum (upval)
            local function v1(a1) -- Line: 852; upvalues: SoundManager (upval), Sounds (upval)
                if a1.currentState == "invited" then
                    SoundManager:PlaySound(Sounds.PartyToast.Name)
                end
            end

            local u10 = LifecycleEvents:RegisterCallback(LifecycleEvents.ToastEvents.Display, NotificationTypeEnum.SquadExperienceInvitation, v1)
            local u20 = LifecycleEvents:RegisterCallback(LifecycleEvents.ToastEvents.Update, NotificationTypeEnum.SquadExperienceInvitation, v1)

            return function() -- Line: 870; upvalues: u10 (val), u20 (val)
                u10()
                u20()
            end
        end,
        {}
    )

    return nil
end