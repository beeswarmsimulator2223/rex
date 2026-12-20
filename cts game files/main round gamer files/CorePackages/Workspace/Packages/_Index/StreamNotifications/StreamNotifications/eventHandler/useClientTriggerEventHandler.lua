-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.eventHandler.useClientTriggerEventHandler
-- Decompile time: 5.97 ms

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local React = require(Parent.React)
local useTCStreamNotificationEventHandler = require(Parent.TrustedContacts).EventHandlers.useTCStreamNotificationEventHandler

return function() -- Line: 7; upvalues: useTCStreamNotificationEventHandler (val), React (val)
    local u1 = useTCStreamNotificationEventHandler()
    return (React.useCallback(
        function(a1, a2) -- Line: 10; upvalues: u1 (val); types: a1: string?
            if a1 == "TrustedContactsDoubleOptInModal" then
                u1({clientEventsPayload = a2.clientEventsPayload, callback = a2.callback})
            end
        end,
        {u1}
    ))
end