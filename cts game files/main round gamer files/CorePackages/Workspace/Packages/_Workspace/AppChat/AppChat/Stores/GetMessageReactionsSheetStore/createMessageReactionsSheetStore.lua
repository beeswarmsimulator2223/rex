-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionsSheetStore.createMessageReactionsSheetStore
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 25; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(nil)
    return {
        getOpenSheet = v1,
        openSheet = function(a1, a2) -- Line: 29; upvalues: u4 (val); types: a1: string, a2: string
            u4({conversationId = a1, messageId = a2})
        end,
        closeSheet = function() -- Line: 36; upvalues: u4 (val)
            u4(nil)
        end,
    }
end