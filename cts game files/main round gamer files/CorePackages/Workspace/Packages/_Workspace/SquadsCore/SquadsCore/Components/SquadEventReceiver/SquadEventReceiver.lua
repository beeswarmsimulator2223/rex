-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadEventReceiver
-- Decompile time: 45.35 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local SquadAppChatEventReceiver = require(script.Parent.SquadAppChatEventReceiver)
local SquadExperienceInviteEventReceiver = require(script.Parent.SquadExperienceInviteEventReceiver)
local SquadLifecycleEventReceiver = require(script.Parent.SquadLifecycleEventReceiver)
local SquadRccEventReceiver = require(script.Parent.SquadRccEventReceiver)
local SquadParentChannelEventReceiver = require(script.Parent.SquadParentChannelEventReceiver)
local ScheduledSquadEventReceiver = require(script.Parent.ScheduledSquadEventReceiver)
local SquadStorageEventReceiver = require(script.Parent.SquadStorageEventReceiver)
local SquadNudgeEventReceiver = require(script.Parent.SquadNudgeEventReceiver)
local SquadMemberStatusEventReceiver = require(script.Parent.SquadMemberStatusEventReceiver)
local SquadNudgeEventReceiver_NudgeV1Exp = require(script.Parent.SquadNudgeEventReceiver_NudgeV1Exp)
local SquadRegroupPromptEventReceiver = require(script.Parent.SquadRegroupPromptEventReceiver)
local CurrentSquadUpdated = require(SquadsCore.RoduxSquads).Actions.CurrentSquadUpdated
local EventNames = require(SquadsCore.Analytics.EventNames)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local SquadCoplayJoin = require(SquadsCore.Enums.SquadCoplayJoin)
local SquadLocationEnum = require(SquadsCore.Enums.SquadLocationEnum)
local SquadRootViewType = require(SquadsCore.Enums.SquadRootViewType)
local SquadToastActionsAndStates = require(SquadsCore.Enums.SquadToastActionsAndStates)
local SquadToastType = require(SquadsCore.Enums.SquadToastType)
local joinSquad = require(SquadsCore.Thunks.joinSquad)
local leaveSquad = require(SquadsCore.Thunks.leaveSquad)
local logInExpCoplayTelemetry = require(SquadsCore.Analytics.logInExpCoplayTelemetry)
local useOnSquadEnded = require(SquadsCore.Hooks.useOnSquadEnded)
local useCrossExperienceVoiceConnector = require(SquadsCore.Hooks.useCrossExperienceVoiceConnector)
local RegroupPromptNotificationState = require(SquadsCore.Utils.RegroupPromptNotificationState)
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local CrossExperienceVoiceManager = CrossExperienceVoice.CrossExperienceVoiceManager
local React = require(Parent.React)
local RoduxSquads = require(Parent.RoduxSquads)
local SharedFlags = require(Parent.SharedFlags)
local SoundManager_2 = require(Parent.SoundManager)
local ToastNotification = require(Parent.ToastNotification)
local ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol)
local useCrossExperienceVoice = CrossExperienceVoice.Hooks.useCrossExperienceVoice
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffectOnce = require(Parent.RoactUtils).Hooks.useEffectOnce
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useCurrentSquadSelector = RoduxSquads.Hooks.useCurrentSquadSelector
local Sounds = SoundManager_2.Sounds
local SoundManager = SoundManager_2.SoundManager
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local FFlagPartyVoiceBlockSync = SharedFlags.FFlagPartyVoiceBlockSync
local FFlagSquadAppChatRTNFix = SharedFlags.FFlagSquadAppChatRTNFix
local FIntPartyVoiceJoinRequestPulseCheckTimeout = SharedFlags.FIntPartyVoiceJoinRequestPulseCheckTimeout
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = SharedFlags.FFlagPartyDevAPIToRespectThirdPartySettingsEnabled
local FFlagReadAppChatFetchingVariable = SharedFlags.FFlagReadAppChatFetchingVariable
local FFlagEnablePartyNudgeV1_DEV = SharedFlags.FFlagEnablePartyNudgeV1_DEV
local FFlagAppChatNavigateBackIfOSAUnacknowledged = SharedFlags.FFlagAppChatNavigateBackIfOSAUnacknowledged
local FFlagAppChatShowOSAOnPageEntry = SharedFlags.FFlagAppChatShowOSAOnPageEntry
local FFlagEnableSquadRegroupExperimentation = SharedFlags.FFlagEnableSquadRegroupExperimentation
local FFlagEnableSquadRegroupServerCapacityCheck = SharedFlags.FFlagEnableSquadRegroupServerCapacityCheck
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default
local LifecycleEvents = ToastNotification.LifecycleEvents
local NotificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local default_2 = ToastNotification.ToastNotificationSnoozeManager.default
local SquadUnifyCoplayExperimentation = require(Parent.SocialExperiments).SquadUnifyCoplayExperimentation
local u209 = game:DefineFastFlag("LeaveSquadIfChatDisabled", false)

