-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.AppChatToastEventReceiver
-- Decompile time: 8.73 ms

local AppChat = script:FindFirstAncestor("AppChat")
local HttpService = game:GetService("HttpService")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local ToastNotification = require(Parent.ToastNotification)
local default = require(Parent.ToastNotificationsProtocol).ToastNotificationProtocol.default
local NotificationGroups = ToastNotification.NotificationGroups
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local shouldHideFriendsChatToast = require(script.Parent.shouldHideFriendsChatToast)
local LifecycleEvents = ToastNotification.LifecycleEvents
local NotificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local ShowNotificationSnoozeMenuSignal = ToastNotification.Signals.ShowNotificationSnoozeMenuSignal
local DismissNotificationSnoozeMenuSignal = ToastNotification.Signals.DismissNotificationSnoozeMenuSignal
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagAppChatInExpToastSnoozeMenuDismissFix = SharedFlags.GetFFlagAppChatInExpToastSnoozeMenuDismissFix
local FFlagAppChatToastChatTerminologyFixEnabled = SharedFlags.FFlagAppChatToastChatTerminologyFixEnabled
local FFlagAppChatEnableReactions = SharedFlags.FFlagAppChatEnableReactions
local u56 = {hideAllChatToasts = false, isAppChatVisible = false, isInExperience = false}

function u56.navigateToChat() -- Line: 53
end

