-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadNudgeEventReceiver_NudgeV1Exp
-- Decompile time: 16.69 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local HttpService = game:GetService("HttpService")
local Constants = require(SquadsCore.Common.Constants)
local EventNames = require(SquadsCore.Analytics.EventNames)
local SquadGameJoinOrigin = require(SquadsCore.Enums.SquadGameJoinOrigin)
local SquadToastActionsAndStates = require(SquadsCore.Enums.SquadToastActionsAndStates)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local actOnPartyNudge = require(SquadsCore.Thunks.actOnPartyNudge)
local ExperienceService_2 = require(Parent.ExperienceService)
local React = require(Parent.React)
local ToastNotification = require(Parent.ToastNotification)
local ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol)
local useDispatch = (require(Parent.RoactUtils)).Hooks.RoactRodux.useDispatch
local ExperienceService = ExperienceService_2.ExperienceService
local GameParams = ExperienceService_2.GameParams
local LifecycleEvents = ToastNotification.LifecycleEvents
local NotificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default

return function(a1)
    -- Line: 34
    -- upvalues: useDispatch (val), React (val), SquadExternalContractContext (val), default (val), HttpService (val)
    -- upvalues: EventNames (val), SquadToastActionsAndStates (val), Constants (val), NotificationTypeEnum (val)
    -- upvalues: actOnPartyNudge (val), LifecycleEvents (val), GameParams (val), ExperienceService (val)
    -- upvalues: SquadGameJoinOrigin (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u6 = React.useContext(SquadExternalContractContext)
    local u8 = u6.useIsChatEnabled()
    local u10 = u6.useIsLoadingChatSettings()
    local u14 = React.useRef({})
    local v1 = {u10, u8}
    local u21 = React.useCallback(
        function(a1) -- Line: 43; upvalues: u10 (val), u8 (val), default (upval); types: a1: string
            if not u10 and not u8 then
                default:dismissNotification(a1)
                return true
            end

            return false
        end,
        v1
    )
    local u26 = React.useCallback(
        function(a1, a2, a3) -- Line: 52; upvalues: u14 (val), HttpService (upval); types: a1: string
            u14.current[a1] = {
                shouldActWhenDismiss = true,
                toastType = a2.notificationType,
                partyAttemptId = HttpService:GenerateGUID(false),
                nudgeId = a3.nudgeId,
                nudgeType = a3.nudgeType,
            }
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v2 = {u6.fireSquadAnalytics, u6.squadLocation}
    local u33 = useCallback_3(
        function(a1, a2)
            -- Line: 64
            -- upvalues: u6 (val), EventNames (upval), u14 (val)
            -- types: a1: string, a2: string
            u6.fireSquadAnalytics(
                EventNames.SquadToastActions,
                {
                    toastAction = a2,
                    toastType = if not u14.current[a1] then nil else u14.current[a1].toastType,
                    nudgeId = if not u14.current[a1] then nil else u14.current[a1].nudgeId,
                    nudgeType = if not u14.current[a1] then nil else u14.current[a1].nudgeType,
                    partyAttemptId = if not u14.current[a1] then nil else u14.current[a1].partyAttemptId,
                    squadLocation = u6.squadLocation,
                }
            )
        end,
        v2
    )
    local useEffect = React.useEffect
    local v3 = {u33, u8, u6.setSquadPrompt, u6.fireSquadAnalytics, u6.squadLocation}

    useEffect(
        function()
            -- Line: 83
            -- upvalues: default (upval), u14 (val), u33 (val), SquadToastActionsAndStates (upval), Constants (upval)
            -- upvalues: NotificationTypeEnum (upval), u2 (val), actOnPartyNudge (upval), u6 (val), u8 (val)
            local u4 = default:listenToDismissNotification(function(a1)
                -- Line: 85
                -- upvalues: u14 (upval), u33 (upval), SquadToastActionsAndStates (upval), Constants (upval)
                -- upvalues: NotificationTypeEnum (upval), u2 (upval), actOnPartyNudge (upval), u6 (upval), u8 (upval)
                if a1.notificationId and u14.current[a1.notificationId] then
                    u33(a1.notificationId, SquadToastActionsAndStates.PartyNudgeGeneralDismiss)

                    if u14.current[a1.notificationId].shouldActWhenDismiss then
                        local REJECT_PARTY_INVITE_ACTION
                        local v1 = u14.current[a1.notificationId]
                        local nudgeType = v1.nudgeType
                        local toastType = v1.toastType

                        if nudgeType == Constants.PARTY_TO_ONE_NUDGE_TYPE then
                            if toastType == NotificationTypeEnum.SquadNudgeInvite then
                                REJECT_PARTY_INVITE_ACTION = Constants.REJECT_PARTY_INVITE_ACTION
                                u2(actOnPartyNudge(REJECT_PARTY_INVITE_ACTION, v1.nudgeId, false, u6.setSquadPrompt, u6.fireSquadAnalytics, u6.squadLocation, u8))
                            end
                        elseif nudgeType == Constants.PARTY_TO_PARTY_NUDGE_TYPE
                            and toastType == NotificationTypeEnum.SquadNudgeInvite then
                            REJECT_PARTY_INVITE_ACTION = Constants.REJECT_PARTY_INVITE_ACTION
                            u2(actOnPartyNudge(REJECT_PARTY_INVITE_ACTION, v1.nudgeId, false, u6.setSquadPrompt, u6.fireSquadAnalytics, u6.squadLocation, u8))
                        end
                    end
                end

                u14.current[a1.notificationId] = nil
            end)
            return function() -- Line: 121; upvalues: u4 (val)
                if u4 then
                    u4:Disconnect()
                end
            end
        end,
        v3
    )

    local useEffect_2 = React.useEffect
    v3 = {
        u21,
        u33,
        u6,
        u6.setSquadPrompt,
        u6.fireSquadAnalytics,
        u6.squadLocation,
        a1.currentSquadId,
    }

    useEffect_2(
        function()
            -- Line: 134
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), u14 (val), u21 (val)
            -- upvalues: HttpService (upval), Constants (upval), default (upval), u33 (val)
            -- upvalues: SquadToastActionsAndStates (upval), GameParams (upval), ExperienceService (upval)
            -- upvalues: SquadGameJoinOrigin (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.SquadNudgeInvite,
                function(a1) -- Line: 138; upvalues: u14 (upval), u21 (upval), HttpService (upval), Constants (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.notificationData
                        and a1.visualItem
                        and a1.visualItem.actionEventParams
                        and a1.visualItem.visualItemName then
                        local v1
                        local id = a1.notificationData.id

                        if u14.current[id] then
                            v1 = u14.current[id]
                            v1.shouldActWhenDismiss = false
                        end

                        if u21(id) then
                            return
                        end

                        v1 = HttpService:JSONDecode(a1.visualItem.actionEventParams)

                        if v1.nudgeType == Constants.PARTY_TO_ONE_NUDGE_TYPE then end
                    end
                end
            )
            local u19 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.NudgeForInviterSquad,
                function(a1)
                    -- Line: 171
                    -- upvalues: u14 (upval), u21 (upval), HttpService (upval), Constants (upval), default (upval)
                    -- upvalues: u33 (upval), SquadToastActionsAndStates (upval), GameParams (upval)
                    -- upvalues: ExperienceService (upval), SquadGameJoinOrigin (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.notificationData
                        and a1.visualItem
                        and a1.visualItem.actionEventParams
                        and a1.visualItem.visualItemName then
                        local v1
                        local id = a1.notificationData.id

                        if u14.current[id] then
                            v1 = u14.current[id]
                            v1.shouldActWhenDismiss = false
                        end

                        if u21(id) then
                            return
                        end

                        v1 = HttpService:JSONDecode(a1.visualItem.actionEventParams)

                        if v1.nudgeType ~= Constants.PARTY_TO_ONE_NUDGE_TYPE
                            and v1.nudgeType ~= Constants.PARTY_TO_PARTY_NUDGE_TYPE then
                            return
                        end

                        if a1.visualItem.visualItemName
                            == Constants.JOIN_EXPERIENCE_FROM_NUDGE_BUTTON_TYPE then
                            default:dismissNotification(id)
                            u33(id, SquadToastActionsAndStates.PartyNudgeAccept)

                            local v2 = GameParams.fromPlaceId(v1.placeId)
                            ExperienceService:LaunchExperience(v2, SquadGameJoinOrigin.NudgeForInviterSquad, nil)

                            return
                        end

                        if a1.visualItem.visualItemName
                            == Constants.DISMISS_INVITER_SQUAD_NUDGE_BUTTON_TYPE then
                            u33(id, SquadToastActionsAndStates.PartyNudgeButtonDismiss)
                        end
                    end
                end
            )

            return function() -- Line: 217; upvalues: u9 (val), u19 (val)
                if u9 then
                    u9()
                end

                if u19 then
                    u19()
                end
            end
        end,
        v3
    )

    local useEffect_3 = React.useEffect
    v3 = {u21, u26, u33, a1.currentSquadId}

    useEffect_3(
        function()
            -- Line: 236
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), u21 (val), HttpService (upval)
            -- upvalues: Constants (upval), a1 (val), default (upval), u26 (val), u33 (val)
            -- upvalues: SquadToastActionsAndStates (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.Display,
                NotificationTypeEnum.SquadNudgeInvite,
                function(a1_2)
                    -- Line: 240
                    -- upvalues: u21 (upval), HttpService (upval), Constants (upval), a1 (upval), default (upval)
                    -- upvalues: u26 (upval), u33 (upval), SquadToastActionsAndStates (upval)
                    local actionEventParams = a1_2.state.visualItems.button[1].actionEventParams
                    local id = a1_2.id

                    if u21(id) then
                        return
                    end

                    local v1 = HttpService:JSONDecode(actionEventParams)

                    if v1.nudgeType ~= Constants.PARTY_TO_ONE_NUDGE_TYPE
                        and v1.nudgeType ~= Constants.PARTY_TO_PARTY_NUDGE_TYPE then
                        u26(id, a1_2, v1)
                        u33(id, SquadToastActionsAndStates.PartyNudgeDisplay)

                        return
                    end

                    if a1.currentSquadId ~= "" and a1.currentSquadId == v1.squadId then
                        default:dismissNotification(id)
                        return
                    end

                    u26(id, a1_2, v1)
                    u33(id, SquadToastActionsAndStates.PartyNudgeDisplay)
                end
            )
            local u19 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.Display,
                NotificationTypeEnum.NudgeForInviterSquad,
                function(a1_2)
                    -- Line: 269
                    -- upvalues: u21 (upval), HttpService (upval), Constants (upval), default (upval), a1 (upval)
                    -- upvalues: u26 (upval), u33 (upval), SquadToastActionsAndStates (upval)
                    local actionEventParams = a1_2.state.visualItems.button[1].actionEventParams
                    local id = a1_2.id

                    if u21(id) then
                        return
                    end

                    local v1 = HttpService:JSONDecode(actionEventParams)

                    if v1.nudgeType ~= Constants.PARTY_TO_ONE_NUDGE_TYPE
                        and v1.nudgeType ~= Constants.PARTY_TO_PARTY_NUDGE_TYPE then
                        u26(id, a1_2, v1)
                        u33(id, SquadToastActionsAndStates.PartyNudgeDisplay)

                        return
                    end

                    if v1.gameInstanceId == game.JobId then
                        default:dismissNotification(id)
                        return
                    end

                    if a1.currentSquadId ~= "" and a1.currentSquadId == v1.squadId then
                        u26(id, a1_2, v1)
                        u33(id, SquadToastActionsAndStates.PartyNudgeDisplay)

                        return
                    end

                    default:dismissNotification(id)
                end
            )
            local u29 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.Display,
                NotificationTypeEnum.SquadJoinRequestPrompt,
                function(a1)
                    -- Line: 301
                    -- upvalues: u21 (upval), HttpService (upval), u26 (upval), u33 (upval)
                    -- upvalues: SquadToastActionsAndStates (upval)
                    local actionEventParams = a1.state.visualItems.button[1].actionEventParams
                    local id = a1.id

                    if u21(id) then
                        return
                    end

                    local v1 = HttpService:JSONDecode(actionEventParams)
                    u26(id, a1, v1)
                    u33(id, SquadToastActionsAndStates.PartyNudgeDisplay)
                end
            )
            local u39 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.Display,
                NotificationTypeEnum.SquadAcceptJoinRequest,
                function(a1)
                    -- Line: 318
                    -- upvalues: u21 (upval), HttpService (upval), u26 (upval), u33 (upval)
                    -- upvalues: SquadToastActionsAndStates (upval)
                    local actionEventParams = a1.state.visualItems.button[1].actionEventParams
                    local id = a1.id

                    if u21(id) then
                        return
                    end

                    local v1 = HttpService:JSONDecode(actionEventParams)
                    u26(id, a1, v1)
                    u33(id, SquadToastActionsAndStates.PartyNudgeDisplay)
                end
            )

            return function() -- Line: 332; upvalues: u9 (val), u19 (val), u29 (val), u39 (val)
                if u9 then
                    u9()
                end

                if u19 then
                    u19()
                end

                if u29 then
                    u29()
                end

                if u39 then
                    u39()
                end
            end
        end,
        v3
    )

    return nil
end