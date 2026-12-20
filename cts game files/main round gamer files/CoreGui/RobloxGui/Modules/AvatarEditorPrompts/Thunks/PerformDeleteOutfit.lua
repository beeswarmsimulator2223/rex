-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.PerformDeleteOutfit
-- Decompile time: 0.85 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent_2 = script.Parent.Parent
local CloseOpenPrompt = require(Parent_2.Actions.CloseOpenPrompt)

return function(a1) -- Line: 10; upvalues: AvatarEditorService (val), CloseOpenPrompt (val)
    AvatarEditorService:PerformDeleteOutfit()
    a1:dispatch((CloseOpenPrompt()))
end