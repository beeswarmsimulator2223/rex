-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.PlayerButtons.withSignalsData
-- Decompile time: 1.58 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local React = require(Parent.React)
local GetVoiceStore = require(ExpChat.Stores.GetVoiceStore)

require(ExpChat.Stores.GetVoiceStore.createVoiceStore)

local u27 = GetVoiceStore(false)
local u30 = Signals.createSignal(nil)

return function(a1) -- Line: 24; upvalues: u27 (val), useSignalState (val), u30 (val), React (val)
    return function(a1_2)
        -- Line: 25
        -- upvalues: u27 (upval), useSignalState (upval), u30 (upval), React (upval), a1 (val)
        local userId = a1_2.userId
        local v1 = (if not userId then nil else u27.getOrCreateVoiceState(userId)) or u30
        local v2 = useSignalState(v1)
        v1 = table.clone(a1_2)
        v1.voiceState = v2

        return React.createElement(a1, v1)
    end
end