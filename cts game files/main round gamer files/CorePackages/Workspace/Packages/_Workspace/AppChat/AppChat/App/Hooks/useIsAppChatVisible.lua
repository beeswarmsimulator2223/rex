-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.Hooks.useIsAppChatVisible
-- Decompile time: 1.77 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local AppChatVisible = require(AppChat.App.AppChatVisible)
local useExternalEvent = (require(Parent.RoactUtils)).Hooks.useExternalEvent
local useState = React.useState
local useCallback = React.useCallback

return function(a1)
    -- Line: 14
    -- upvalues: useState (val), useExternalEvent (val), AppChatVisible (val), useCallback (val)
    -- types: a1: boolean?
    local u3, u4 = useState(a1 or false)
    local v1 = {u3}

    useExternalEvent(
        AppChatVisible.BindableEvent.Event,
        function(a1) -- Line: 17; upvalues: u3 (val), u4 (val); types: a1: boolean
            if a1 ~= u3 then
                u4(a1)
            end
        end,
        v1
    )

    local v2 = {u4}

    return u3,
        (useCallback(
            function() -- Line: 23; upvalues: u4 (val)
                u4(false)
            end,
            v2
        ))
end