return function()
    -- Line: 78
    -- upvalues: useDispatch (val), useLocalUserId (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useCurrentSquadSelector (val), useEffectOnce (val), logInExpCoplayTelemetry (val)
    -- upvalues: SquadCoplayJoin (val), LifecycleEvents (val), NotificationTypeEnum (val), EventNames (val)
    -- upvalues: SquadToastActionsAndStates (val), SquadToastType (val), HttpService (val), default (val)
    -- upvalues: joinSquad (val), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (val), default_2 (val)
    -- upvalues: SoundManager (val), Sounds (val), GetFFlagEnableCrossExpVoice (val), FFlagPartyVoiceBlockSync (val)
    -- upvalues: useSelector (val), CrossExperienceVoiceManager (val), FIntPartyVoiceJoinRequestPulseCheckTimeout (val)
    -- upvalues: useCrossExperienceVoice (val), useCrossExperienceVoiceConnector (val), useOnSquadEnded (val)
    -- upvalues: FFlagReadAppChatFetchingVariable (val), u209 (val), leaveSquad (val), CurrentSquadUpdated (val)
    -- upvalues: FFlagAppChatNavigateBackIfOSAUnacknowledged (val), FFlagAppChatShowOSAOnPageEntry (val)
    -- upvalues: FFlagEnableSquadRegroupServerCapacityCheck (val), Players (val)
    -- upvalues: FFlagEnableSquadRegroupExperimentation (val), SquadLocationEnum (val), ExperienceService (val)
    -- upvalues: RegroupPromptNotificationState (val), SquadLifecycleEventReceiver (val)
    -- upvalues: SquadParentChannelEventReceiver (val), SquadUnifyCoplayExperimentation (val)
    -- upvalues: SquadMemberStatusEventReceiver (val), FFlagSquadAppChatRTNFix (val), SquadRootViewType (val)
    -- upvalues: SquadAppChatEventReceiver (val), SquadExperienceInviteEventReceiver (val), SquadRccEventReceiver (val)
    -- upvalues: SquadStorageEventReceiver (val), FFlagEnablePartyNudgeV1_DEV (val)
    -- upvalues: SquadNudgeEventReceiver_NudgeV1Exp (val), SquadNudgeEventReceiver (val)
    -- upvalues: ScheduledSquadEventReceiver (val), SquadRegroupPromptEventReceiver (val)
    local v1
    local u1 = useDispatch()
    local u6 = tonumber((useLocalUserId())) or 0
    local u10 = React.useContext(SquadExternalContractContext)
    local v2 = u10.useSquadRootView()
    local u14 = u10.useIsChatEnabled()
    local u16 = u10.useIsLoadingChatSettings()
    local u18 = useCurrentSquadSelector()
    local squadId = if not u18 then "" else if not u18.squadId then "" else u18.squadId
    local parentChannelId = if not u18 then
        ""
    else
        if not u18.parentChannelId then "" else u18.parentChannelId

    useEffectOnce(
        function()
            -- Line: 93
            -- upvalues: u18 (val), logInExpCoplayTelemetry (upval), squadId (val), u10 (val), SquadCoplayJoin (upval)
            if u18 then
                logInExpCoplayTelemetry(squadId, u18.members, u10.squadLocation, SquadCoplayJoin.ExperienceJoin, u10.fireSquadAnalytics)
            end
        end,
        {}
    )

    local useEffect = React.useEffect
    local v3 = {}
    local v4 = joinSquad
    local fireSquadAnalytics = u10.fireSquadAnalytics
    local setSquadPrompt = u10.setSquadPrompt
    local squadLocation = u10.squadLocation
    v3[1] = parentChannelId
    v3[2] = u1
    v3[3] = v4
    v3[4] = fireSquadAnalytics
    v3[5] = setSquadPrompt
    v3[6] = squadLocation
    v3[7] = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then nil else u14

    useEffect(
        function()
            -- Line: 112
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), u10 (val), EventNames (upval)
            -- upvalues: parentChannelId (val), SquadToastActionsAndStates (upval), SquadToastType (upval)
            -- upvalues: HttpService (upval), default (upval), u1 (val), joinSquad (upval)
            -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), u14 (val)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.SquadInvitation,
                function(a1)
                    -- Line: 116
                    -- upvalues: u10 (upval), EventNames (upval), parentChannelId (upval)
                    -- upvalues: SquadToastActionsAndStates (upval), SquadToastType (upval), HttpService (upval)
                    -- upvalues: default (upval), u1 (upval), joinSquad (upval)
                    -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), u14 (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.notificationData
                        and a1.visualItem
                        and a1.visualItem.eventName == "JoinSquad"
                        and a1.visualItem.actionEventParams then
                        u10.fireSquadAnalytics(
                            EventNames.SquadToastActions,
                            {
                                parentChannelId = parentChannelId,
                                toastAction = SquadToastActionsAndStates.SquadInviteAccept,
                                toastType = SquadToastType.SquadInvite,
                            }
                        )

                        local v1 = HttpService:JSONDecode(a1.visualItem.actionEventParams)
                        default:dismissNotification(a1.notificationData.id)

                        local v2 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then true else u14
                        u1(joinSquad(v1.squadId, u10.setSquadPrompt, u10.fireSquadAnalytics, u10.squadLocation, v2))
                    end
                end
            )
            return function() -- Line: 146; upvalues: u9 (val)
                u9()
            end
        end,
        v3
    )

    local useEffect_2 = React.useEffect
    v3 = {}
    v4 = joinSquad
    local fireSquadAnalytics_2 = u10.fireSquadAnalytics
    local setSquadPrompt_2 = u10.setSquadPrompt
    local showGroupOSADialog = u10.showGroupOSADialog
    local squadLocation_2 = u10.squadLocation
    v3[1] = parentChannelId
    v3[2] = u1
    v3[3] = v4
    v3[4] = fireSquadAnalytics_2
    v3[5] = setSquadPrompt_2
    v3[6] = showGroupOSADialog
    v3[7] = squadLocation_2
    v3[8] = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then nil else u14

    useEffect_2(
        function()
            -- Line: 158
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), HttpService (upval), u10 (val)
            -- upvalues: default (upval), EventNames (upval), parentChannelId (val), SquadToastActionsAndStates (upval)
            -- upvalues: SquadToastType (upval), u1 (val), joinSquad (upval)
            -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), u14 (val)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.SquadInvitationV2,
                function(a1)
                    -- Line: 162
                    -- upvalues: HttpService (upval), u10 (upval), default (upval), EventNames (upval)
                    -- upvalues: parentChannelId (upval), SquadToastActionsAndStates (upval), SquadToastType (upval)
                    -- upvalues: u1 (upval), joinSquad (upval)
                    -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), u14 (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.notificationData
                        and a1.visualItem
                        and a1.visualItem.actionEventParams then
                        local u11 = HttpService:JSONDecode(a1.visualItem.actionEventParams)

                        if a1.visualItem.visualItemName == "view" and u10.showGroupOSADialog then
                            default:dismissNotification(a1.notificationData.id)

                            u10.fireSquadAnalytics(
                                EventNames.SquadToastActions,
                                {
                                    parentChannelId = parentChannelId,
                                    toastAction = SquadToastActionsAndStates.SquadInviteViewOsa,
                                    toastType = SquadToastType.SquadInviteV2,
                                }
                            )

                            u10.showGroupOSADialog(
                                u11.chatId,
                                function()
                                    -- Line: 180
                                    -- upvalues: u1 (upval), joinSquad (upval), u11 (val), u10 (upval)
                                    -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), u14 (upval)
                                    local v1 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then
                                        true
                                    else
                                        u14
                                    u1(joinSquad(u11.squadId, u10.setSquadPrompt, u10.fireSquadAnalytics, u10.squadLocation, v1))
                                end,
                                function() -- Line: 190
                                end
                            )

                            return
                        end

                        if a1.visualItem.visualItemName == "join" then
                            default:dismissNotification(a1.notificationData.id)

                            u10.fireSquadAnalytics(
                                EventNames.SquadToastActions,
                                {
                                    parentChannelId = parentChannelId,
                                    toastAction = SquadToastActionsAndStates.SquadInviteAccept,
                                    toastType = SquadToastType.SquadInviteV2,
                                }
                            )

                            local v1 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then
                                true
                            else
                                u14
                            u1(joinSquad(u11.squadId, u10.setSquadPrompt, u10.fireSquadAnalytics, u10.squadLocation, v1))
                        end
                    end
                end
            )
            return function() -- Line: 213; upvalues: u9 (val)
                u9()
            end
        end,
        v3
    )

    v3 = {u14}
    React.useEffect(
        function()
            -- Line: 228
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), u14 (val), default_2 (upval)
            -- upvalues: SoundManager (upval), Sounds (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.Display,
                NotificationTypeEnum.SquadInvitation,
                function(a1)
                    -- Line: 232
                    -- upvalues: u14 (upval), default_2 (upval), SoundManager (upval), Sounds (upval)
                    if u14 and not default_2:isSnoozedNotificationType(a1.notificationType) then
                        SoundManager:PlaySound(Sounds.PartyToast.Name)
                    end
                end
            )
            return function() -- Line: 242; upvalues: u9 (val)
                if u9 then
                    u9()
                end
            end
        end,
        v3
    )

    v3 = {u14}
    React.useEffect(
        function()
            -- Line: 248
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), u14 (val), default_2 (upval)
            -- upvalues: SoundManager (upval), Sounds (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.Display,
                NotificationTypeEnum.SquadInvitationV2,
                function(a1)
                    -- Line: 252
                    -- upvalues: u14 (upval), default_2 (upval), SoundManager (upval), Sounds (upval)
                    if u14 and not default_2:isSnoozedNotificationType(a1.notificationType) then
                        SoundManager:PlaySound(Sounds.PartyToast.Name)
                    end
                end
            )
            return function() -- Line: 262; upvalues: u9 (val)
                if u9 then
                    u9()
                end
            end
        end,
        v3
    )

    v3 = {squadId, u6, u14}
    React.useEffect(
        function()
            -- Line: 270
            -- upvalues: default (upval), NotificationTypeEnum (upval), u14 (val), u6 (val), HttpService (upval)
            -- upvalues: squadId (val)
            local u4 = default:listenToDisplayNotification(function(a1)
                -- Line: 272
                -- upvalues: NotificationTypeEnum (upval), u14 (upval), default (upval), u6 (upval), HttpService (upval)
                -- upvalues: squadId (upval)
                local v1

                if not a1 then
                    return
                end

                if a1.notificationType ~= NotificationTypeEnum.SquadInvitation
                    and a1.notificationType ~= NotificationTypeEnum.SquadInvitationV2
                    and a1.notificationType ~= NotificationTypeEnum.SquadExperienceInvitation
                    and a1.notificationType ~= NotificationTypeEnum.SquadJoinRequestPrompt
                    and a1.notificationType ~= NotificationTypeEnum.SquadAcceptJoinRequest then
                    if u6 <= 0 then
                        if a1.notificationId then
                            if a1.notificationType == NotificationTypeEnum.SquadInvitation
                                or a1.notificationType == NotificationTypeEnum.SquadInvitationV2
                                or a1.notificationType == NotificationTypeEnum.SquadExperienceInvitation then
                                default:dismissNotification(a1.notificationId)
                            end
                        end

                        return
                    end

                    if a1.notificationType == NotificationTypeEnum.SquadInvitation
                        or a1.notificationType == NotificationTypeEnum.SquadInvitationV2 then
                        v1 = HttpService:JSONDecode(a1.lifecycleData)

                        if squadId == v1.squadId then
                            default:dismissNotification(a1.notificationId)
                        end
                    end

                    return
                end

                if not u14 then
                    default:dismissNotification(a1.notificationId)
                    return
                end

                if u6 <= 0 then
                    if a1.notificationId then
                        if a1.notificationType == NotificationTypeEnum.SquadInvitation
                            or a1.notificationType == NotificationTypeEnum.SquadInvitationV2
                            or a1.notificationType == NotificationTypeEnum.SquadExperienceInvitation then
                            default:dismissNotification(a1.notificationId)
                        end
                    end

                    return
                end

                if a1.notificationType == NotificationTypeEnum.SquadInvitation
                    or a1.notificationType == NotificationTypeEnum.SquadInvitationV2 then
                    v1 = HttpService:JSONDecode(a1.lifecycleData)

                    if squadId == v1.squadId then
                        default:dismissNotification(a1.notificationId)
                    end
                end
            end)
            return function() -- Line: 322; upvalues: u4 (val)
                u4:Disconnect()
            end
        end,
        v3
    )

    local useEffect_6 = React.useEffect
    v3 = {parentChannelId, u10.fireSquadAnalytics}

    useEffect_6(
        function()
            -- Line: 328
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), u10 (val), EventNames (upval)
            -- upvalues: parentChannelId (val), SquadToastActionsAndStates (upval), SquadToastType (upval)
            -- upvalues: default (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.SquadJoinRequestPrompt,
                function(a1)
                    -- Line: 332
                    -- upvalues: u10 (upval), EventNames (upval), parentChannelId (upval)
                    -- upvalues: SquadToastActionsAndStates (upval), SquadToastType (upval), default (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.notificationData
                        and a1.visualItem
                        and a1.visualItem.eventName == "RequestToJoinParty"
                        and a1.visualItem.actionEventParams then
                        u10.fireSquadAnalytics(
                            EventNames.SquadToastActions,
                            {
                                parentChannelId = parentChannelId,
                                toastAction = SquadToastActionsAndStates.RequestToJoinPartyAccept,
                                toastType = SquadToastType.RequestToJoinParty,
                            }
                        )

                        default:dismissNotification(a1.notificationData.id)
                    end
                end
            )
            return function() -- Line: 356; upvalues: u9 (val)
                u9()
            end
        end,
        v3
    )

    local useEffect_7 = React.useEffect
    v3 = {parentChannelId, u10.fireSquadAnalytics}

    useEffect_7(
        function()
            -- Line: 362
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), u10 (val), EventNames (upval)
            -- upvalues: parentChannelId (val), SquadToastActionsAndStates (upval), SquadToastType (upval)
            -- upvalues: default (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.SquadAcceptJoinRequest,
                function(a1)
                    -- Line: 366
                    -- upvalues: u10 (upval), EventNames (upval), parentChannelId (upval)
                    -- upvalues: SquadToastActionsAndStates (upval), SquadToastType (upval), default (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.notificationData
                        and a1.visualItem
                        and a1.visualItem.eventName == "AcceptPartyJoinRequest"
                        and a1.visualItem.actionEventParams then
                        u10.fireSquadAnalytics(
                            EventNames.SquadToastActions,
                            {
                                parentChannelId = parentChannelId,
                                toastAction = SquadToastActionsAndStates.AcceptPartyJoinRequestAccept,
                                toastType = SquadToastType.AcceptPartyJoinRequest,
                            }
                        )

                        default:dismissNotification(a1.notificationData.id)
                    end
                end
            )
            return function() -- Line: 390; upvalues: u9 (val)
                u9()
            end
        end,
        v3
    )

    if GetFFlagEnableCrossExpVoice() and FFlagPartyVoiceBlockSync then
        local u158 = useSelector(
            (React.useCallback(
                function(a1) -- Line: 398
                    return a1.Squad.UserBlocking.isBlockedByMe
                end,
                {}
            ))
        )
        local u162 = React.useRef({})
        v4 = {u158}

        React.useEffect(
            function() -- Line: 405; upvalues: u162 (val), u158 (val), CrossExperienceVoiceManager (upval)
                local v1

                if u162.current == u158 then
                    return
                end

                for k, v in pairs(u158) do
                    v1 = u162.current[k] or false

                    if not v then
                        if not v and v1 then
                            CrossExperienceVoiceManager.default:unblockVoiceParticipant(k)
                        end
                    elseif not v1 then
                        CrossExperienceVoiceManager.default:blockVoiceParticipant(k)
                    elseif not v and v1 then
                        CrossExperienceVoiceManager.default:unblockVoiceParticipant(k)
                    end
                end

                u162.current = u158
            end,
            v4
        )
    end

    if GetFFlagEnableCrossExpVoice() then
        if not (FIntPartyVoiceJoinRequestPulseCheckTimeout > 0) then
            useCrossExperienceVoice()
        else
            useCrossExperienceVoice({handleRCCConnectionTimeout = true})
        end

        local u179 = useCrossExperienceVoiceConnector()
        useOnSquadEnded(function() -- Line: 434; upvalues: u179 (val)
            u179()
        end)
    end

    local useEffect_9 = React.useEffect
    v3 = {}
    local setSquadPrompt_3 = if not u209 then nil else u10.setSquadPrompt
    local squadLocation_3 = if not u209 then nil else u10.squadLocation
    v3[1] = u14
    v3[2] = squadId
    v3[3] = if not FFlagReadAppChatFetchingVariable then nil else u16
    v3[4] = setSquadPrompt_3
    v3[5] = squadLocation_3

    useEffect_9(
        function()
            -- Line: 439
            -- upvalues: FFlagReadAppChatFetchingVariable (upval), u16 (val), u14 (val), squadId (val), u209 (upval)
            -- upvalues: u1 (val), leaveSquad (upval), u10 (val)
            -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), CurrentSquadUpdated (upval)
            if FFlagReadAppChatFetchingVariable and u16 then
                return
            end

            if not u14 and squadId ~= "" then
                if u209 then
                    u1(leaveSquad(nil, u10.setSquadPrompt, nil, u10.squadLocation, if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then true else u14))
                    return
                end

                u1(CurrentSquadUpdated(nil))
            end
        end,
        v3
    )

    if FFlagAppChatNavigateBackIfOSAUnacknowledged and not FFlagAppChatShowOSAOnPageEntry then
        local u258 = u10.shouldShowOSAForConversation((u10.useGetConversationFromId(parentChannelId)))
        local useEffect_10 = React.useEffect
        v1 = {u258, squadId, u10.setSquadPrompt, u10.squadLocation}

        useEffect_10(
            function() -- Line: 472; upvalues: u258 (val), squadId (val), u1 (val), leaveSquad (upval), u10 (val)
                if u258 and squadId ~= "" then
                    u1(leaveSquad(nil, u10.setSquadPrompt, nil, u10.squadLocation, true))
                end
            end,
            v1
        )
    end

    local v5 = if not FFlagEnableSquadRegroupServerCapacityCheck then true else 1 < Players.MaxPlayers
    local selfPermissions = FFlagEnableSquadRegroupExperimentation

    if selfPermissions then
        selfPermissions = false

        if u10.squadLocation == SquadLocationEnum.InExperience then
            selfPermissions = v5
                and u18
                    and u18.selfPermissions
                        and u18.selfPermissions.canSeeRegroupPromptToast and #u18.members > 1
        end
    end

    React.useEffect(
        function()
            -- Line: 496
            -- upvalues: FFlagEnableSquadRegroupExperimentation (upval), ExperienceService (upval)
            -- upvalues: RegroupPromptNotificationState (upval)
            if not FFlagEnableSquadRegroupExperimentation then
                return function() -- Line: 498
                end
            end

            local u6 = ExperienceService:RegisterForExperienceLeave(function()
                -- Line: 501
                -- upvalues: RegroupPromptNotificationState (upval)
                local v1 = RegroupPromptNotificationState.getActiveNotifId()
                RegroupPromptNotificationState.dismissNotification(v1)
            end)

            return function() -- Line: 506; upvalues: u6 (val)
                if u6 and u6.Disconnect then
                    u6:Disconnect()
                end
            end
        end,
        {}
    )

    v1 = {squadId}
    React.useEffect(
        function()
            -- Line: 513
            -- upvalues: FFlagEnableSquadRegroupExperimentation (upval), RegroupPromptNotificationState (upval)
            -- upvalues: squadId (val)
            if FFlagEnableSquadRegroupExperimentation then
                local v1 = RegroupPromptNotificationState.getActiveNotifId()
                local v2 = RegroupPromptNotificationState.getActiveSquadId()

                if v1 ~= nil and squadId ~= v2 then
                    RegroupPromptNotificationState.dismissNotification(v1)
                end
            end
        end,
        v1
    )

    local createElement = React.createElement
    local Fragment = React.Fragment
    v4 = {
        SquadLifecycleEventReceiver = React.createElement(
            SquadLifecycleEventReceiver,
            {currentSquadId = squadId}
        ),
    }
    v4.SquadParentChannelEventReceiver = if not u18 then
        nil
    else
        React.createElement(
            SquadParentChannelEventReceiver,
            {currentParentChannelId = u18.parentChannelId}
        )
    v4.SquadMemberStatusEventReceiver = if SquadUnifyCoplayExperimentation.getOneOnOnePartyCreationEnabled() then
        if u10.squadLocation ~= SquadLocationEnum.InExperience then
            nil
        else
            React.createElement(SquadMemberStatusEventReceiver)
    else
        if not SquadUnifyCoplayExperimentation.getMultiInvitePartyCreationEnabled() then
            nil
        else
            if u10.squadLocation ~= SquadLocationEnum.InExperience then
                nil
            else
                React.createElement(SquadMemberStatusEventReceiver)
    v4.SquadAppChatEventReceiver = if FFlagSquadAppChatRTNFix or v2 == SquadRootViewType.None then
        nil
    else
        React.createElement(
            SquadAppChatEventReceiver,
            {conversationId = if not u18 then nil else u18.parentChannelId}
        )
    v4.SquadExperienceInviteEventReceiver = React.createElement(
        SquadExperienceInviteEventReceiver,
        {currentSquadId = squadId}
    )
    v4.SquadRccEventReceiver = if u10.squadLocation ~= SquadLocationEnum.InExperience then
        nil
    else
        React.createElement(
            SquadRccEventReceiver,
            {currentSquadId = squadId}
        )
    v4.SquadStorageEventReceiver = React.createElement(SquadStorageEventReceiver)
    v4.SquadNudgeEventReceiver = React.createElement(
        if not FFlagEnablePartyNudgeV1_DEV then SquadNudgeEventReceiver else SquadNudgeEventReceiver_NudgeV1Exp,
        {currentSquadId = squadId, currentParentChannelId = parentChannelId}
    )
    v4.ScheduledSquadEventReceiver = React.createElement(ScheduledSquadEventReceiver)
    v4.SquadRegroupPromptEventReceiver = if not selfPermissions then
        nil
    else
        React.createElement(
            SquadRegroupPromptEventReceiver,
            {currentSquadMembers = u18 and u18.members or {}, currentSquadId = squadId}
        )

    return createElement(Fragment, nil, v4)
end