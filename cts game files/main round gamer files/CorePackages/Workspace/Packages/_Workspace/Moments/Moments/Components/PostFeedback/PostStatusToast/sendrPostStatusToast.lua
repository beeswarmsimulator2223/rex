-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusToast.sendrPostStatusToast
-- Decompile time: 2.38 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol)
local Constants = require(Moments.Constants)
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default

return {
    listen = function(a1) -- Line: 33; upvalues: default (val), Constants (val); types: a1: function
        local u5 = default:listenToDisplayNotification(function(a1_2)
            -- Line: 34
            -- upvalues: Constants (upval), a1 (val)
            if type(a1_2) ~= "table" then
                return
            end

            if a1_2.notificationType == Constants.PostStatusToastNotificationType then
                a1(a1_2)
            end
        end)
        return function() -- Line: 43; upvalues: u5 (val)
            u5:Disconnect()
        end
    end,
    dismiss = function(a1) -- Line: 48; upvalues: default (val); types: a1: table
        local notificationId = a1.notificationId

        if notificationId ~= nil then
            default:dismissNotification(notificationId)
        end
    end,
    isFailure = function(a1) -- Line: 57; types: a1: table
        local content = a1.content
        local clientEventsPayload = if content == nil then
            a1.clientEventsPayload
        else
            if content.clientEventsPayload == nil then
                a1.clientEventsPayload
            else
                content.clientEventsPayload
        local v1 = false

        if type(clientEventsPayload) == "table" then
            v1 = clientEventsPayload.status == "failure"
        end

        return v1
    end,
}