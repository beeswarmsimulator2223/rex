-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.receivers.SecurityAlertEventReceiver
-- Decompile time: 13.26 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local GetFFlagGenerateLinkWithChannel = require(Parent.SharedFlags).GetFFlagGenerateLinkWithChannel
local WebViewServiceWrapper = require(Parent_2.utils.WebViewServiceWrapper)
local React = require(Parent.React)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local LifecycleEvents = require(Parent_2.utils.LifecycleEvents)
local NotificationTypeEnum = require(Parent_2.type).NotificationTypeEnum
local default = require(Parent.ToastNotificationsProtocol).ToastNotificationProtocol.default
local LocalizationService = game:GetService("LocalizationService")
local Localization = (require(Parent.RobloxAppLocales)).Localization

return function()
    -- Line: 19
    -- upvalues: React (val), LifecycleEvents (val), NotificationTypeEnum (val), GetFFlagGenerateLinkWithChannel (val)
    -- upvalues: UrlBuilder (val), Localization (val), LocalizationService (val), WebViewServiceWrapper (val)
    -- upvalues: default (val)
    React.useEffect(
        function()
            -- Line: 20
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), GetFFlagGenerateLinkWithChannel (upval)
            -- upvalues: UrlBuilder (upval), Localization (upval), LocalizationService (upval)
            -- upvalues: WebViewServiceWrapper (upval), default (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.SecurityAlert,
                function(a1)
                    -- Line: 24
                    -- upvalues: GetFFlagGenerateLinkWithChannel (upval), UrlBuilder (upval), Localization (upval)
                    -- upvalues: LocalizationService (upval), WebViewServiceWrapper (upval), default (upval)
                    if a1
                        and a1.notificationData
                        and a1.notificationData.notificationType
                        and a1.notificationData.clientEventsPayload
                        and a1.notificationData.clientEventsPayload.payload
                        and a1.notificationData.clientEventsPayload.username then
                        local payload = a1.notificationData.clientEventsPayload.payload
                        local username = a1.notificationData.clientEventsPayload.username
                        local v1 = if not GetFFlagGenerateLinkWithChannel() then
                            UrlBuilder.static.securityAlert({payload = payload, username = username})
                        else
                            UrlBuilder.static.securityAlertWithChannel({channel = "toast", payload = payload, username = username})
                        local v2 = Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.SecurityFeedback.Header.NewLogin")

                        WebViewServiceWrapper.new({title = v2, url = v1}):open()
                        default:dismissNotification(a1.notificationData.id)
                    end
                end
            )
            return function() -- Line: 65; upvalues: u9 (val)
                u9()
            end
        end,
        {}
    )
end