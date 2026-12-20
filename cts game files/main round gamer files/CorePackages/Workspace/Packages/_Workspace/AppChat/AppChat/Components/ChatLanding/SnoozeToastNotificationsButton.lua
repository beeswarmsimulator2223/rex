-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.SnoozeToastNotificationsButton
-- Decompile time: 6.06 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local ToastNotification = require(Parent.ToastNotification)
local UIBlox = require(Parent.UIBlox)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NotificationSnoozedSignal = ToastNotification.Signals.NotificationSnoozedSignal
local ShowNotificationSnoozeMenuSignal = ToastNotification.Signals.ShowNotificationSnoozeMenuSignal
local default = ToastNotification.ToastNotificationSnoozeManager.default
local ToastNotificationTypeModule = ToastNotification.ToastNotificationTypeModule
local NotificationGroups = ToastNotification.NotificationGroups
local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatLanding = script:FindFirstAncestor("ChatLanding")
local ChatLandingTelemetryEvents = require(ChatLanding.ChatLandingTelemetryEvents)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local FFlagAppChatToastChatTerminologyFixEnabled = require(Parent.SharedFlags).FFlagAppChatToastChatTerminologyFixEnabled
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local useDisplayOrderAboveFriendsChat = require(AppChat.App.useDisplayOrderAboveFriendsChat)

return function(a1)
    -- Line: 36
    -- upvalues: useLocalization (val), UniversalAppPolicy (val), FFlagAppChatToastChatTerminologyFixEnabled (val)
    -- upvalues: React (val), default (val), ToastNotificationTypeModule (val), NotificationSnoozedSignal (val)
    -- upvalues: useTelemetry (val), ChatLandingTelemetryLayer (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: useDisplayOrderAboveFriendsChat (val), IconButton (val), Images (val), NotificationGroups (val)
    -- upvalues: ShowNotificationSnoozeMenuSignal (val), ChatLandingTelemetryEvents (val)
    -- types: a1: table
    local u25 = useLocalization({
        snoozeDescription = "Feature.Chat.Description.SnoozeDescription",
        unmuteFeedback = "Feature.Notifications.Heading.RemoveSnoozeFeedback",
        chat = if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
            "Feature.Squads.Label.Party"
        else
            "CommonUI.Features.Label.Chat",
        snoozeTitle = if not FFlagAppChatToastChatTerminologyFixEnabled then
            "Feature.Chat.Label.MuteInGameChatToastNotifications"
        else
            if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
                "Feature.Chat.Label.MuteInGamePartyToastNotifications"
            else
                "Feature.Chat.Label.MuteInGameChatToastNotifications",
    })
    local u35, u36 = React.useState(default:isSnoozedNotificationType(ToastNotificationTypeModule.NotificationTypeEnum.ChatNewMessage))

    React.useEffect(
        function()
            -- Line: 56
            -- upvalues: NotificationSnoozedSignal (upval), ToastNotificationTypeModule (upval), u36 (val)
            local u4 = NotificationSnoozedSignal:connect(function(a1)
                -- Line: 57
                -- upvalues: ToastNotificationTypeModule (upval), u36 (upval)
                -- types: a1: table
                if a1.notificationType
                    == ToastNotificationTypeModule.NotificationTypeEnum.ChatNewMessage then
                    u36(a1.actionType == ToastNotificationTypeModule.SnoozeActionEnum.Mute)
                end
            end)
            return function() -- Line: 68; upvalues: u4 (val)
                u4:disconnect()
            end
        end,
        {}
    )

    local u45 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local u49 = if not FFlagKeepSideSheetOpenBesideMenu then nil else useDisplayOrderAboveFriendsChat()
    local createElement = React.createElement
    local v1 = {size = a1.size}
    local v2 = if not u35 then
        Images["icons/common/snoozeNotificationsOff"]
    else
        Images["icons/common/snoozeNotificationsOn"]
    v1.icon = v2
    v1.layoutOrder = a1.layoutOrder

    function v1.onActivated()
        -- Line: 83
        -- upvalues: u35 (val), u25 (val), default (upval), NotificationGroups (upval), u49 (val)
        -- upvalues: ShowNotificationSnoozeMenuSignal (upval), u45 (val), ChatLandingTelemetryEvents (upval)
        if not u35 then
            ShowNotificationSnoozeMenuSignal:fire({
                context = "ChatLandingSnoozeToastNotificationsButton",
                notificationType = NotificationGroups.ChatLandingNotificationsGroup,
                title = u25.snoozeTitle,
                description = u25.snoozeDescription,
                displayOrder = u49,
            })
        else
            local v1 = u25.unmuteFeedback:gsub("{title}", u25.chat)
            default:unmuteNotification({
                context = "ChatLandingSnoozeToastNotificationsButton",
                notificationType = NotificationGroups.ChatLandingNotificationsGroup,
                modalMessage = v1,
                displayOrder = u49,
            })
        end

        u45.emit(
            ChatLandingTelemetryEvents.ChatLandingSnoozeBtnClicked,
            {isChatNotificationsMuted = u35}
        )
    end

    return createElement(IconButton, v1)
end