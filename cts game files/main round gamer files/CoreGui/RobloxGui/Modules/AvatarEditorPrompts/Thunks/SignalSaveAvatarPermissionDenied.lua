-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.SignalSaveAvatarPermissionDenied
-- Decompile time: 1.52 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent_2 = script.Parent.Parent
local CloseOpenPrompt = require(Parent_2.Actions.CloseOpenPrompt)

return function(a1) -- Line: 6; upvalues: AvatarEditorService (val), CloseOpenPrompt (val)
    AvatarEditorService:SignalSaveAvatarPermissionDenied()
    a1:dispatch((CloseOpenPrompt()))
end