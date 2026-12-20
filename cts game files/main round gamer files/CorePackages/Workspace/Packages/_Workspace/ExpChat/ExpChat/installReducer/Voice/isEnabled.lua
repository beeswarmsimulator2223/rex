-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.Voice.isEnabled
-- Decompile time: 0.96 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Actions = ExpChat.Actions
local VoiceEnabledChanged = require(Actions.VoiceEnabledChanged)
local createReducer = Rodux.createReducer
local v1 = {}

v1[VoiceEnabledChanged.name] = function(a1, a2) -- Line: 9; types: a1: boolean
    return a2.enabled
end

return createReducer(false, v1)