-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.SignalDeleteOutfitPermissionDenied
-- Decompile time: 0.88 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent_2 = script.Parent.Parent
local CloseOpenPrompt = require(Parent_2.Actions.CloseOpenPrompt)

return function(a1) -- Line: 9; upvalues: AvatarEditorService (val), CloseOpenPrompt (val)
    AvatarEditorService:SignalDeleteOutfitPermissionDenied()
    a1:dispatch((CloseOpenPrompt()))
end