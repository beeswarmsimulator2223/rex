-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.SignalRenameOutfitPermissionDenied
-- Decompile time: 0.79 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent_2 = script.Parent.Parent
local CloseOpenPrompt = require(Parent_2.Actions.CloseOpenPrompt)

return function(a1) -- Line: 6; upvalues: AvatarEditorService (val), CloseOpenPrompt (val)
    AvatarEditorService:SignalRenameOutfitPermissionDenied()
    a1:dispatch((CloseOpenPrompt()))
end