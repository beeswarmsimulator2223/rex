-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetExternalChatMessageSenderStore
-- Decompile time: 2.03 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)

require(AppChat.Hooks.useExternalChatMessageSender)

return Signals.createComputed(function() -- Line: 18; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(nil)
    return {
        getSender = v1,
        setSender = function(a1) -- Line: 21; upvalues: u4 (val)
            u4(a1)
        end,
        clearSender = function() -- Line: 28; upvalues: u4 (val)
            u4(nil)
        end,
    }
end)