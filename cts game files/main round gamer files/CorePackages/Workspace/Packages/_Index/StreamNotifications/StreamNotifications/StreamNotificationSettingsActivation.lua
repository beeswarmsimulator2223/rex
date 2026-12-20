-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.StreamNotificationSettingsActivation
-- Decompile time: 1.41 ms

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local NotificationHelper = require(Parent.NotificationsCommon).NotificationHelper
local NavigateDownToNotificationSettings = require(Parent.NavigationRodux).Thunks.NavigateDownToNotificationSettings
local EventStream = require(StreamNotifications.analytics.analyticsService).EventStream
local analyticsConstants = require(StreamNotifications.analytics.analyticsConstants)
local constants = require(StreamNotifications.constants)

return {
    createOnSettingsActivated = function(a1, a2, a3, a4)
        -- Line: 11
        -- upvalues: NotificationHelper (val), EventStream (val), analyticsConstants (val), constants (val)
        -- upvalues: NavigateDownToNotificationSettings (val)
        -- types: a1: boolean, a2: boolean, a3: function, a4: function
        return function()
            -- Line: 17
            -- upvalues: a1 (val), NotificationHelper (upval), EventStream (upval), analyticsConstants (upval)
            -- upvalues: constants (upval), a2 (val), a3 (val), a4 (val), NavigateDownToNotificationSettings (upval)
            if not a1 then
                return
            end

            NotificationHelper.fireEvent(
                EventStream,
                analyticsConstants.Context.click,
                analyticsConstants.EventNames.goToSettingPage,
                {in_app = true, sendrVersion = constants.SENDRVersion}
            )

            if a2 then
                a3(false)
            end

            a4(NavigateDownToNotificationSettings())
        end
    end,
}