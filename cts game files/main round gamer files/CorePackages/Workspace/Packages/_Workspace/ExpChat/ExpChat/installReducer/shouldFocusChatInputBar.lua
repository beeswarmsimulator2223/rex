-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.shouldFocusChatInputBar
-- Decompile time: 1.93 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local u19 = (require(Parent.ExpChatShared)).Logger:new("ExpChat/Reducers/" .. script.Name)
local Actions = ExpChat.Actions
local AvatarContextMenuWhisperSelected = require(Actions.AvatarContextMenuWhisperSelected)
local PresetTrayKeyboardSelected = require(Actions.PresetTrayKeyboardSelected)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AvatarContextMenuWhisperSelected.name] = function(a1, a2) -- Line: 15; upvalues: u19 (val); types: a1: number
    u19:trace("AvatarContextMenuWhisperSelected dispatched")
    return a1 * -1
end

v1[PresetTrayKeyboardSelected.name] = function(a1, a2) -- Line: 20; upvalues: u19 (val); types: a1: number
    u19:trace("PresetTrayKeyboardSelected dispatched")
    return a1 * -1
end

return createReducer(1, v1)