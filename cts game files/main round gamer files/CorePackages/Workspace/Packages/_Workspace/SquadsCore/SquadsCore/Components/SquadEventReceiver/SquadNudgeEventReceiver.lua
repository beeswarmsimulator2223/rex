-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadNudgeEventReceiver
-- Decompile time: 41.92 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local Constants = require(SquadsCore.Common.Constants)
local EventNames = require(SquadsCore.Analytics.EventNames)
local SquadToastActionsAndStates = require(SquadsCore.Enums.SquadToastActionsAndStates)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local actOnPartyNudge = require(SquadsCore.Thunks.actOnPartyNudge)
local createConversation = require(SquadsCore.Thunks.createConversation)
local React = require(Parent.React)
local ToastNotification = require(Parent.ToastNotification)
local ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local UserProfiles = require(Parent.UserProfiles)
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local LifecycleEvents = ToastNotification.LifecycleEvents
local NotificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local ShowNotificationSnoozeMenuSignal = ToastNotification.Signals.ShowNotificationSnoozeMenuSignal
local NotificationGroups = ToastNotification.NotificationGroups
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default
local UserProfileStore = UserProfiles.Stores.UserProfileStore
local FFlagEnablePartyInvitePromptToast = (require(Parent.SharedFlags)).FFlagEnablePartyInvitePromptToast

