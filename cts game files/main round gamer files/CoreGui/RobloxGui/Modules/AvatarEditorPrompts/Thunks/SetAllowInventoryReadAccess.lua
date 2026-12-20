-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.SetAllowInventoryReadAccess
-- Decompile time: 0.89 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent_2 = script.Parent.Parent
local CloseOpenPrompt = require(Parent_2.Actions.CloseOpenPrompt)

return function(a1) -- Line: 6; upvalues: AvatarEditorService (val), CloseOpenPrompt (val)
    return function(a1_2) -- Line: 7; upvalues: AvatarEditorService (upval), a1 (val), CloseOpenPrompt (upval)
        AvatarEditorService:SetAllowInventoryReadAccess(a1)
        a1_2:dispatch((CloseOpenPrompt()))
    end
end