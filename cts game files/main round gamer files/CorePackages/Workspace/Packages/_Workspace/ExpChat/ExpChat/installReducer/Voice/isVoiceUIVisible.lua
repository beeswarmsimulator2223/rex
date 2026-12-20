-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.Voice.isVoiceUIVisible
-- Decompile time: 0.95 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Actions = ExpChat.Actions
local VoiceUIVisibilityChanged = require(Actions.VoiceUIVisibilityChanged)
local createReducer = Rodux.createReducer
local v1 = {}

v1[VoiceUIVisibilityChanged.name] = function(a1, a2) -- Line: 9; types: a1: boolean
    return a2.visible
end

return createReducer(false, v1)