-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.ScheduledSquadEventReceiver
-- Decompile time: 14.93 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local HttpService = game:GetService("HttpService")
local Constants = require(SquadsCore.Common.Constants)
local createOrJoinSquad = require(SquadsCore.Thunks.createOrJoinSquad)
local GetScheduledSquadsStore = require(SquadsCore.Stores.GetScheduledSquadsStore)
local EventNames = require(SquadsCore.Analytics.EventNames)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local SquadToastActionsAndStates = require(SquadsCore.Enums.SquadToastActionsAndStates)
local SquadToastType = require(SquadsCore.Enums.SquadToastType)
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local ToastNotification = require(Parent.ToastNotification)
local ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol)
local useDispatch = (require(Parent.RoactUtils)).Hooks.RoactRodux.useDispatch
local LifecycleEvents = ToastNotification.LifecycleEvents
local NotificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default

return function()
    -- Line: 26
    -- upvalues: useDispatch (val), React (val), SquadExternalContractContext (val), default (val)
    -- upvalues: NotificationTypeEnum (val), LifecycleEvents (val), Constants (val), HttpService (val), EventNames (val)
    -- upvalues: SquadToastActionsAndStates (val), SquadToastType (val), createOrJoinSquad (val), RealtimeDelivery (val)
    -- upvalues: GetScheduledSquadsStore (val)
    local u1 = useDispatch()
    local u5 = React.useContext(SquadExternalContractContext)
    local u7 = u5.useIsChatEnabled()
    local v1 = {u7}

    React.useEffect(
        function() -- Line: 31; upvalues: default (upval), NotificationTypeEnum (upval), u7 (val)
            local u4 = default:listenToDisplayNotification(function(a1)
                -- Line: 33
                -- upvalues: NotificationTypeEnum (upval), u7 (upval), default (upval)
                if a1.notificationType == NotificationTypeEnum.ScheduledSquadHappeningNow then
                    if not u7 then
                        default:dismissNotification(a1.notificationId)
                    end
                elseif a1.notificationType == NotificationTypeEnum.ScheduledSquadReminder and not u7 then
                    default:dismissNotification(a1.notificationId)
                end
            end)
            return function() -- Line: 45; upvalues: u4 (val)
                u4:Disconnect()
            end
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {u1, u5.setSquadPrompt, u5.fireSquadAnalytics, u5.squadLocation}

    useEffect_2(
        function()
            -- Line: 51
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), Constants (upval), HttpService (upval)
            -- upvalues: u5 (val), EventNames (upval), SquadToastActionsAndStates (upval), SquadToastType (upval)
            -- upvalues: u1 (val), createOrJoinSquad (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.ScheduledSquadHappeningNow,
                function(a1)
                    -- Line: 55
                    -- upvalues: Constants (upval), HttpService (upval), u5 (upval), EventNames (upval)
                    -- upvalues: SquadToastActionsAndStates (upval), SquadToastType (upval), u1 (upval)
                    -- upvalues: createOrJoinSquad (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.visualItem
                        and a1.visualItem.actionEventParams
                        and a1.visualItem.visualItemName == Constants.JOIN_SQUAD then
                        local v1 = HttpService:JSONDecode(a1.visualItem.actionEventParams)
                        u5.fireSquadAnalytics(
                            EventNames.SquadToastActions,
                            {
                                parentChannelId = v1.parentChannelId,
                                toastAction = SquadToastActionsAndStates.ScheduledSquadHappeningNowJoinParty,
                                toastType = SquadToastType.ScheduledSquadHappeningNow,
                            }
                        )

                        local v2 = u1
                        local v3 = createOrJoinSquad
                        local parentChannelId = v1.parentChannelId
                        local setSquadPrompt = u5.setSquadPrompt
                        local fireSquadAnalytics_2 = u5.fireSquadAnalytics
                        local squadLocation = u5.squadLocation
                        local v4 = HttpService:GenerateGUID(false)
                        local scheduledGroupUpId = v1.scheduledGroupUpId

                        v2(
                            v3(
                                parentChannelId,
                                setSquadPrompt,
                                fireSquadAnalytics_2,
                                squadLocation,
                                v4,
                                function() -- Line: 77
                                end,
                                (tostring(scheduledGroupUpId))
                            )
                        )
                    end
                end
            )
            return function() -- Line: 85; upvalues: u9 (val)
                u9()
            end
        end,
        v1
    )

    RealtimeDelivery.useRealtimeNamespace(
        Constants.COMMUNICATION_CHANNEL_RTN_NAMESPACE,
        function(a1) -- Line: 97; upvalues: Constants (upval), GetScheduledSquadsStore (upval)
            if a1.Type == Constants.SCHEDULED_GROUP_UP_CHANGED_RTN_TYPE then
                local v1 = GetScheduledSquadsStore(false)

                for i, v in ipairs(a1.ScheduledGroupUpIds) do
                    v1.fetchAndCacheScheduledSquadStatus(v)
                end
            end
        end,
        {}
    )
end