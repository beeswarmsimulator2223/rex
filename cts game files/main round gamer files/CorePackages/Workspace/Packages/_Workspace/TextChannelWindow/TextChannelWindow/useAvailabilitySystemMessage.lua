-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useAvailabilitySystemMessage
-- Decompile time: 1.24 ms

local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)
local useRobloxSystemMessage = require(script.Parent.useRobloxSystemMessage)

require(script.Parent.ChatAvailabilityContext)

return function(a1, a2) -- Line: 7; upvalues: useRobloxSystemMessage (val), React (val); types: a2: userdata?
    local u3 = useRobloxSystemMessage()
    local useEffect = React.useEffect
    local v1 = {u3, a1.messageKey, a1.messageFallback, a2}

    useEffect(
        function() -- Line: 13; upvalues: a1 (val), u3 (val)
            if a1.messageKey then
                u3.displayRobloxSystemMessage(a1.messageKey, a1.messageFallback or "")
            end

            return u3.clearAvailabilityMessage
        end,
        v1
    )
end