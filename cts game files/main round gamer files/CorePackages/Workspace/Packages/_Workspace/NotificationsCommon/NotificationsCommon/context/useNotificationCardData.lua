-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.context.useNotificationCardData
-- Decompile time: 0.77 ms

local Parent_3 = script.Parent
local Parent_2 = Parent_3.Parent.Parent
local React = require(Parent_2.React)
local NotificationCardContext = require(Parent_3.NotificationCardContext)

return function() -- Line: 7; upvalues: React (val), NotificationCardContext (val)
    return (React.useContext(NotificationCardContext))
end