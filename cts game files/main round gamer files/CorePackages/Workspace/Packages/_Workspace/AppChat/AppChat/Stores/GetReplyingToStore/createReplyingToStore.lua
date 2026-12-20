-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetReplyingToStore.createReplyingToStore
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 24; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(nil)
    return {
        getMessageId = v1,
        setReplyingTo = function(a1) -- Line: 27; upvalues: u4 (val); types: a1: string
            u4(a1)
        end,
        clear = function() -- Line: 31; upvalues: u4 (val)
            u4(nil)
        end,
    }
end