return function(a1)
    -- Line: 41
    -- upvalues: useDispatch (val), React (val), SquadExternalContractContext (val), useLocalUserId (val)
    -- upvalues: useLocalization (val), getStandardSizeAvatarHeadShotRbxthumb (val), UserProfileStore (val)
    -- upvalues: GuiService (val), RealtimeDelivery (val), Constants (val), FFlagEnablePartyInvitePromptToast (val)
    -- upvalues: EventNames (val), default (val), SquadToastActionsAndStates (val), NotificationTypeEnum (val)
    -- upvalues: actOnPartyNudge (val), LifecycleEvents (val), ShowNotificationSnoozeMenuSignal (val)
    -- upvalues: NotificationGroups (val), HttpService (val), createConversation (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u6 = React.useContext(SquadExternalContractContext)
    local u11 = tonumber((useLocalUserId())) or 0
    local u13 = u6.useIsChatEnabled()
    local u15 = u6.useIsLoadingChatSettings()
    local u18 = useLocalization({
        YouJoinedFriendParty = "Feature.Squads.Label.YouJoinedFriendParty",
        FriendJoinedYourParty = "Feature.Squads.Label.FriendJoinedYourParty",
        snoozeTitle = "Feature.Chat.Label.SnoozePartyNotifications",
        snoozeDescription = "Feature.Chat.Description.SnoozeDescription",
    })
    local u22 = React.useRef({})
    local useCallback = React.useCallback
    local v1 = {u11, u18.FriendJoinedYourParty, u18.YouJoinedFriendParty}
    local u30 = useCallback(
        function(a1, a2)
            -- Line: 58
            -- upvalues: u11 (val), getStandardSizeAvatarHeadShotRbxthumb (upval), UserProfileStore (upval)
            -- upvalues: GuiService (upval), u18 (val)
            if a1 ~= 0 and a2 ~= 0 then
                local v1 = nil

                if a1 == u11 then
                    v1 = a2
                elseif a2 == u11 then
                    v1 = a1
                end

                if v1 then
                    local u12 = getStandardSizeAvatarHeadShotRbxthumb((tostring(v1)))
                    ;(UserProfileStore.get()).fetchNamesByUserIds(
                        {(tostring(v1))},
                        function(a1_2)
                            -- Line: 72
                            -- upvalues: a1 (val), u11 (upval), GuiService (upval), u18 (upval), u12 (val)
                            local v1 = #a1_2.data

                            if v1 > 0 and a1_2.data[1] and a1_2.data[1].names then
                                v1 = a1_2.data[1].names.getCombinedName(false)

                                if a1 == u11 then
                                    GuiService:SendNotification({
                                        Title = u18.FriendJoinedYourParty:gsub(
                                            "{(.-)}",
                                            {combinedName = v1}
                                        ),
                                        Icon = u12,
                                    })
                                    return
                                end

                                GuiService:SendNotification({
                                    Title = u18.YouJoinedFriendParty:gsub(
                                        "{(.-)}",
                                        {combinedName = v1}
                                    ),
                                    Icon = u12,
                                })
                            end
                        end
                    )
                end
            end
        end,
        v1
    )
    local useRealtimeNamespace = RealtimeDelivery.useRealtimeNamespace
    local PARTY_NUDGE_RTN_NAMESPACE = Constants.PARTY_NUDGE_RTN_NAMESPACE
    local v2 = {u11, a1.currentSquadId, u30}

    useRealtimeNamespace(
        PARTY_NUDGE_RTN_NAMESPACE,
        function(a1_2)
            -- Line: 92
            -- upvalues: Constants (upval), FFlagEnablePartyInvitePromptToast (upval), u11 (val), a1 (val), u30 (val)
            if a1_2.nudgeType == Constants.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE then
                if a1_2.status == Constants.PARTY_INVITE_ACCEPTED_STATUS
                    and a1_2.inviterId == u11
                    and a1.currentSquadId ~= ""
                    and a1_2.groupUpId == a1.currentSquadId then
                    u30(a1_2.inviterId, a1_2.inviteeId)
                end
            elseif FFlagEnablePartyInvitePromptToast
                and a1_2.nudgeType == Constants.PARTY_INVITE_NUDGE_IN_EXPERIENCE_TYPE
                and a1_2.status == Constants.PARTY_INVITE_ACCEPTED_STATUS
                and a1_2.inviterId == u11
                and a1.currentSquadId ~= ""
                and a1_2.groupUpId == a1.currentSquadId then
                u30(a1_2.inviterId, a1_2.inviteeId)
            end
        end,
        v2
    )

    local useCallback_2 = React.useCallback
    local v3 = {u6.fireSquadAnalytics, u6.squadLocation}
    local u47 = useCallback_2(
        function(a1, a2)
            -- Line: 110
            -- upvalues: u6 (val), EventNames (upval), u22 (val)
            -- types: a1: string, a2: string
            u6.fireSquadAnalytics(
                EventNames.SquadToastActions,
                {
                    toastAction = a2,
                    toastType = if not u22.current[a1] then nil else u22.current[a1].toastType,
                    nudgeId = if not u22.current[a1] then nil else u22.current[a1].nudgeId,
                    nudgeType = if not u22.current[a1] then nil else u22.current[a1].nudgeType,
                    partyAttemptId = if not u22.current[a1] then nil else u22.current[a1].partyAttemptId,
                    squadLocation = u6.squadLocation,
                }
            )
        end,
        v3
    )
    local useEffect = React.useEffect
    v2 = {u47, u13, u6.setSquadPrompt, u6.fireSquadAnalytics, u6.squadLocation}

    useEffect(
        function()
            -- Line: 129
            -- upvalues: default (upval), u22 (val), u47 (val), SquadToastActionsAndStates (upval), Constants (upval)
            -- upvalues: NotificationTypeEnum (upval), u2 (val), actOnPartyNudge (upval), u6 (val), u13 (val)
            -- upvalues: FFlagEnablePartyInvitePromptToast (upval)
            local u4 = default:listenToDismissNotification(function(a1)
                -- Line: 131
                -- upvalues: u22 (upval), u47 (upval), SquadToastActionsAndStates (upval), Constants (upval)
                -- upvalues: NotificationTypeEnum (upval), u2 (upval), actOnPartyNudge (upval), u6 (upval), u13 (upval)
                -- upvalues: FFlagEnablePartyInvitePromptToast (upval)
                if a1.notificationId and u22.current[a1.notificationId] then
                    u47(a1.notificationId, SquadToastActionsAndStates.PartyNudgeGeneralDismiss)

                    if u22.current[a1.notificationId].shouldActWhenDismiss then
                        local v1 = u22.current[a1.notificationId]
                        local nudgeType = v1.nudgeType
                        local toastType = v1.toastType

                        if nudgeType == Constants.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE then
                            local REJECT_PARTY_INVITE_ACTION = nil

                            if toastType == NotificationTypeEnum.SquadNudgeInvite then
                                REJECT_PARTY_INVITE_ACTION = Constants.REJECT_PARTY_INVITE_ACTION
                            elseif toastType == NotificationTypeEnum.SquadStartPartyPrompt then
                                REJECT_PARTY_INVITE_ACTION = Constants.REJECT_START_PARTY_REQUEST_ACTION
                            end

                            if REJECT_PARTY_INVITE_ACTION then
                                u2(actOnPartyNudge(REJECT_PARTY_INVITE_ACTION, v1.nudgeId, false, u6.setSquadPrompt, u6.fireSquadAnalytics, u6.squadLocation, u13))
                            end
                        end

                        if FFlagEnablePartyInvitePromptToast
                            and nudgeType == Constants.PARTY_INVITE_NUDGE_IN_EXPERIENCE_TYPE then
                            local REJECT_PARTY_INVITE_ACTION_2 = nil

                            if toastType == NotificationTypeEnum.SquadNudgeInvite then
                                REJECT_PARTY_INVITE_ACTION_2 = Constants.REJECT_PARTY_INVITE_ACTION
                            elseif toastType == NotificationTypeEnum.SquadPartyInvitePrompt then
                                REJECT_PARTY_INVITE_ACTION_2 = Constants.REJECT_INVITE_PROMPT_ACTION
                            end

                            if REJECT_PARTY_INVITE_ACTION_2 then
                                u2(actOnPartyNudge(REJECT_PARTY_INVITE_ACTION_2, v1.nudgeId, false, u6.setSquadPrompt, u6.fireSquadAnalytics, u6.squadLocation, u13))
                            end
                        end
                    end
                end

                u22.current[a1.notificationId] = nil
            end)
            return function() -- Line: 195; upvalues: u4 (val)
                if u4 then
                    u4:Disconnect()
                end
            end
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {
        u47,
        u13,
        u6,
        u15,
        u6.setSquadPrompt,
        u6.fireSquadAnalytics,
        u6.squadLocation,
        a1.currentSquadId,
        a1.currentParentChannelId,
        u30,
        u18.snoozeTitle,
        u18.snoozeDescription,
    }

    useEffect_2(
        function()
            -- Line: 208
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), ShowNotificationSnoozeMenuSignal (upval)
            -- upvalues: u18 (val), NotificationGroups (upval), Constants (upval), u22 (val), u15 (val), u13 (val)
            -- upvalues: default (upval), HttpService (upval), u47 (val), SquadToastActionsAndStates (upval), u2 (val)
            -- upvalues: createConversation (upval), u6 (val), actOnPartyNudge (upval), a1 (val)
            -- upvalues: FFlagEnablePartyInvitePromptToast (upval), u30 (val)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.SquadStartPartyPrompt,
                function(a1_2)
                    -- Line: 212
                    -- upvalues: ShowNotificationSnoozeMenuSignal (upval), u18 (upval), NotificationGroups (upval)
                    -- upvalues: Constants (upval), u22 (upval), u15 (upval), u13 (upval), default (upval)
                    -- upvalues: HttpService (upval), u47 (upval), SquadToastActionsAndStates (upval), u2 (upval)
                    -- upvalues: createConversation (upval), u6 (upval), actOnPartyNudge (upval), a1 (upval)
                    if a1_2
                        and a1_2.userActionType == "click"
                        and a1_2.notificationData
                        and a1_2.visualItem
                        and a1_2.visualItem.visualItemName == "SnoozeSingleMetaAction" then
                        ShowNotificationSnoozeMenuSignal:fire({
                            context = "Toast",
                            description = u18.snoozeDescription,
                            notificationType = NotificationGroups.SquadStartPartyPromptGroup,
                            title = u18.snoozeTitle,
                        })
                    end

                    if a1_2
                        and a1_2.userActionType == "click"
                        and a1_2.notificationData
                        and a1_2.visualItem
                        and a1_2.visualItem.actionEventParams
                        and a1_2.visualItem.visualItemName then
                        if a1_2.visualItem.visualItemName
                                ~= Constants.START_PARTY_FROM_PROMPT_BUTTON_TYPE
                            and a1_2.visualItem.visualItemName
                                ~= Constants.DISMISS_START_PARTY_PROMPT_BUTTON_TYPE then
                            return
                        end

                        local id = a1_2.notificationData.id

                        if u22.current[id] then
                            local v1 = u22.current[id]
                            v1.shouldActWhenDismiss = false
                        end

                        if not u15 and not u13 then
                            default:dismissNotification(id)
                            return
                        end

                        local u58 = HttpService:JSONDecode(a1_2.visualItem.actionEventParams)

                        if u58.nudgeType == Constants.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE
                            and game.JobId ~= ""
                            and u58.gameInstanceId == game.JobId then
                            if a1_2.visualItem.visualItemName
                                == Constants.START_PARTY_FROM_PROMPT_BUTTON_TYPE then
                                default:dismissNotification(id)
                                u47(id, SquadToastActionsAndStates.PartyNudgeAccept)

                                u2(
                                    createConversation({
                                        conversationType = "one_to_one",
                                        userIds = {(tostring(u58.inviteeUserId))},
                                        source = Constants.START_PARTY_FROM_PROMPT_BUTTON_TYPE,
                                        squadContext = u6,
                                        onSuccessCallback = function(a1_2)
                                            -- Line: 262
                                            -- upvalues: u2 (upval), actOnPartyNudge (upval), Constants (upval)
                                            -- upvalues: u58 (val), a1 (upval), u6 (upval), u13 (upval), u22 (upval)
                                            -- upvalues: id (val)
                                            local v1 = u2
                                            local ACCEPT_START_PARTY_REQUEST_ACTION = Constants.ACCEPT_START_PARTY_REQUEST_ACTION
                                            local nudgeId = u58.nudgeId
                                            local v2 = false

                                            if a1.currentParentChannelId ~= "" then
                                                v2 = a1.currentParentChannelId ~= a1_2
                                            end

                                            local setSquadPrompt = u6.setSquadPrompt
                                            local fireSquadAnalytics = u6.fireSquadAnalytics
                                            local squadLocation = u6.squadLocation
                                            local partyAttemptId = if not u22.current[id] then
                                                nil
                                            else
                                                u22.current[id].partyAttemptId

                                            v1(actOnPartyNudge(ACCEPT_START_PARTY_REQUEST_ACTION, nudgeId, v2, setSquadPrompt, fireSquadAnalytics, squadLocation, u13, partyAttemptId, a1_2))
                                        end,
                                        onErrorCallback = function()
                                            -- Line: 280
                                            -- upvalues: u2 (upval), actOnPartyNudge (upval), Constants (upval)
                                            -- upvalues: u58 (val), u6 (upval), u13 (upval)
                                            u2(actOnPartyNudge(Constants.REJECT_START_PARTY_REQUEST_ACTION, u58.nudgeId, false, u6.setSquadPrompt, u6.fireSquadAnalytics, u6.squadLocation, u13))
                                        end,
                                    })
                                )

                                return
                            end

                            if a1_2.visualItem.visualItemName
                                == Constants.DISMISS_START_PARTY_PROMPT_BUTTON_TYPE then
                                u47(id, SquadToastActionsAndStates.PartyNudgeButtonDismiss)
                                u2(actOnPartyNudge(Constants.REJECT_START_PARTY_REQUEST_ACTION, u58.nudgeId, false, u6.setSquadPrompt, u6.fireSquadAnalytics, u6.squadLocation, u13))
                            end
                        end
                    end
                end
            )
            local u19 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.SquadNudgeInvite,
                function(a1_2)
                    -- Line: 319
                    -- upvalues: ShowNotificationSnoozeMenuSignal (upval), u18 (upval), NotificationGroups (upval)
                    -- upvalues: Constants (upval), u22 (upval), u15 (upval), u13 (upval), default (upval)
                    -- upvalues: HttpService (upval), FFlagEnablePartyInvitePromptToast (upval), u47 (upval)
                    -- upvalues: SquadToastActionsAndStates (upval), a1 (upval), u2 (upval), actOnPartyNudge (upval)
                    -- upvalues: u6 (upval), u30 (upval)
                    if a1_2
                        and a1_2.userActionType == "click"
                        and a1_2.notificationData
                        and a1_2.visualItem
                        and a1_2.visualItem.visualItemName == "SnoozeSingleMetaAction" then
                        ShowNotificationSnoozeMenuSignal:fire({
                            context = "Toast",
                            description = u18.snoozeDescription,
                            notificationType = NotificationGroups.SquadNudgeInviteGroup,
                            title = u18.snoozeTitle,
                        })
                    end

                    if a1_2
                        and a1_2.userActionType == "click"
                        and a1_2.notificationData
                        and a1_2.visualItem
                        and a1_2.visualItem.actionEventParams
                        and a1_2.visualItem.visualItemName then
                        if a1_2.visualItem.visualItemName
                                ~= Constants.JOIN_SQUAD_FROM_NUDGE_BUTTON_TYPE
                            and a1_2.visualItem.visualItemName
                                ~= Constants.DISMISS_SQUAD_NUDGE_BUTTON_TYPE then
                            return
                        end

                        local id = a1_2.notificationData.id

                        if u22.current[id] then
                            local v1 = u22.current[id]
                            v1.shouldActWhenDismiss = false
                        end

                        if not u15 and not u13 then
                            default:dismissNotification(id)
                            return
                        end

                        local u58 = HttpService:JSONDecode(a1_2.visualItem.actionEventParams)

                        if u58.nudgeType == Constants.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE
                            or FFlagEnablePartyInvitePromptToast
                                and u58.nudgeType == Constants.PARTY_INVITE_NUDGE_IN_EXPERIENCE_TYPE then
                            local v2
                            local ACCEPT_PARTY_INVITE_ACTION = nil
                            local v3 = false

                            if a1_2.visualItem.visualItemName
                                == Constants.JOIN_SQUAD_FROM_NUDGE_BUTTON_TYPE then
                                ACCEPT_PARTY_INVITE_ACTION = Constants.ACCEPT_PARTY_INVITE_ACTION
                                default:dismissNotification(id)
                                u47(id, SquadToastActionsAndStates.PartyNudgeAccept)

                                v2 = false

                                if a1.currentSquadId ~= "" then
                                    v2 = u58.squadId ~= a1.currentSquadId
                                end

                                v3 = v2
                            elseif a1_2.visualItem.visualItemName
                                == Constants.DISMISS_SQUAD_NUDGE_BUTTON_TYPE then
                                ACCEPT_PARTY_INVITE_ACTION = Constants.REJECT_PARTY_INVITE_ACTION
                                u47(id, SquadToastActionsAndStates.PartyNudgeButtonDismiss)
                            end

                            if ACCEPT_PARTY_INVITE_ACTION then
                                v2 = u2
                                local v4 = actOnPartyNudge
                                local nudgeId = u58.nudgeId
                                local setSquadPrompt = u6.setSquadPrompt
                                local fireSquadAnalytics = u6.fireSquadAnalytics
                                local squadLocation = u6.squadLocation
                                local partyAttemptId = if not u22.current[id] then
                                    nil
                                else
                                    u22.current[id].partyAttemptId
                                v4 = v4(ACCEPT_PARTY_INVITE_ACTION, nudgeId, v3, setSquadPrompt, fireSquadAnalytics, squadLocation, u13, partyAttemptId)
                                v2 = v2(v4)

                                v2:andThen(function()
                                    -- Line: 393
                                    -- upvalues: ACCEPT_PARTY_INVITE_ACTION (ref), Constants (upval), u30 (upval)
                                    -- upvalues: u58 (val)
                                    if ACCEPT_PARTY_INVITE_ACTION == Constants.ACCEPT_PARTY_INVITE_ACTION then
                                        local v1 = u30
                                        local inviteeUserId = u58.inviteeUserId

                                        v1(tonumber(u58.inviterUserId) or 0, tonumber(inviteeUserId) or 0)
                                    end
                                end)
                            end
                        end
                    end
                end
            )

            return function() -- Line: 407; upvalues: u9 (val), u19 (val)
                if u9 then
                    u9()
                end

                if u19 then
                    u19()
                end
            end
        end,
        v2
    )

    local useEffect_3 = React.useEffect
    v2 = {u13, u47, u15, a1.currentSquadId}

    useEffect_3(
        function()
            -- Line: 431
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), u15 (val), u13 (val), default (upval)
            -- upvalues: HttpService (upval), Constants (upval), a1 (val), u22 (val), u47 (val)
            -- upvalues: SquadToastActionsAndStates (upval), FFlagEnablePartyInvitePromptToast (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.Display,
                NotificationTypeEnum.SquadStartPartyPrompt,
                function(a1_2)
                    -- Line: 435
                    -- upvalues: u15 (upval), u13 (upval), default (upval), HttpService (upval), Constants (upval)
                    -- upvalues: a1 (upval), u22 (upval), u47 (upval), SquadToastActionsAndStates (upval)
                    local actionEventParams = a1_2.state.visualItems.button[1].actionEventParams
                    local id = a1_2.id

                    if not u15 and not u13 then
                        default:dismissNotification(id)
                        return
                    end

                    local v1 = false
                    local v2 = true
                    local v3 = true
                    local v4 = HttpService:JSONDecode(actionEventParams)

                    if v4.nudgeType == Constants.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE then
                        if a1.currentSquadId ~= "" then
                            v1 = true
                        elseif game.JobId == "" or v4.gameInstanceId ~= game.JobId then
                            v1 = true
                            v2 = false
                            v3 = false
                        end
                    end

                    if v2 then
                        u22.current[id] = {
                            toastType = a1_2.notificationType,
                            partyAttemptId = HttpService:GenerateGUID(false),
                            shouldActWhenDismiss = v3,
                            nudgeId = v4.nudgeId,
                            nudgeType = v4.nudgeType,
                        }
                        u47(id, SquadToastActionsAndStates.PartyNudgeDisplay)
                    end

                    if v1 then
                        default:dismissNotification(id)
                    end
                end
            )
            local u19 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.Display,
                NotificationTypeEnum.SquadNudgeInvite,
                function(a1_2)
                    -- Line: 484
                    -- upvalues: u15 (upval), u13 (upval), default (upval), HttpService (upval), Constants (upval)
                    -- upvalues: FFlagEnablePartyInvitePromptToast (upval), a1 (upval), u22 (upval), u47 (upval)
                    -- upvalues: SquadToastActionsAndStates (upval)
                    local actionEventParams = a1_2.state.visualItems.button[1].actionEventParams
                    local id = a1_2.id

                    if not u15 and not u13 then
                        default:dismissNotification(id)
                        return
                    end

                    local v1 = HttpService:JSONDecode(actionEventParams)

                    if v1.nudgeType == Constants.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE then
                        if a1.currentSquadId ~= "" and a1.currentSquadId == v1.squadId then
                            default:dismissNotification(id)
                            return
                        end

                        u22.current[id] = {
                            shouldActWhenDismiss = true,
                            toastType = a1_2.notificationType,
                            partyAttemptId = HttpService:GenerateGUID(false),
                            nudgeId = v1.nudgeId,
                            nudgeType = v1.nudgeType,
                        }
                        u47(id, SquadToastActionsAndStates.PartyNudgeDisplay)

                        return
                    end

                    if FFlagEnablePartyInvitePromptToast
                        and v1.nudgeType == Constants.PARTY_INVITE_NUDGE_IN_EXPERIENCE_TYPE
                        and a1.currentSquadId ~= ""
                        and a1.currentSquadId == v1.squadId then
                        default:dismissNotification(id)
                        return
                    end

                    u22.current[id] = {
                        shouldActWhenDismiss = true,
                        toastType = a1_2.notificationType,
                        partyAttemptId = HttpService:GenerateGUID(false),
                        nudgeId = v1.nudgeId,
                        nudgeType = v1.nudgeType,
                    }
                    u47(id, SquadToastActionsAndStates.PartyNudgeDisplay)
                end
            )

            return function() -- Line: 518; upvalues: u9 (val), u19 (val)
                if u9 then
                    u9()
                end

                if u19 then
                    u19()
                end
            end
        end,
        v2
    )

    if FFlagEnablePartyInvitePromptToast then
        local useEffect_4 = React.useEffect
        v2 = {
            u2,
            u47,
            u13,
            u15,
            u6.setSquadPrompt,
            u6.fireSquadAnalytics,
            u6.squadLocation,
            a1.currentSquadId,
            u18.snoozeTitle,
            u18.snoozeDescription,
        }

        useEffect_4(
            function()
                -- Line: 530
                -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), u15 (val), u13 (val)
                -- upvalues: default (upval), HttpService (upval), u22 (val), u47 (val)
                -- upvalues: SquadToastActionsAndStates (upval), a1 (val), ShowNotificationSnoozeMenuSignal (upval)
                -- upvalues: u18 (val), NotificationGroups (upval), Constants (upval), u2 (val), actOnPartyNudge (upval)
                -- upvalues: u6 (val)
                local u9 = LifecycleEvents:RegisterCallback(
                    LifecycleEvents.ToastEvents.Display,
                    NotificationTypeEnum.SquadPartyInvitePrompt,
                    function(a1_2)
                        -- Line: 535
                        -- upvalues: u15 (upval), u13 (upval), default (upval), HttpService (upval), u22 (upval)
                        -- upvalues: u47 (upval), SquadToastActionsAndStates (upval), a1 (upval)
                        local actionEventParams = a1_2.state.visualItems.button[1].actionEventParams
                        local id = a1_2.id

                        if not u15 and not u13 then
                            default:dismissNotification(id)
                            return
                        end

                        local v1 = HttpService:JSONDecode(actionEventParams)

                        if v1.gameInstanceId and v1.gameInstanceId ~= game.JobId then
                            default:dismissNotification(id)
                            return
                        end

                        u22.current[id] = {
                            shouldActWhenDismiss = true,
                            toastType = a1_2.notificationType,
                            partyAttemptId = HttpService:GenerateGUID(false),
                            nudgeId = v1.nudgeId,
                            nudgeType = v1.nudgeType,
                        }
                        u47(id, SquadToastActionsAndStates.PartyNudgeDisplay)

                        if a1.currentSquadId == "" then
                            default:dismissNotification(id)
                        end
                    end
                )
                local u19 = LifecycleEvents:RegisterCallback(
                    LifecycleEvents.ToastEvents.UserAction,
                    NotificationTypeEnum.SquadPartyInvitePrompt,
                    function(a1)
                        -- Line: 572
                        -- upvalues: ShowNotificationSnoozeMenuSignal (upval), u18 (upval), NotificationGroups (upval)
                        -- upvalues: Constants (upval), u22 (upval), u15 (upval), u13 (upval), default (upval)
                        -- upvalues: HttpService (upval), u47 (upval), SquadToastActionsAndStates (upval), u2 (upval)
                        -- upvalues: actOnPartyNudge (upval), u6 (upval)
                        if a1
                            and a1.userActionType == "click"
                            and a1.notificationData
                            and a1.visualItem
                            and a1.visualItem.visualItemName == "SnoozeSingleMetaAction" then
                            ShowNotificationSnoozeMenuSignal:fire({
                                context = "Toast",
                                description = u18.snoozeDescription,
                                notificationType = NotificationGroups.SquadPartyInvitePromptGroup,
                                title = u18.snoozeTitle,
                            })
                        end

                        if a1
                            and a1.userActionType == "click"
                            and a1.notificationData
                            and a1.visualItem
                            and a1.visualItem.actionEventParams then
                            local ACCEPT_INVITE_PROMPT_ACTION

                            if a1.visualItem.visualItemName
                                    ~= Constants.INVITE_FROM_PARTY_INVITE_PROMPT_BUTTON_TYPE
                                and a1.visualItem.visualItemName
                                    ~= Constants.DISMISS_PARTY_INVITE_PROMPT_BUTTON_TYPE then
                                return
                            end

                            local id = a1.notificationData.id
                            local v1 = u22.current[id]

                            if v1 then
                                v1.shouldActWhenDismiss = false
                            end

                            if not u15 and not u13 then
                                default:dismissNotification(id)
                                return
                            end

                            local v2 = HttpService:JSONDecode(a1.visualItem.actionEventParams)

                            if a1.visualItem.visualItemName
                                ~= Constants.INVITE_FROM_PARTY_INVITE_PROMPT_BUTTON_TYPE then
                                ACCEPT_INVITE_PROMPT_ACTION = Constants.REJECT_INVITE_PROMPT_ACTION
                                u47(id, SquadToastActionsAndStates.PartyNudgeButtonDismiss)
                            else
                                ACCEPT_INVITE_PROMPT_ACTION = Constants.ACCEPT_INVITE_PROMPT_ACTION
                                default:dismissNotification(id)
                                u47(id, SquadToastActionsAndStates.PartyNudgeAccept)
                            end

                            local v3 = u2
                            local nudgeId = v2.nudgeId
                            local setSquadPrompt = u6.setSquadPrompt
                            local fireSquadAnalytics = u6.fireSquadAnalytics
                            local squadLocation = u6.squadLocation
                            local partyAttemptId = if not v1 then nil else v1.partyAttemptId

                            v3(actOnPartyNudge(ACCEPT_INVITE_PROMPT_ACTION, nudgeId, false, setSquadPrompt, fireSquadAnalytics, squadLocation, u13, partyAttemptId))
                        end
                    end
                )

                return function() -- Line: 637; upvalues: u9 (val), u19 (val)
                    u9()
                    u19()
                end
            end,
            v2
        )

        local useEffect_5 = React.useEffect
        v2 = {a1.currentSquadId}

        useEffect_5(
            function() -- Line: 654; upvalues: a1 (val), u22 (val), NotificationTypeEnum (upval), default (upval)
                if a1.currentSquadId == "" then
                    for i, j in u22.current do
                        if j and j.toastType == NotificationTypeEnum.SquadPartyInvitePrompt then
                            default:dismissNotification(i)
                        end
                    end
                end
            end,
            v2
        )
    end

    local useEffect_6 = React.useEffect
    v2 = {a1.currentSquadId}

    useEffect_6(
        function()
            -- Line: 665
            -- upvalues: a1 (val), u22 (val), Constants (upval), NotificationTypeEnum (upval), default (upval)
            if a1.currentSquadId ~= "" then
                for i, j in u22.current do
                    if j
                        and j.nudgeType == Constants.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE
                        and j.toastType == NotificationTypeEnum.SquadStartPartyPrompt then
                        default:dismissNotification(i)
                    end
                end
            end
        end,
        v2
    )

    return nil
end