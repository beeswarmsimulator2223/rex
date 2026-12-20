-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.PerformSetFavorite
-- Decompile time: 0.83 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent_2 = script.Parent.Parent
local CloseOpenPrompt = require(Parent_2.Actions.CloseOpenPrompt)

return function(a1) -- Line: 6; upvalues: AvatarEditorService (val), CloseOpenPrompt (val)
    AvatarEditorService:PerformSetFavorite()
    a1:dispatch((CloseOpenPrompt()))
end