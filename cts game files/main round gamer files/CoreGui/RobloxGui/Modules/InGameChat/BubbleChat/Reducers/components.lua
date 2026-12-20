-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Reducers.components
-- Decompile time: 1.06 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local VoiceEnabledChanged = require(RobloxGui.Modules.VoiceChat.Actions.VoiceEnabledChanged)
local BubbleChatEnabledChanged = require(script.Parent.Parent.Actions.BubbleChatEnabledChanged)
local createReducer = Rodux.createReducer
local v1 = {}

v1[BubbleChatEnabledChanged.name] = function(a1, a2) -- Line: 16; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {bubbleChatEnabled = a2.enabled}
    )
end

v1[VoiceEnabledChanged.name] = function(a1, a2) -- Line: 23; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {voiceEnabled = a2.enabled}
    )
end

return (createReducer(
    {bubbleChatEnabled = false, voiceEnabled = false},
    v1
))