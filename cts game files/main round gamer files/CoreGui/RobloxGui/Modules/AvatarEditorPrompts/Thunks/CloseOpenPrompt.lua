-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.CloseOpenPrompt
-- Decompile time: 1.57 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script.Parent.Parent
local CloseOpenPrompt = require(Parent.Actions.CloseOpenPrompt)
local PromptType = require(Parent.PromptType)

return function(a1) -- Line: 8; upvalues: PromptType (val), AvatarEditorService (val), CloseOpenPrompt (val)
    local promptType = a1:getState().promptInfo.promptType

    if promptType == PromptType.AllowInventoryReadAccess then
        AvatarEditorService:SetAllowInventoryReadAccess(false)
    elseif promptType == PromptType.SaveAvatar then
        AvatarEditorService:SignalSaveAvatarPermissionDenied()
    elseif promptType == PromptType.CreateOutfit or promptType == PromptType.EnterOutfitName then
        AvatarEditorService:SignalCreateOutfitPermissionDenied()
    elseif promptType == PromptType.SetFavorite then
        AvatarEditorService:SignalSetFavoritePermissionDenied()
    elseif promptType == PromptType.DeleteOutfit then
        AvatarEditorService:SignalDeleteOutfitPermissionDenied()
    elseif promptType == PromptType.RenameOutfit then
        AvatarEditorService:SignalRenameOutfitPermissionDenied()
    elseif promptType == PromptType.UpdateOutfit then
        AvatarEditorService:SignalUpdateOutfitPermissionDenied()
    elseif promptType == PromptType.SaveAvatarTimeout then
        AvatarEditorService:SignalSaveAvatarPermissionDenied()
    elseif promptType ~= nil then
        error("CloseOpenPrompt for unhandled prompt type " .. tostring(promptType))
    end

    a1:dispatch((CloseOpenPrompt()))
end