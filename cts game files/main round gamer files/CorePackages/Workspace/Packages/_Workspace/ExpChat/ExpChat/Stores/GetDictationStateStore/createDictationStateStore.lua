-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetDictationStateStore.createDictationStateStore
-- Decompile time: 1.13 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local DictationState = require(ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationState)

return function() -- Line: 21; upvalues: createSignal (val), DictationState (val), createComputed (val)
    local u3, v1 = createSignal(DictationState.Idle)
    return {
        getDictationState = u3,
        getIsListening = createComputed(function(a1) -- Line: 24; upvalues: u3 (val), DictationState (upval)
            return (u3(a1)) == DictationState.Listening
        end),
        setDictationState = v1,
    }
end