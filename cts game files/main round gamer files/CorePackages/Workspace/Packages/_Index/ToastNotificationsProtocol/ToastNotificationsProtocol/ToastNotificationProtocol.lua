-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ToastNotificationsProtocol.ToastNotificationsProtocol.ToastNotificationProtocol
-- Decompile time: 5.70 ms

local MessageBusService = game:GetService("MessageBusService")
local Players = game:GetService("Players")
local Parent = script.Parent
local Parent_2 = Parent.Parent

require(Parent.ToastNotificationProtocolTypes)

local ToastNotificationProtocolConstants = require(Parent.ToastNotificationProtocolConstants)
local getPlatformTarget = require(Parent_2.Analytics).getPlatformTarget
local u23 = {}
u23.__index = u23

game:DefineFastFlag("LuaAppInitializeToastNotificationEventParams2", false)

function u23.new() -- Line: 18; upvalues: u23 (val)
    return (setmetatable(
        {},
        u23
    ))
end

function u23.setupNotifications(a1, a2)
    -- Line: 23
    -- upvalues: getPlatformTarget (val), Players (val), MessageBusService (val)
    -- upvalues: ToastNotificationProtocolConstants (val)
    if #a2 > 0 then
        local v1 = nil
        local v2 = nil

        if game:GetFastFlag("LuaAppInitializeToastNotificationEventParams2") then
            v2 = getPlatformTarget()
            v1 = if not Players.LocalPlayer then "" else tostring(Players.LocalPlayer.UserId)
        end

        MessageBusService:Publish(
            ToastNotificationProtocolConstants.MESSAGE_INIT_TOAST_NOTIF,
            {channels = a2, userId = v1, platform = v2}
        )
    end
end

function u23.updateNotification(a1, a2, a3)
    -- Line: 39
    -- upvalues: MessageBusService (val), ToastNotificationProtocolConstants (val)
    -- types: a1: table, a2: string, a3: string
    if a2 and a3 then
        MessageBusService:Publish(
            ToastNotificationProtocolConstants.MESSAGE_UPDATE_TOAST_NOTIF,
            {notificationId = a2, stateName = a3}
        )
    end
end

function u23.voltronBroadcast(a1, a2, a3)
    -- Line: 48
    -- upvalues: MessageBusService (val)
    -- types: a1: table, a2: string?
    if a2 then
        MessageBusService:Publish(a2, a3)
    end
end

function u23.dismissNotification(a1, a2)
    -- Line: 54
    -- upvalues: MessageBusService (val), ToastNotificationProtocolConstants (val)
    -- types: a1: table, a2: string
    if a2 then
        MessageBusService:Publish(
            ToastNotificationProtocolConstants.MESSAGE_DISMISS_TOAST_NOTIF,
            {notificationId = a2}
        )
    end
end

function u23.listenToDisplayNotification(a1, a2)
    -- Line: 62
    -- upvalues: MessageBusService (val), ToastNotificationProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(ToastNotificationProtocolConstants.MESSAGE_DISPLAY_TOAST_NOTIF, a2, false, true)
end

function u23.listenToDismissNotification(a1, a2)
    -- Line: 66
    -- upvalues: MessageBusService (val), ToastNotificationProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(ToastNotificationProtocolConstants.MESSAGE_DISMISS_TOAST_NOTIF, a2, false, true)
end

u23.default = u23.new()

return u23