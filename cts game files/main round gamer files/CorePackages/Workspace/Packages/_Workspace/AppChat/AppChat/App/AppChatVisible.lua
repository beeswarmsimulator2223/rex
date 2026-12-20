-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.AppChatVisible
-- Decompile time: 12.89 ms

local BindableEvent = Instance.new("BindableEvent")
return {
    BindableEvent = BindableEvent,
    setAppChatVisible = function(a1) -- Line: 3; upvalues: BindableEvent (val); types: a1: boolean
        BindableEvent:Fire(a1)
    end,
}