-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.RaiseActionAsEventMiddleware
-- Decompile time: 0.62 ms

local ActionBindableEvent = require(script.Parent.ActionBindableEvent)
return function(a1, a2) -- Line: 3; upvalues: ActionBindableEvent (val)
    return function(a1_2) -- Line: 4; upvalues: ActionBindableEvent (upval), a1 (val)
        ActionBindableEvent:Fire(a1_2)
        a1(a1_2)
    end
end