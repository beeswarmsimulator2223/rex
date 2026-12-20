-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.context.useNotificationCardState
-- Decompile time: 1.06 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local NotificationCardContext = require(Parent_3.NotificationCardContext)

require(Parent.type)

return function(a1) -- Line: 8; upvalues: React (val), NotificationCardContext (val)
    local v1 = React.useContext(NotificationCardContext)

    if a1 then
        return v1.state and v1.state.visualItems and v1.state.visualItems[a1]
            or {}
    end

    return v1.state
end