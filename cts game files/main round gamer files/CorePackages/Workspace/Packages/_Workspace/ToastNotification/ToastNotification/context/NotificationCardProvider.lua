-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.context.NotificationCardProvider
-- Decompile time: 3.09 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local NotificationCardContext = require(Parent_2.NotificationCardContext)
local Parent_3 = Parent.Parent
local React = require(Parent_3.React)

require(Parent.type)

local constants = require(Parent.constants)
local analyticsService = require(Parent.analytics.analyticsService)
local utils = Parent.utils
local toastNotificationHelper = require(utils.toastNotificationHelper)

return function(a1)
    -- Line: 23
    -- upvalues: analyticsService (val), constants (val), toastNotificationHelper (val), React (val)
    -- upvalues: NotificationCardContext (val)
    -- types: a1: table
    local EventStream = analyticsService.EventStream
    local v1 = {
        thumbnail = constants.CardSizeDefault.thumbnail,
        cardPadding = constants.Padding.DefaultCardPadding,
    }

    if a1.isCompact then
        v1.thumbnail = constants.CardSizeCompact.thumbnail
        v1.cardPadding = constants.Padding.CompactCardPadding
    end

    return React.createElement(
        NotificationCardContext.Provider,
        {
            value = {
                state = a1.state,
                cardSize = v1,
                handleActions = a1.handleActions,
                sendEvent = function(a1) -- Line: 36; upvalues: toastNotificationHelper (upval), EventStream (val)
                    toastNotificationHelper.fireEvent(EventStream, a1)
                end,
                cardTransparency = if not a1.isCompact then
                    constants.CardTransparency.Default
                else
                    constants.CardTransparency.Compact,
                notificationReceivedTimestampMs = a1.notificationReceivedTimestampMs,
                timers = a1.timers,
                displayTimestampMs = a1.displayTimestampMs,
            },
        },
        a1.children
    )
end