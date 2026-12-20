-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationRateLimit
-- Decompile time: 0.68 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local createDictationRateLimit = require(script.Parent.createDictationRateLimit)
local GetDictationStateStore = require(ExpChat.Stores.GetDictationStateStore)

return createDictationRateLimit({
    getIsListening = function() -- Line: 8; upvalues: GetDictationStateStore (val)
        return GetDictationStateStore(false).getIsListening(false)
    end,
})