return function(a1)
    -- Line: 56
    -- upvalues: Cryo (val), u56 (val), useLocalization (val), FFlagAppChatToastChatTerminologyFixEnabled (val)
    -- upvalues: UniversalAppPolicy (val), GetFFlagAppChatInExpToastSnoozeMenuDismissFix (val), useIsChatEnabled (val)
    -- upvalues: React (val), LifecycleEvents (val), NotificationTypeEnum (val), HttpService (val), default (val)
    -- upvalues: ShowNotificationSnoozeMenuSignal (val), NotificationGroups (val), FFlagAppChatEnableReactions (val)
    -- upvalues: shouldHideFriendsChatToast (val), DismissNotificationSnoozeMenuSignal (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u56, a1)
    local u21 = useLocalization({
        snoozeDescription = "Feature.Chat.Description.SnoozeDescription",
        snoozeTitle = if not FFlagAppChatToastChatTerminologyFixEnabled then
            "Feature.Chat.Label.MuteInGameChatToastNotifications"
        else
            if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
                "Feature.Chat.Label.MuteInGamePartyToastNotifications"
            else
                "Feature.Chat.Label.MuteInGameChatToastNotifications",
    })
    local isAppChatVisible = if not GetFFlagAppChatInExpToastSnoozeMenuDismissFix() then
        u6.hideAllChatToasts
    else
        u6.isAppChatVisible
    local u31 = UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTab()
    local v1 = useIsChatEnabled()
    local u38 = isAppChatVisible or not v1
    local useEffect = React.useEffect
    local v2 = {u6.navigateToChat, u21}

    useEffect(
        function()
            -- Line: 77
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), HttpService (upval), default (upval)
            -- upvalues: u6 (val), ShowNotificationSnoozeMenuSignal (upval), u21 (val), NotificationGroups (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.ChatNewMessage,
                function(a1)
                    -- Line: 81
                    -- upvalues: HttpService (upval), default (upval), u6 (upval)
                    -- upvalues: ShowNotificationSnoozeMenuSignal (upval), u21 (upval), NotificationGroups (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.notificationData
                        and a1.visualItem
                        and a1.visualItem.eventName == "ChatMessageBody"
                        and a1.visualItem.actionEventParams then
                        local v1 = HttpService:JSONDecode(a1.visualItem.actionEventParams)
                        default:dismissNotification(a1.notificationData.id)
                        u6.navigateToChat(v1.conversationId)
                    end

                    if a1
                        and a1.userActionType == "click"
                        and a1.notificationData
                        and a1.visualItem
                        and a1.visualItem.eventName == "ChatMessageSnoozeSingleMetaAction" then
                        ShowNotificationSnoozeMenuSignal:fire({
                            context = "Toast",
                            description = u21.snoozeDescription,
                            notificationType = NotificationGroups.ChatMessageGroup,
                            title = u21.snoozeTitle,
                        })
                    end
                end
            )
            return function() -- Line: 113; upvalues: u9 (val)
                u9()
            end
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {u6.navigateToChat, u21}

    useEffect_2(
        function()
            -- Line: 118
            -- upvalues: FFlagAppChatEnableReactions (upval), LifecycleEvents (upval), NotificationTypeEnum (upval)
            -- upvalues: HttpService (upval), default (upval), u6 (val), ShowNotificationSnoozeMenuSignal (upval)
            -- upvalues: u21 (val), NotificationGroups (upval)
            if not FFlagAppChatEnableReactions then
                return nil
            end

            return LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.ChatMessageReaction,
                function(a1)
                    -- Line: 125
                    -- upvalues: HttpService (upval), default (upval), u6 (upval)
                    -- upvalues: ShowNotificationSnoozeMenuSignal (upval), u21 (upval), NotificationGroups (upval)
                    -- types: a1: table
                    if a1 ~= nil and a1.userActionType == "click" and a1.visualItem ~= nil then
                        local eventName = a1.visualItem.eventName
                        local actionEventParams = a1.visualItem.actionEventParams

                        if eventName == "ChatMessageReactionBody"
                            and a1.notificationData
                            and actionEventParams then
                            local v1 = HttpService
                            local success, err = pcall(HttpService.JSONDecode, v1, actionEventParams)

                            if success
                                and type(err) == "table"
                                and type(err.conversationId) == "string" then
                                default:dismissNotification(a1.notificationData.id)
                                u6.navigateToChat(err.conversationId)

                                return
                            end

                            return
                        end

                        if eventName == "ChatMessageReactionSnoozeSingleMetaAction" then
                            ShowNotificationSnoozeMenuSignal:fire({
                                context = "Toast",
                                description = u21.snoozeDescription,
                                notificationType = NotificationGroups.ChatMessageGroup,
                                title = u21.snoozeTitle,
                            })
                        end
                    end
                end
            )
        end,
        v2
    )

    local useEffect_3 = React.useEffect
    v2 = {u38, u31, u6.visibleFriendsConversationId}

    useEffect_3(
        function()
            -- Line: 150
            -- upvalues: default (upval), NotificationTypeEnum (upval), FFlagAppChatEnableReactions (upval), u6 (val)
            -- upvalues: shouldHideFriendsChatToast (upval), u38 (ref), u31 (val)
            local u4 = default:listenToDisplayNotification(function(a1)
                -- Line: 152
                -- upvalues: NotificationTypeEnum (upval), FFlagAppChatEnableReactions (upval), u6 (upval)
                -- upvalues: shouldHideFriendsChatToast (upval), u38 (upval), u31 (upval), default (upval)
                local v1 = true

                if a1.notificationType ~= NotificationTypeEnum.ChatNewMessage then
                    v1 = FFlagAppChatEnableReactions
                        and a1.notificationType == NotificationTypeEnum.ChatMessageReaction
                end

                if v1 then
                    local v2 = false

                    if u6.visibleFriendsConversationId ~= nil then
                        v2 = shouldHideFriendsChatToast(a1, u6.visibleFriendsConversationId)
                    end

                    if u38 or not u31 or v2 then
                        default:dismissNotification(a1.notificationId)
                    end
                end
            end)
            return function() -- Line: 168; upvalues: u4 (val)
                u4:Disconnect()
            end
        end,
        v2
    )

    if GetFFlagAppChatInExpToastSnoozeMenuDismissFix() then
        local useEffect_4 = React.useEffect
        v2 = {u6.isAppChatVisible}

        useEffect_4(
            function() -- Line: 174; upvalues: u6 (val), DismissNotificationSnoozeMenuSignal (upval)
                if not u6.isAppChatVisible and DismissNotificationSnoozeMenuSignal then
                    DismissNotificationSnoozeMenuSignal:fire()
                end
            end,
            v2
        )
    end
end