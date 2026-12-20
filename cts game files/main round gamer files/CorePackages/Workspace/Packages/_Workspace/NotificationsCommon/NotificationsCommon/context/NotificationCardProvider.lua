-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.context.NotificationCardProvider
-- Decompile time: 1.72 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local NotificationCardContext = require(Parent_2.NotificationCardContext)
local Parent_3 = Parent.Parent
local React = require(Parent_3.React)

require(Parent.type)

local constants = require(Parent.constants)

return function(a1)
    -- Line: 24
    -- upvalues: constants (val), React (val), NotificationCardContext (val)
    -- types: a1: table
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
                notificationPayload = a1.notificationPayload,
                state = a1.state,
                cardSize = v1,
                handleActions = a1.handleActions,
                openMetaActions = a1.openMetaActions,
                readOnly = a1.readOnly,
                cardTransparency = if not a1.isCompact then
                    constants.CardTransparency.Default
                else
                    constants.CardTransparency.Compact,
            },
        },
        a1.children
    )
end