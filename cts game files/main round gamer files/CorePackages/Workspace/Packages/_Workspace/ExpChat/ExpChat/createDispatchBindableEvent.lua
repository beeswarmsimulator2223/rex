-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.createDispatchBindableEvent
-- Decompile time: 0.63 ms

local DispatchBindableEvent = require(script.Parent.DispatchBindableEvent)
return function(a1) -- Line: 3; upvalues: DispatchBindableEvent (val)
    DispatchBindableEvent.Event:Connect(function(a1_2) -- Line: 4; upvalues: a1 (val)
        a1:dispatch(a1_2)
    end)

    DispatchBindableEvent:SetAttribute("isConnected", true)

    return DispatchBindableEvent
end